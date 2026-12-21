namespace business_invoice_core;

import std;

inline fn valid_tax_bps(bps: i64) -> bool {
    return bps >= 0 && bps <= 5000;
}
