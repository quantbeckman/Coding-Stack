#include "play.hpp"
#include <quickfix/SessionFactory.h>
#include <quickfix/SessionSettings.h>
#include <memory>

int main() {
    FIX::SessionSettings cfg("lab.cfg");
    FIX::SessionID d("FIX.4.4", "DESK", "SIM");
    FIX::SessionID s("FIX.4.4", "SIM", "DESK");
    App app;
    Link out, back;
    FIX::MemoryStoreFactory store;
    FIX::SessionFactory factory(app, store, nullptr);
    using Owner = std::unique_ptr<FIX::Session>;
    Owner desk(factory.create(d, cfg.get(d)));
    Owner sim(factory.create(s, cfg.get(s)));
    desk->setResponder(&out);
    sim->setResponder(&back);
    return play(*desk, *sim, out, back, app);
}
