namespace opt_nonlinear;

import std;
import .internal.opt_nonlinear_core;

struct NlpResult {
    ok:         bool = false,
    rc:         i64  = 0,
    x:          f64  = 0.0,
    objective:  f64  = 0.0,
    multiplier: f64  = 0.0,
}

inline fn nonlinear_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative constraint radius"; }
    return "infeasible nonlinear constraints";
}

// Minimize 0.5 * (x - target)^2 s.t. x^2 <= radius^2 and x >= lo
inline fn solve_constraints(target: f64, radius: f64, lo: f64) -> NlpResult {
    if radius < 0.0 {
        return NlpResult { ok: false, rc: 1, .. };
    }
    if lo > radius {
        return NlpResult { ok: false, rc: 2, .. };
    }
    let eff_lo = if lo > -radius { lo } else { -radius };
    let x = opt_nonlinear_core::project_interval(target, eff_lo, radius);
    let obj = 0.5 * (x - target) * (x - target);
    let mult = if target > radius && radius > 0.0 { (target - radius) / (2.0 * radius) } else { 0.0 };
    return NlpResult { ok: true, rc: 0, x: x, objective: obj, multiplier: mult };
}
