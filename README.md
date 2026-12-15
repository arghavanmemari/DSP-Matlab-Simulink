# DSP MATLAB & Simulink Labs

Curated **Digital Signal Processing (DSP)** laboratory coursework implemented in **MATLAB** and **Simulink**, covering discrete-time sampling & reconstruction, multirate signal processing, cross-correlation & TDOA/DTMF applications, spectral analysis & STFT blind speech separation, FIR/IIR filter realization & stability analysis, and biomedical EEG rhythm extraction & classification.

| Anti-Aliasing & Reconstruction (Simulink) | FIR vs. IIR Filter Comparison (Simulink) |
|---|---|
| ![Anti-Aliasing Simulink Model](01-Sampling-Quantization-and-Reconstruction/figures/sampling_with_antialiasing_model.png) | ![FIR vs IIR Simulink Model](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/figures/fir_vs_iir_simulink_comparison_model.png) |

| Two-Channel STFT Blind Speech Separation | Multi-Channel EEG Rhythm Decomposition |
|---|---|
| ![STFT Speech Separation](04-Spectral-Analysis-STFT-and-Block-Convolution/figures/stft_two_speaker_separation_spectrograms.jpg) | ![EEG Rhythms Time Domain](06-EEG-Signal-Processing-and-Classification/figures/ad_mci_4ch_rhythms_normal.jpg) |

---

## Academic Context

Developed as part of the undergraduate **Digital Signal Processing Laboratory** curriculum in Electrical Engineering. Each module pairs executable MATLAB scripts (`.m`), Simulink models (`.slx`), and Filter Designer sessions (`.fda`) with representative simulation plots and block diagrams.

---

## Curated Lab Modules

### 1. [`01-Sampling-Quantization-and-Reconstruction/`](01-Sampling-Quantization-and-Reconstruction)
- **Uniform PCM Quantization & SQNR** (`uniform_pcm_quantization_snr.m`): 6-bit (`64`-level) uniform mid-tread quantization of a 100 Hz sinusoid sampled at 8 kHz, staircase waveform comparison, and SNR evaluation.
- **FFT Audio Filterbank & Time-Domain Watermarking** (`audio_fft_filterbank_stereo.m`, `audio_time_domain_watermarking.m`): Frequency-domain trapezoidal low-pass / complementary high-pass stereo channel separation (`fc = 3 kHz`) and informed additive audio watermarking.
- **Simulink Anti-Aliasing & Zero-Order Hold (ZOH) Reconstruction** (`anti_aliasing_sampling_simulink.slx`, `sim_parameters.m`, `zoh_reconstruction_simulink.slx`, `zoh_reconstruction_spectrum.m`): Multi-tone (`10 Hz + 85 Hz`) sampling at `Fs = 100 Hz` vs. `1000 Hz` with/without analog anti-aliasing prefiltering, plus ZOH staircase distortion analysis and low-pass reconstruction spectrum inspection.

### 2. [`02-Multirate-Processing-and-Aliasing/`](02-Multirate-Processing-and-Aliasing)
- **Nyquist Boundary & Sub-Nyquist Folding** (`nyquist_sampling_aliasing_demo.m`): Time- and frequency-domain behavior of a 15 Hz tone across `Fs = 20, 30, 50, 1000 Hz`.
- **Decimation with Anti-Aliasing Filtering** (`downsampling_anti_aliasing_filter.m`): Downsampling by `M = 4` (`Fs = 2000 -> 500 Hz`) on a `180 Hz + 380 Hz` composite signal with and without a 6th-order 250 Hz Butterworth anti-aliasing filter.
- **Interpolation & Anti-Imaging Filtering** (`upsampling_interpolation_comparison.m`): Upsampling by `L = 4` via zero-insertion + Butterworth anti-imaging low-pass filtering compared against time-domain linear interpolation (`interp1`).

