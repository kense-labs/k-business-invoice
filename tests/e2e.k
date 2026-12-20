import std;
import business_invoice from "..";

fn main() {
    let inv = business_invoice::render_invoice(10000, 2000, 1000);
    assert(inv.ok && inv.tax == 800 && inv.grand_total == 8800);

    let bad = business_invoice::render_invoice(1000, 1200, 500);
    assert(!bad.ok && bad.rc == 1);
    assert(business_invoice::invoice_diagnostic(bad.rc) == "invalid_subtotal_or_discount");

    let b2 = business_invoice::render_invoice(10000, 0, -1);
    assert(!b2.ok && b2.rc == 2);
    assert(business_invoice::invoice_diagnostic(0) == "ok");
    assert(business_invoice::invoice_diagnostic(2) == "tax_rate_out_of_range");
    print("E2E OK");
}
