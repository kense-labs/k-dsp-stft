import std;
import dsp_stft from "..";

fn main() {
    var s = dsp_stft::StftSpec { signal_len: 1024, fft_size: 256, hop_size: 128 };
    let r = dsp_stft::analyze_frames(s);
    assert(r.ok && r.frame_count == 7 && r.freq_bins == 129);

    var bad = dsp_stft::StftSpec { signal_len: 1024, fft_size: 256, hop_size: 300 };
    let e = dsp_stft::analyze_frames(bad);
    assert(!e.ok && e.rc == 2);
    assert(dsp_stft::stft_diagnostic(e.rc) == "invalid_hop_size");
    assert(dsp_stft::stft_diagnostic(0) == "ok");
    assert(dsp_stft::stft_diagnostic(1) == "invalid_fft_window_size");
    assert(dsp_stft::stft_diagnostic(2) == "invalid_hop_size");
    assert(dsp_stft::stft_diagnostic(3) == "signal_shorter_than_window");
    assert(dsp_stft::stft_diagnostic(99) == "unknown_error");
    var cov_s_1 = dsp_stft::StftSpec { signal_len: 1024, fft_size: 3, hop_size: 128 };
    let cov_r_1 = dsp_stft::analyze_frames(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_sh = dsp_stft::StftSpec { signal_len: 100, fft_size: 256, hop_size: 128 };
    let cov_e3 = dsp_stft::analyze_frames(cov_sh);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}
