namespace business_invoice;

import std;
import .internal.business_invoice_core;

struct InvoiceDoc {
    ok:          bool = false,
    rc:          i64  = 0,
    subtotal:    i64  = 0,
    discount:    i64  = 0,
    tax:         i64  = 0,
    grand_total: i64  = 0,
}

inline fn invoice_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_subtotal_or_discount"; }
    return "tax_rate_out_of_range";
}

inline fn render_invoice(subtotal: i64, discount: i64, tax_bps: i64) -> InvoiceDoc {
    if subtotal <= 0 || discount < 0 || discount > subtotal {
        return InvoiceDoc { ok: false, rc: 1, .. };
    }
    if !business_invoice_core::valid_tax_bps(tax_bps) {
        return InvoiceDoc { ok: false, rc: 2, .. };
    }
    let taxable = subtotal - discount;
    let tax = (taxable * tax_bps) / 10000;
    return InvoiceDoc { ok: true, rc: 0, subtotal: subtotal, discount: discount, tax: tax, grand_total: taxable + tax };
}
