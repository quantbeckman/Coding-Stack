#pragma once
#include "messages.hpp"

FIX44::ExecutionReport partial() {
    FIX44::ExecutionReport r(FIX::OrderID("O7"), FIX::ExecID("E1"),
        FIX::ExecType('F'), FIX::OrdStatus('1'), FIX::Side('1'),
        FIX::LeavesQty(60), FIX::CumQty(40), FIX::AvgPx(25));
    r.set(FIX::ClOrdID("C1"));
    r.set(FIX::Symbol("ABC"));
    r.set(FIX::OrderQty(100));
    r.set(FIX::LastQty(40));
    r.set(FIX::LastPx(25));
    r.set(FIX::TransactTime());
    return r;
}
