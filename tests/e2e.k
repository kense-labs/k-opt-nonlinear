import std;
import math;
import opt_nonlinear from "..";

fn main() {
    let r = opt_nonlinear::solve_constraints(5.0, 2.0, 0.0);
    assert(r.ok && abs(r.x - 2.0) < 1.0e-12 && abs(r.objective - 4.5) < 1.0e-12 && r.multiplier > 0.0);

    let inf = opt_nonlinear::solve_constraints(5.0, 2.0, 3.0);
    assert(!inf.ok && inf.rc == 2);
    assert(opt_nonlinear::nonlinear_diagnostic(inf.rc) == "infeasible nonlinear constraints");

    let eq = opt_nonlinear::solve_constraints(5.0, 2.0, 2.0);
    assert(eq.ok && abs(eq.x - 2.0) < 1.0e-12);
    print("E2E OK");
}
