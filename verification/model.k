import std;
import math;
import linalg_blas from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ms = [0, 1, 2, 16];
    for mi in 0..4 {
        let m = ms[mi];
        for n in 1..3 {
            for k in 1..3 {
                for beta_i in 0..2 {
                    var a: f64[>..] = [];
                    var b: f64[>..] = [];
                    var c: f64[>..] = [];
                    let mm = if m < 1 { 1 } else { m };
                    for i in 0..(mm * k) { a.push((i % 3 + 1) * 1.0); }
                    for i in 0..(k * n) { b.push((i % 2 + 1) * 1.0); }
                    for i in 0..(mm * n) { c.push(1.0); }
                    let beta = beta_i * 1.0;
                    let res = linalg_blas::gemm(a[..], b[..], c[..], m, k, n, 1.0, beta);
                    let exp = m >= 1 && m <= 16;
                    var post = !exp && res.rc == 1;
                    if exp {
                        var sum = 0.0;
                        for t in 0..k { sum += a[t] * b[t * n]; }
                        post = res.rc == 0 && res.rows == m && res.cols == n && abs(res.out[0] - (sum + beta)) < 1.0e-12;
                    }
                    law(idx, exp, res.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
