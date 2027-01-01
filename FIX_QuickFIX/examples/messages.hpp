#pragma once
#include <quickfix/fix44/NewOrderSingle.h>
#include <quickfix/fix44/ExecutionReport.h>

FIX44::NewOrderSingle order() {
    FIX44::NewOrderSingle m(FIX::ClOrdID("C1"), FIX::Side('1'),
        FIX::TransactTime(), FIX::OrdType('2'));
    m.set(FIX::Symbol("ABC"));
    m.set(FIX::OrderQty(100));
    m.set(FIX::Price(25.05));
    m.set(FIX::TimeInForce('0'));
    return m;
}
