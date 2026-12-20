import std;
import math;
import science_diff from "..";

fn main() {
    // f(x) = 1 + 2x + 3x^2 + 4x^3 -> f'(2)=62, f''(2)=54
    let r = science_diff::derivative(1.0, 2.0, 3.0, 4.0, 2.0, 0.01);
    assert(r.ok && abs(r.first - 62.0) < 1.0e-8 && abs(r.second - 54.0) < 1.0e-6);

    let bad = science_diff::derivative(1.0, 2.0, 3.0, 4.0, 2.0, 0.0);
    assert(!bad.ok && bad.rc == 1);
    assert(science_diff::diff_diagnostic(bad.rc) == "step size h out of safe range (1e-8, 1.0]");

    let r2 = science_diff::derivative(5.0, -3.0, 2.0, 0.0, 1.0, 1.0);
    assert(r2.ok && abs(r2.first - 1.0) < 1.0e-10 && abs(r2.second - 4.0) < 1.0e-10);
    print("E2E OK");
}
