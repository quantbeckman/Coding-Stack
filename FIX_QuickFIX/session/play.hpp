#pragma once
#include "app.hpp"
#include "link.hpp"
#include "partial.hpp"

int play(FIX::Session& d, FIX::Session& s, Link& out,
         Link& back, App& app) {
    d.next();
    out.deliver(s);
    back.deliver(d);
    if (!d.isLoggedOn() || !s.isLoggedOn()) return 1;
    auto buy = order();
    if (!FIX::Session::sendToTarget(buy, d.getSessionID()))
        return 2;
    out.deliver(s);
    if (app.orders != 1) return 3;
    auto fill = partial();
    if (!FIX::Session::sendToTarget(fill, s.getSessionID()))
        return 4;
    back.deliver(d);
    if (app.reports != 1) return 5;
    std::cout << "OK\n";
    return 0;
}