### 3. [`03-Correlation-TDOA-DTMF-and-Z-Transform/`](03-Correlation-TDOA-DTMF-and-Z-Transform)
- **Discrete-Time Signals, Convolution & Echo Systems** (`discrete_elementary_signals.m`, `convolution_and_deconvolution.m`, `multi_echo_fir_audio_generator.m`): Elementary sequences, LTI system identification via `deconv`, and 10-tap decaying FIR echo synthesis.
- **Acoustic Echo & Radar Array TDOA Estimation** (`acoustic_echo_xcorr_estimation.m`, `radar_tdoa_angle_estimation.m`, `data/*.dat`): Cross-correlation (`xcorr`) peak detection for reflector distance & noisy impulse-response estimation under AWGN, plus 20 MHz sensor-array Time-Difference-of-Arrival (TDOA) direction-of-arrival tracking and quadratic trajectory prediction.
- **Non-Stationary Spectrograms & Dual-Method DTMF Decoder** (`chirp_fm_spectrogram_synthesis.m`, `dtmf_decoder_xcorr_and_filterbank.m`): Quadratic/aliased linear FM chirps, beat tones, and decaying FM bell synthesis; DTMF key decoding across `0–30 dB` SNR via matched cross-correlation vs. a 4th-order IIR bandpass filterbank, plus live microphone capture.
- **Symbolic & Numerical Z-Transform** (`z_transform_partial_fractions.m`, `symbolic_forward_z_transform.m`, `symbolic_inverse_z_transform.m`): Partial-fraction expansion (`residuez`) and closed-form `ztrans` / `iztrans` analysis.

### 4. [`04-Spectral-Analysis-STFT-and-Block-Convolution/`](04-Spectral-Analysis-STFT-and-Block-Convolution)
- **DFT/FFT & Window Spectral Leakage** (`multitone_fft_spectrum_analysis.m`, `windowing_spectral_leakage_comparison.m`): Two-sided `fftshift` normalization and sidelobe/mainlobe comparison across Rectangular, Triangular, and Hamming windows (`N = 240`, `1024`-point FFT).
- **2D FFT Magnitude vs. Phase Importance** (`image_2d_fft_magnitude_phase_swap.m`): Grayscale (`cameraman.tif`) and per-channel RGB 2D Fourier magnitude-phase swapping and phase-only (`|F| = 1`) structural reconstruction.
- **Fast Block Convolution** (`overlap_add_and_overlap_save_convolution.m`): Radix-2 FFT block filtering using **Overlap-Add (OLA)** and **Overlap-Save (OLS)** verified against direct linear `conv`.
- **Two-Channel STFT Blind Speech Separation** (`stft_phase_mask_speech_separation.m`, `STFT_DFT.m`, `iSTFT_OLA.m`, `brian_and_stef_2chan16K.wav`): Short-Time Fourier Transform analysis/synthesis with 50%-overlapped Hamming windows and inter-microphone phase-difference binary time-frequency masking to separate two simultaneous speakers.

### 5. [`05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/`](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay)
- **All-Pass Group Delay & Phase Dispersion** (`allpass_group_delay_ringing.m`): 12-stage cascaded 2nd-order all-pass IIR resonator (`r = 0.9995`, `f_res = 600 Hz`) demonstrating flat unity magnitude, nonlinear phase, narrowband `grpdelay` peaking, and audible dispersive ringing on a 50 ms pulse.
- **FIR Filter Structures, FDATool & Simulink Profiling** (`fir_structures_and_noise_suppression.slx`, `fir_direct_form_i_benchmark.slx`, `fir_discrete_filter_block_benchmark.slx`, `fir_equiripple_lowpass_*.fda`): Direct Form I vs. folded linear-phase symmetric FIR structure (reducing multipliers from 7 to 4), Equiripple low-pass design for 50 Hz interference suppression, and Simulink Profiler execution-time benchmarking.
- **IIR Realization, Unit-Circle Stability & Kaiser-FIR vs. Butterworth-IIR** (`iir_realization_comparison_and_stability.slx`, `iir_butterworth_lowpass_order2.fda`, `fir_vs_iir_kaiser_butterworth_comparison.m`): Direct-form biquad step/impulse response, feedback gain perturbation pushing poles outside the unit circle (`|p| > 1`), and order/phase comparison between a 36th-order Kaiser-window FIR filter and an 8th-order Butterworth IIR filter meeting identical passband/stopband specs (`Fp = 1 kHz`, `Fst = 1.5 kHz`, `Rp = 1 dB`, `Rs = 40 dB`, `Fs = 8 kHz`).

