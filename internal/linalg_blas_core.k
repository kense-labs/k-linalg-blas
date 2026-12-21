namespace linalg_blas_core;

import std;
import math;

inline fn all_finite(xs: const f64[:], len: i64) -> bool {
    for i in 0..len {
        if !is_finite(xs[i]) { return false; }
    }
    return true;
}

inline fn dot_row_col(a: const f64[256]&, b: const f64[256]&, row: i64, col: i64, k: i64, n: i64) -> f64 {
    let rk = row * k;
    var acc = 0.0;
    for t in 0..k {
        acc += a[(rk + t) & 255] * b[(t * n + col) & 255];
    }
    return acc;
}
