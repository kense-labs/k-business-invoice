import std;
import business_invoice from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let discs: const i64[4] = [-10, 0, 2000, 12000];
    let bps:   const i64[4] = [-1, 0, 1000, 6000];
    for di in 0..4 {
        for bi in 0..4 {
            let exp = discs[di] >= 0 && discs[di] <= 10000 && bps[bi] >= 0 && bps[bi] <= 5000;
            let r = business_invoice::render_invoice(10000, discs[di], bps[bi]);
            let wt = ((10000 - discs[di]) * bps[bi]) / 10000;
            let post = if exp { r.rc == 0 && r.tax == wt && r.grand_total == (10000 - discs[di] + wt) } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
