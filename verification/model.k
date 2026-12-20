import std;
import math;
import science_diff from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let hs = [0.0, 0.01, 0.5, 1.0, 2.0];
    for hi in 0..5 {
        let h = hs[hi];
        for xi in 0..3 {
            let x = xi * 1.0;
            let res = science_diff::derivative(1.0, 2.0, 3.0, 1.0, x, h);
            let exp = h > 1.0e-8 && h <= 1.0;
            let exact1 = 2.0 + 6.0 * x + 3.0 * x * x;
            let exact2 = 6.0 + 6.0 * x;
            let post = if exp {
                res.rc == 0 && abs(res.first - exact1) < 1.0e-7 && abs(res.second - exact2) < 1.0e-5
            } else {
                res.rc == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
