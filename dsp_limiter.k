namespace dsp_limiter;

import std;
import .internal.dsp_limiter_core;

struct LimiterResult {
    ok:         bool = false,
    rc:         i64  = 0,
    out_sample: i64  = 0,
    engaged:    bool = false,
}

inline fn limiter_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ceiling_threshold"; }
    return "unknown_error";
}

inline fn limit_peak(sample: i64, ceiling: i64) -> LimiterResult {
    if ceiling <= 0 || ceiling > 32767 {
        return LimiterResult { ok: false, rc: 1, .. };
    }
    if abs(sample) > ceiling {
        return LimiterResult { ok: true, rc: 0, out_sample: dsp_limiter_core::clamp_peak(sample, ceiling), engaged: true };
    }
    return LimiterResult { ok: true, rc: 0, out_sample: sample, engaged: false };
}
