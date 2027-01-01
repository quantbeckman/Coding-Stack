#pragma once
#include <vector>

struct Fill { int id, p, q; };
double vwap(const std::vector<Fill>& rows);
