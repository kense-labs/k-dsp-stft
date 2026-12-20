import std;
import dsp_stft from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ffts: i64[2] = [256, 300];
    let hops: i64[3] = [0, 128, 300];
    for fi in 0..2 {
        for hi in 0..3 {
            let ff = ffts[fi];
            let hp = hops[hi];
            var s = dsp_stft::StftSpec { signal_len: 1024, fft_size: ff, hop_size: hp };
            let res = dsp_stft::analyze_frames(s);
            let exp = (ff == 256) && (hp >= 1 && hp <= ff);
            let post = if exp {
                res.rc == 0 && res.freq_bins == 129 && res.frame_count == 7
            } else {
                res.rc > 0 && res.frame_count == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
