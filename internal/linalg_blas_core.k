namespace linalg_blas_core;

import std;
import math;

fn all_finite(xs: const f64[:], len: i64) -> bool {
    for i in 0..len {
        if !is_finite(xs[i]) { return false; }
    }
    return true;
}

fn dot_row_col(a: const f64[:], b: const f64[:], row: i64, col: i64, k: i64, n: i64) -> f64 {
    var acc = 0.0;
    for t in 0..k {
        acc += a[row * k + t] * b[t * n + col];
    }
    return acc;
}
