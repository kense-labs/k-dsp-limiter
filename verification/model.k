import std;
import dsp_limiter from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sams:  i64[4] = [-800, -200, 200, 800];
    let ceils: i64[2] = [0, 500];
    for si in 0..4 {
        for ci in 0..2 {
            let s = sams[si];
            let c = ceils[ci];
            let res = dsp_limiter::limit_peak(s, c);
            let exp = c > 0;
            let post = if exp {
                res.rc == 0 && abs(res.out_sample) <= c && res.engaged == (abs(s) > c)
            } else {
                res.rc > 0 && res.out_sample == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
