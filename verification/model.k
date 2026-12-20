import std;
import math;
import opt_nonlinear from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rs = [-1.0, 0.0, 2.0];
    let los = [-1.0, 0.0, 2.0, 3.0];
    for ri in 0..3 {
        let rad = rs[ri];
        for li in 0..4 {
            let lo = los[li];
            let res = opt_nonlinear::solve_constraints(1.0, rad, lo);
            let expected = rad >= 0.0 && lo <= rad;
            let post = if expected {
                res.rc == 0 && res.x * res.x <= rad * rad + 1.0e-9 && res.x >= lo - 1.0e-9 && res.multiplier >= 0.0
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
