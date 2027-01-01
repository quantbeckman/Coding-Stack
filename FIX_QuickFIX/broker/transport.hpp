#pragma once
#include <quickfix/Parser.h>
#include <quickfix/Session.h>
#include <arpa/inet.h>
#include <poll.h>
#include <unistd.h>
#include <atomic>
#include <cerrno>
#include <stdexcept>
#include <thread>

// One TCP connection, bound only to the loopback interface. The listening
// socket closes on the first accept. The OS assigns a fresh ephemeral port.
class Loopback final : public FIX::Responder {
    int listener = -1;
    int peer = -1;
    std::atomic<bool> done{false};
    std::thread worker;

    static bool readable(int fd) {
        pollfd p{fd, POLLIN, 0};
        int n = poll(&p, 1, 200);
        if (n < 0 && errno != EINTR)
            throw std::runtime_error("poll failed");
        return n > 0;
    }

    bool send(const std::string& bytes) override {
        size_t used = 0;
        while (used < bytes.size()) {
            auto n = ::send(peer, bytes.data() + used,
                            bytes.size() - used, MSG_NOSIGNAL);
            if (n < 0 && errno == EINTR) continue;
            if (n <= 0) return false;
            used += static_cast<size_t>(n);
        }
        return true;
    }

    void disconnect() override { done = true; }

    void serve(FIX::Session& sim) {
        while (!done && !readable(listener)) {}
        if (done) return;
        peer = accept(listener, nullptr, nullptr);
        close(listener);
        listener = -1;
        if (peer < 0) throw std::runtime_error("accept failed");
        sim.setResponder(this);
        FIX::Parser parser;
        char data[4096];
        std::string frame;
        while (!done) {
            if (readable(peer)) {
                auto n = recv(peer, data, sizeof data, 0);
                if (n < 0 && errno == EINTR) continue;
                if (n <= 0) break;
                parser.addToStream(data, static_cast<size_t>(n));
                // TCP can split one message or deliver several at once.
                while (!done && parser.readFixMessage(frame))
                    sim.next(frame, FIX::UtcTimeStamp());
            }
            if (!done) sim.next();
        }
    }

public:
    int port;
    explicit Loopback(int requested = 0) {
        sockaddr_in a{};
        a.sin_family = AF_INET;
        a.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
        a.sin_port = htons(requested);
        socklen_t len = sizeof a;
        listener = socket(AF_INET, SOCK_STREAM, 0);
        int yes = 1;
        if (listener < 0 ||
            setsockopt(listener, SOL_SOCKET, SO_REUSEADDR, &yes, sizeof yes) < 0 ||
            bind(listener, reinterpret_cast<sockaddr*>(&a), len) < 0 ||
            listen(listener, 1) < 0 ||
            getsockname(listener, reinterpret_cast<sockaddr*>(&a), &len) < 0) {
            if (listener >= 0) close(listener);
            throw std::runtime_error("cannot open loopback listener");
        }
        port = ntohs(a.sin_port);
    }

    void run(FIX::Session& sim) {
        worker = std::thread([this, &sim] {
            try { serve(sim); }
            catch (const std::exception& e) { std::cerr << e.what() << '\n'; }
            if (peer >= 0) {
                sim.disconnect();
                sim.setResponder(nullptr);
                close(peer);
                peer = -1;
            }
        });
    }

    void wait() { worker.join(); }

    ~Loopback() {
        done = true;
        if (worker.joinable()) worker.join();
        if (listener >= 0) close(listener);
    }
};
