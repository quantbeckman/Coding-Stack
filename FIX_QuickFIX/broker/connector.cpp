#include "transport.hpp"
#include "simulator.hpp"
#include <quickfix/Application.h>
#include <quickfix/SessionFactory.h>
#include <quickfix/SocketInitiator.h>
#include <quickfix/fix44/NewOrderSingle.h>
#include <quickfix/fix44/OrderCancelRequest.h>
#include <iostream>
#include <mutex>
#include <sstream>
#include <memory>
#include <set>

const FIX::SessionID desk("FIX.4.4", "DESK", "SIM");
const FIX::SessionID venue("FIX.4.4", "SIM", "DESK");

// stdout is reserved for the line protocol consumed by Python.
void emit(const std::string& line) {
    static std::mutex lock;
    std::lock_guard<std::mutex> hold(lock);
    std::cout << line << std::endl;
}

std::string display(const FIX::Message& m) {
    auto s = m.toString();
    std::replace(s.begin(), s.end(), '\x01', '|');
    return s;
}

class App : public FIX::NullApplication {
    Simulator sim;
public:
    bool clientOnly = false;
    void toApp(FIX::Message& m, const FIX::SessionID& sid)
        throw(FIX::DoNotSend) override {
        if (clientOnly && sid == desk)
            emit("REQUEST\t" + display(m));
    }
    void onLogon(const FIX::SessionID& sid) override {
        if (sid == desk) emit("READY");
    }
    void onLogout(const FIX::SessionID& sid) override {
        if (sid == desk) emit("LOGOUT");
    }
    void fromAdmin(const FIX::Message& m, const FIX::SessionID&)
        throw(FIX::FieldNotFound, FIX::IncorrectDataFormat,
              FIX::IncorrectTagValue, FIX::RejectLogon) override {
        if (m.getHeader().getField(35) == "3")
            emit("ERROR\tSession reject " + display(m));
    }
    void fromApp(const FIX::Message& m, const FIX::SessionID& sid)
        throw(FIX::FieldNotFound, FIX::IncorrectDataFormat,
              FIX::IncorrectTagValue, FIX::UnsupportedMessageType) override {
        try {
            if (sid == venue) {
                emit("REQUEST\t" + display(m));
                sim.process(m, sid);
                return;
            }
            auto type = m.getHeader().getField(35);
            if (type != "8" && type != "9")
                throw std::runtime_error("unexpected message " + type);
            std::string line = "REPORT\t" + type;
            for (int tag : {11, 41, 37, 17, 150, 39, 32, 14, 151, 6, 58})
                line += "\t" + (m.isSetField(tag) ? m.getField(tag) : "");
            emit(line + "\t" + display(m));
        } catch (const std::exception& e) {
            emit(std::string("ERROR\t") + e.what());
        }
    }
};

class Commands {
    struct Details { std::string symbol; int qty; };
    std::map<std::string, Details> known;
    std::set<std::string> used;

    static void send(FIX::Message& m) {
        auto* session = FIX::Session::lookupSession(desk);
        if (!session || !session->isLoggedOn() ||
            !FIX::Session::sendToTarget(m, desk))
            throw std::runtime_error("send failed, check session state");
    }

public:
    void apply(const std::string& line) {
        std::istringstream input(line);
        std::string action, id, symbol, original, extra;
        if (!(input >> action >> id) || !used.insert(id).second)
            throw std::runtime_error("missing or duplicate client ID");
        if (action == "BUY") {
            int qty;
            double price;
            if (!(input >> symbol >> qty >> price) || (input >> extra)
                || qty < 1 || qty > 1000000 || !(price > 0 && price < 1000000))
                throw std::runtime_error("invalid BUY");
            FIX44::NewOrderSingle order(
                FIX::ClOrdID(id), FIX::Side('1'),
                FIX::TransactTime(), FIX::OrdType('2'));
            order.set(FIX::Symbol(symbol));
            order.set(FIX::OrderQty(qty));
            order.set(FIX::Price(price));
            send(order);
            known.emplace(id, Details{symbol, qty});
        } else if (action == "CANCEL") {
            if (!(input >> original) || (input >> extra) || !known.count(original))
                throw std::runtime_error("invalid original order");
            const auto& d = known.at(original);
            FIX44::OrderCancelRequest cancel(
                FIX::OrigClOrdID(original), FIX::ClOrdID(id),
                FIX::Side('1'), FIX::TransactTime());
            cancel.set(FIX::Symbol(d.symbol));
            cancel.set(FIX::OrderQty(d.qty));
            send(cancel);
        } else throw std::runtime_error("unsupported command");
    }
};

