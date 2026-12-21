namespace science_diff_core;

import std;

inline fn eval_poly(c0: f64, c1: f64, c2: f64, c3: f64, x: f64) -> f64 {
    return c0 + x * (c1 + x * (c2 + x * c3));
}
