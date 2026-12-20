namespace linalg_blas;

import std;
import math;
import .internal.linalg_blas_core;

struct GemmResult {
    ok:   bool     = false,
    rc:   i64      = 0,
    rows: i64      = 0,
    cols: i64      = 0,
    out:  f64[256] = [0.0; 256],
}

fn blas_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid matrix shape"; }
    if rc == 2 { return "input length mismatch"; }
    return "non-finite element";
}

fn gemm(a: const f64[:], b: const f64[:], c: const f64[:], m: i64, k: i64, n: i64, alpha: f64, beta: f64) -> GemmResult {
    if m < 1 || k < 1 || n < 1 || m > 16 || k > 16 || n > 16 {
        return GemmResult { ok: false, rc: 1, .. };
    }
    if a.len != m * k || b.len != k * n || c.len != m * n {
        return GemmResult { ok: false, rc: 2, .. };
    }
    if !is_finite(alpha) || !is_finite(beta) || !linalg_blas_core::all_finite(a, m * k) || !linalg_blas_core::all_finite(b, k * n) || !linalg_blas_core::all_finite(c, m * n) {
        return GemmResult { ok: false, rc: 3, .. };
    }
    var res = GemmResult { ok: true, rc: 0, rows: m, cols: n, .. };
    for i in 0..m {
        for j in 0..n {
            let v = alpha * linalg_blas_core::dot_row_col(a, b, i, j, k, n) + beta * c[i * n + j];
            if !is_finite(v) {
                return GemmResult { ok: false, rc: 3, .. };
            }
            res.out[i * n + j] = v;
        }
    }
    return res;
}