### 6. [`06-EEG-Signal-Processing-and-Classification/`](06-EEG-Signal-Processing-and-Classification)
- **Statistical & Wavelet-Entropy Feature Extractor** (`extract_eeg_features.m`): Extracts 6 features per channel/sub-band (Mean, Variance, Skewness, Kurtosis, Shannon Wavelet Entropy, Average Power).
- **Single-Channel Epileptic EEG Analysis** (`single_channel_epilepsy_eeg_analysis.m`): Healthy vs. interictal vs. ictal seizure EEG (`Fs = 173.61 Hz`), zero-phase 49–51 Hz Butterworth notch filtering (`filtfilt`), 5-band rhythm decomposition (Delta, Theta, Alpha, Beta, Gamma), and hold-out **KNN** & **MLP (`patternnet`)** classification.
- **Four-Channel Alzheimer's & MCI EEG Classification** (`four_channel_alzheimers_mci_eeg_classification.m`): Multi-channel preprocessing (`Fs = 128 Hz`), per-channel rhythm isolation, 24-dimensional feature fusion across 4 channels, and binary KNN (`k = 3, 5`) vs. two-layer MLP (`[15 10]`) classification for Normal vs. MCI and Normal vs. AD cohorts (compatible with the public [Mendeley AD/MCI/Normal 4-Channel EEG Dataset](https://data.mendeley.com/datasets/sgzbgwjfkr/5)).

---

## Repository Curation & Intentional Exclusions

To keep this repository clean, self-contained, and lightweight (`~7.3 MB` vs. `>70 MB` raw lab archive), the following generated artifacts and external binary blobs were intentionally excluded (and added to [`.gitignore`](.gitignore)):

- **Simulink & MATLAB Temporary Caches:** `slprj/` build directories, packaged cache files (`*.slxc`), and editor autosave backups (`*.asv`).
- **Large External `.mat` Biomedical Datasets (~42 MB):** `normal.mat`, `AD.mat`, `MCI.mat`, and `EEG_data.mat` used by Module 06. Place these `.mat` files in `06-EEG-Signal-Processing-and-Classification/` locally before running the EEG scripts.
- **Heavy / Duplicate Media & Serialized `.fig` Files:** Multi-megabyte MATLAB `.fig` captures (`51.fig`, `11.fig`), duplicate music/voice `.mp3`/`.wav` recordings and generated output audio (`Homayoun.mp3`, `homayoon.wav`, `watermarked_voice.wav`, `Speaker*_recovered.wav`, `ringing_effect.wav`), stock test photos, repetitive piano-note exercises, and raw `.docx` lab reports (key Simulink block diagrams, Filter Designer responses, and Scope/Spectrum Analyzer plots were extracted directly into each module's `figures/` directory).

---

## Requirements

- **MATLAB** R2021a or newer
- **Simulink**
- **Signal Processing Toolbox** & **DSP System Toolbox**
- **Wavelet Toolbox**, **Statistics and Machine Learning Toolbox**, and **Deep Learning Toolbox** *(for Module 06 EEG entropy features, KNN, and `patternnet` MLP classifiers)*
- **Symbolic Math Toolbox** *(for Module 03 symbolic `ztrans` / `iztrans` scripts)*
