#pragma once
#include <quickfix/fix44/ExecutionReport.h>
#include <quickfix/fix44/OrderCancelReject.h>
#include <map>
#include <algorithm>
#include <string>

// This deterministic broker is a teaching fixture, not a matching engine.
// Every independent order sees four ACME shares offered at 25.00.
class Simulator {
    struct Order {
        std::string id, symbol;
        int qty, filled = 0;
        char status = '0';
    };
    std::map<std::string, Order> orders;
    int reports = 0;

    static void send(FIX::Message& reply, const FIX::SessionID& sid) {
        if (!FIX::Session::sendToTarget(reply, sid))
            throw std::runtime_error("simulator could not send a reply");
    }

    void report(const Order& o, const std::string& id, char event,
                const FIX::SessionID& sid, const std::string& original = "") {
        bool open = o.status == '0' || o.status == '1';
        int leaves = open ? o.qty - o.filled : 0;
        FIX44::ExecutionReport r(
            FIX::OrderID(o.id), FIX::ExecID("E" + std::to_string(++reports)),
            FIX::ExecType(event), FIX::OrdStatus(o.status), FIX::Side('1'),
            FIX::LeavesQty(leaves), FIX::CumQty(o.filled),
            FIX::AvgPx(o.filled ? 25 : 0));
        r.set(FIX::ClOrdID(id));
        r.set(FIX::Symbol(o.symbol));
        r.set(FIX::OrderQty(o.qty));
        r.set(FIX::TransactTime());
        if (!original.empty()) r.set(FIX::OrigClOrdID(original));
        if (event == 'F') {
            // Each order can have at most one trade in this fixture.
            r.set(FIX::LastQty(o.filled));
            r.set(FIX::LastPx(25));
        }
        if (event == '8') {
            r.set(FIX::OrdRejReason(1));
            r.set(FIX::Text("Unknown symbol"));
        }
        send(r, sid);
    }

public:
    void process(const FIX::Message& m, const FIX::SessionID& sid) {
        auto type = m.getHeader().getField(35);
        auto id = m.getField(11);
        if (type == "D") {
            Order fresh{"O" + std::to_string(orders.size() + 1),
                        m.getField(55), std::stoi(m.getField(38))};
            auto inserted = orders.emplace(id, fresh);
            if (!inserted.second) throw std::runtime_error("duplicate order ID");
            auto& o = inserted.first->second;
            if (o.symbol != "ACME") {
                o.status = '8';
                report(o, id, '8', sid);
                return;
            }
            report(o, id, '0', sid);
            if (std::stod(m.getField(44)) >= 25) {
                o.filled = std::min(o.qty, 4);
                o.status = o.filled == o.qty ? '2' : '1';
                report(o, id, 'F', sid);
            }
        } else if (type == "F") {
            auto original = m.getField(41);
            auto& o = orders.at(original);
            if (o.status == '0' || o.status == '1') {
                o.status = '4';
                report(o, id, '4', sid, original);
            } else {
                FIX44::OrderCancelReject r(
                    FIX::OrderID(o.id), FIX::ClOrdID(id),
                    FIX::OrigClOrdID(original), FIX::OrdStatus(o.status),
                    FIX::CxlRejResponseTo('1'));
                r.set(FIX::CxlRejReason(0));
                r.set(FIX::Text("Too late to cancel"));
                send(r, sid);
            }
        } else throw std::runtime_error("unsupported request");
    }
};
