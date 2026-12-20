import std;
import math;
import linalg_blas from "..";

fn main() {
    let a = [1.0, 2.0, 3.0, 4.0];
    let b = [5.0, 6.0, 7.0, 8.0];
    let c = [1.0, 1.0, 1.0, 1.0];
    let r = linalg_blas::gemm(a[..], b[..], c[..], 2, 2, 2, 1.0, 1.0);
    assert(r.ok && r.rc == 0 && abs(r.out[0] - 20.0) < 1.0e-12 && abs(r.out[3] - 51.0) < 1.0e-12);

    let bad = linalg_blas::gemm(a[..], b[..], c[..], 0, 2, 2, 1.0, 0.0);
    assert(!bad.ok && bad.rc == 1);
    assert(linalg_blas::blas_diagnostic(bad.rc) == "invalid matrix shape");

    let id = [1.0, 0.0, 0.0, 1.0];
    let z = [0.0, 0.0, 0.0, 0.0];
    let r2 = linalg_blas::gemm(a[..], id[..], z[..], 2, 2, 2, 2.0, 0.0);
    assert(r2.ok && abs(r2.out[0] - 2.0) < 1.0e-12 && abs(r2.out[3] - 8.0) < 1.0e-12);

    let bad_len = linalg_blas::gemm(a[..], b[..], c[..], 2, 1, 2, 1.0, 0.0);
    assert(!bad_len.ok && bad_len.rc == 2);
    assert(linalg_blas::blas_diagnostic(0) == "ok");
    assert(linalg_blas::blas_diagnostic(2) == "input length mismatch");
    let bad_inf = linalg_blas::gemm(a[..], b[..], c[..], 2, 2, 2, exp(1000.0), 0.0);
    assert(!bad_inf.ok && bad_inf.rc == 3);
    assert(linalg_blas::blas_diagnostic(3) == "non-finite element");
    let big = [1.0e200];
    let z1 = [0.0];
    let ovf = linalg_blas::gemm(big[..], big[..], z1[..], 1, 1, 1, 1.0, 0.0);
    assert(!ovf.ok && ovf.rc == 3);
    print("E2E OK");
}
