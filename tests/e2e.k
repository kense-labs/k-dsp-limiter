import std;
import dsp_limiter from "..";

fn main() {
    let r = dsp_limiter::limit_peak(-800, 500);
    assert(r.ok && r.out_sample == -500 && r.engaged);

    let e = dsp_limiter::limit_peak(100, 0);
    assert(!e.ok && e.rc == 1);
    assert(dsp_limiter::limiter_diagnostic(e.rc) == "invalid_ceiling_threshold");
    print("E2E OK");
}
