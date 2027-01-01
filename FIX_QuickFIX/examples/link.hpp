#pragma once
#include <quickfix/Session.h>
#include <queue>
#include <stdexcept>

struct Link : FIX::Responder {
    std::queue<std::string> pending;
    bool send(const std::string& raw) override {
        pending.push(raw);
        return true;
    }
    void disconnect() override {}
    void deliver(FIX::Session& peer) {
        if (pending.empty()) throw std::runtime_error("No frame");
        auto text = pending.front();
        pending.pop();
        peer.next(text, FIX::UtcTimeStamp());
    }
};