// The local profile accepts only this one sender, target and loopback host.
// Pass two checked integers into the engine settings, never unchecked hosts.
struct Profile {
    int port = 0;
    int heartbeat = 30;
};

Profile readProfile(const std::string& path) {
    FIX::SessionSettings source(path);
    auto ids = source.getSessions();
    if (ids.size() != 1 || !ids.count(desk))
        throw std::runtime_error("expected FIX.4.4 DESK to SIM");
    const auto& d = source.get(desk);
    if (d.getString("SocketConnectHost") != "127.0.0.1" ||
        d.getString("ConnectionType") != "initiator" ||
        d.getString("StartTime") != "00:00:00" ||
        d.getString("EndTime") != "00:00:00" ||
        d.getString("UseDataDictionary") != "Y" ||
        d.getString("DataDictionary") != "FIX44.xml" ||
        std::distance(d.begin(), d.end()) != 11)
        throw std::runtime_error("use the supplied loopback profile");
    Profile p{d.getInt("SocketConnectPort"), d.getInt("HeartBtInt")};
    if (p.port < 1024 || p.port > 65535 ||
        p.heartbeat < 5 || p.heartbeat > 120)
        throw std::runtime_error("invalid local port or heartbeat");
    return p;
}

int main(int argc, char** argv) {
    try {
        bool clientOnly = argc == 3 && std::string(argv[1]) == "--client";
        bool simOnly = argc == 3 && std::string(argv[1]) == "--simulator";
        if (argc != 1 && !clientOnly && !simOnly)
            throw std::runtime_error("use connector [--client|--simulator session.cfg]");
        Profile profile;
        if (argc == 3) profile = readProfile(argv[2]);
        App app;
        app.clientOnly = clientOnly;
        FIX::MemoryStoreFactory store;
        FIX::SessionFactory factory(app, store, nullptr);
        const std::string common =
            "[DEFAULT]\nBeginString=FIX.4.4\nStartTime=00:00:00\n"
            "EndTime=00:00:00\nUseDataDictionary=Y\nDataDictionary=FIX44.xml\n"
            "HeartBtInt=" + std::to_string(profile.heartbeat) + "\n[SESSION]\n";
        std::unique_ptr<FIX::Session> sim;
        std::unique_ptr<Loopback> link;
        if (!clientOnly) {
            std::istringstream acceptorConfig(common +
                "ConnectionType=acceptor\nSenderCompID=SIM\nTargetCompID=DESK\n");
            FIX::SessionSettings mock(acceptorConfig);
            sim.reset(factory.create(venue, mock.get(venue)));
            link.reset(new Loopback(profile.port));
            profile.port = link->port;
            link->run(*sim);
            if (simOnly) {
                emit("LISTENING\t127.0.0.1:" + std::to_string(profile.port));
                link->wait();
                return 0;
            }
        }

        std::istringstream clientConfig(common +
            "ConnectionType=initiator\nSenderCompID=DESK\nTargetCompID=SIM\n"
            "SocketConnectHost=127.0.0.1\nSocketConnectPort=" +
            std::to_string(profile.port) + "\n");
        FIX::SessionSettings settings(clientConfig);
        FIX::SocketInitiator client(app, store, settings);
        client.start();

        Commands commands;
        std::string line;
        while (std::getline(std::cin, line) && line != "QUIT") {
            try { commands.apply(line); }
            catch (const std::exception& e) { emit(std::string("ERROR\t") + e.what()); }
        }
        client.stop();
    } catch (const std::exception& e) {
        std::cerr << e.what() << '\n';
        return 1;
    }
}
