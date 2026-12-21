namespace science_diff;

import std;
import math;
import .internal.science_diff_core;

struct DiffResult {
    ok:      bool = false,
    rc:      i64  = 0,
    first:   f64  = 0.0,
    second:  f64  = 0.0,
    err_est: f64  = 0.0,
}

inline fn diff_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "step size h out of safe range (1e-8, 1.0]";
}

inline fn derivative(c0: f64, c1: f64, c2: f64, c3: f64, x: f64, h: f64) -> DiffResult {
    if h <= 1.0e-8 || h > 1.0 {
        return DiffResult { ok: false, rc: 1, .. };
    }
    let fp = science_diff_core::eval_poly(c0, c1, c2, c3, x + h);
    let fm = science_diff_core::eval_poly(c0, c1, c2, c3, x - h);
    let f0 = science_diff_core::eval_poly(c0, c1, c2, c3, x);
    let d1_h = (fp - fm) / (2.0 * h);
    let hh = 0.5 * h;
    let d1_hh = (science_diff_core::eval_poly(c0, c1, c2, c3, x + hh) - science_diff_core::eval_poly(c0, c1, c2, c3, x - hh)) / (2.0 * hh);
    // Richardson extrapolation cancels O(h^2) error -> exact for cubics!
    let rich = (4.0 * d1_hh - d1_h) / 3.0;
    let d2 = (fp - 2.0 * f0 + fm) / (h * h);
    return DiffResult { ok: true, rc: 0, first: rich, second: d2, err_est: abs(rich - d1_hh) };
}
