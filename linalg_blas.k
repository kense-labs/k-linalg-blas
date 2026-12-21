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

inline fn blas_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid matrix shape"; }
    if rc == 2 { return "input length mismatch"; }
    return "non-finite element";
}

inline fn gemm(a: const f64[:], b: const f64[:], c: const f64[:], m: i64, k: i64, n: i64, alpha: f64, beta: f64) -> GemmResult {
    if m < 1 || k < 1 || n < 1 || m > 16 || k > 16 || n > 16 {
        return GemmResult { ok: false, rc: 1, .. };
    }
    if a.len != m * k || b.len != k * n || c.len != m * n {
        return GemmResult { ok: false, rc: 2, .. };
    }
    if !is_finite(alpha) || !is_finite(beta) || !linalg_blas_core::all_finite(a, m * k) || !linalg_blas_core::all_finite(b, k * n) || !linalg_blas_core::all_finite(c, m * n) {
        return GemmResult { ok: false, rc: 3, .. };
    }
    var la: f64[256] = [0.0; 256];
    var lb: f64[256] = [0.0; 256];
    var lc: f64[256] = [0.0; 256];
    for idx in 0..a.len { la[idx & 255] = a[idx]; }
    for idx in 0..b.len { lb[idx & 255] = b[idx]; }
    for idx in 0..c.len { lc[idx & 255] = c[idx]; }
    var res = GemmResult { ok: true, rc: 0, rows: m, cols: n, .. };
    for i in 0..m {
        let in_off = i * n;
        for j in 0..n {
            let ij = (in_off + j) & 255;
            let v = alpha * linalg_blas_core::dot_row_col(la, lb, i, j, k, n) + beta * lc[ij];
            if !is_finite(v) {
                return GemmResult { ok: false, rc: 3, .. };
            }
            res.out[ij] = v;
        }
    }
    return res;
}
