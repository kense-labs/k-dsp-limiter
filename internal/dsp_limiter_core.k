namespace dsp_limiter_core;

import std;

inline fn clamp_peak(v: i64, ceil: i64) -> i64 {
    if v > ceil { return ceil; }
    return if v < -ceil { -ceil } else { v };
}
