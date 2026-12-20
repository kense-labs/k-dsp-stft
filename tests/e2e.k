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
    print("E2E OK");
}
