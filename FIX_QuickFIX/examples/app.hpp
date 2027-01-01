#pragma once
#include <quickfix/Application.h>
#include <iostream>

struct App : FIX::NullApplication {
    int orders = 0, reports = 0;
    void onLogon(const FIX::SessionID& id) override {
        std::cout << "Logon " << id << '\n';
    }
    void fromApp(const FIX::Message& m, const FIX::SessionID&)
        throw(FIX::FieldNotFound, FIX::IncorrectDataFormat,
              FIX::IncorrectTagValue, FIX::UnsupportedMessageType)
        override {
        auto type = m.getHeader().getField(35);
        if (type == "D" && m.getField(11) == "C1") ++orders;
        if (type == "8" && m.getField(17) == "E1") {
            ++reports;
            std::cout << "Leaves " << m.getField(151) << '\n';
        }
    }
};
