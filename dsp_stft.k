namespace dsp_stft;

import std;
import .internal.dsp_stft_core;

struct StftSpec {
    signal_len: i64 = 1024,
    fft_size:   i64 = 256,
    hop_size:   i64 = 128,
}

struct StftPlan {
    ok:          bool = false,
    rc:          i64  = 0,
    frame_count: i64  = 0,
    freq_bins:   i64  = 0,
}

inline fn stft_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_fft_window_size"; }
    if rc == 2 { return "invalid_hop_size"; }
    if rc == 3 { return "signal_shorter_than_window"; }
    return "unknown_error";
}

inline fn analyze_frames(req: StftSpec&) -> StftPlan {
    if !dsp_stft_core::is_pow2(req.fft_size) || req.fft_size < 4 || req.fft_size > 16384 {
        return StftPlan { ok: false, rc: 1, .. };
    }
    if req.hop_size <= 0 || req.hop_size > req.fft_size {
        return StftPlan { ok: false, rc: 2, .. };
    }
    if req.signal_len < req.fft_size {
        return StftPlan { ok: false, rc: 3, .. };
    }
    let frames = (req.signal_len - req.fft_size) / req.hop_size + 1;
    return StftPlan { ok: true, rc: 0, frame_count: frames, freq_bins: req.fft_size / 2 + 1 };
}
