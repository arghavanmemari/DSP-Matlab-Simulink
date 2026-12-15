# DSP MATLAB & Simulink Labs

Undergraduate **Digital Signal Processing (DSP) Laboratory** exercises implemented in **MATLAB** and **Simulink**. The six lab folders cover sampling and reconstruction, multirate processing, cross-correlation (TDOA and DTMF decoding), FFT/STFT spectral analysis, FIR/IIR filter design and stability, and EEG feature extraction and classification.

| Anti-Aliasing & Reconstruction (Simulink) | FIR vs. IIR Filter Comparison (Simulink) |
|---|---|
| ![Anti-Aliasing Simulink Model](01-Sampling-Quantization-and-Reconstruction/figures/sampling_with_antialiasing_model.png) | ![FIR vs IIR Simulink Model](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/figures/fir_vs_iir_simulink_comparison_model.png) |

| Two-Channel STFT Speech Separation | Multi-Channel EEG Rhythm Decomposition |
|---|---|
| ![STFT Speech Separation](04-Spectral-Analysis-STFT-and-Block-Convolution/figures/stft_two_speaker_separation_spectrograms.jpg) | ![EEG Rhythms Time Domain](06-EEG-Signal-Processing-and-Classification/figures/ad_mci_4ch_rhythms_normal.jpg) |

---

## Lab Modules

### 1. [`01-Sampling-Quantization-and-Reconstruction/`](01-Sampling-Quantization-and-Reconstruction)
- **Uniform PCM Quantization** (`uniform_pcm_quantization_snr.m`): 6-bit (`64`-level) uniform quantization of a 100 Hz sine wave sampled at 8 kHz and staircase waveform plot.
- **FFT Audio Filtering & Time-Domain Watermarking** (`audio_fft_filterbank_stereo.m`, `audio_time_domain_watermarking.m`): Frequency-domain trapezoidal low-pass / high-pass stereo channel split (`fc = 3 kHz`) and simple additive voice watermarking on a local `.wav` file.
- **Simulink Anti-Aliasing & Zero-Order Hold (ZOH) Reconstruction** (`anti_aliasing_sampling_simulink.slx`, `sim_parameters.m`, `zoh_reconstruction_simulink.slx`, `zoh_reconstruction_spectrum.m`): Sampling a `10 Hz + 85 Hz` input at `Fs = 100 Hz` vs. `1000 Hz` with and without an analog anti-aliasing prefilter, plus ZOH staircase reconstruction and low-pass smoothing.

### 2. [`02-Multirate-Processing-and-Aliasing/`](02-Multirate-Processing-and-Aliasing)
- **Nyquist Rate & Aliasing Demo** (`nyquist_sampling_aliasing_demo.m`): Time-domain samples and FFT magnitude spectra of a 15 Hz cosine at `Fs = 20, 30, 50, 1000 Hz`.
- **Downsampling with Anti-Aliasing Filter** (`downsampling_anti_aliasing_filter.m`): Decimation by `M = 4` (`Fs = 2000 -> 500 Hz`) on a `180 Hz + 380 Hz` signal with and without a 6th-order 250 Hz Butterworth low-pass filter.
- **Upsampling & Interpolation** (`upsampling_interpolation_comparison.m`): Upsampling by `L = 4` using zero-insertion and a Butterworth anti-imaging filter, compared with `interp1` linear interpolation.

### 3. [`03-Correlation-TDOA-DTMF-and-Z-Transform/`](03-Correlation-TDOA-DTMF-and-Z-Transform)
- **Elementary Sequences, Convolution & Echo Filter** (`discrete_elementary_signals.m`, `convolution_and_deconvolution.m`, `multi_echo_fir_audio_generator.m`): Basic discrete-time signals, linear convolution/deconvolution (`conv`, `deconv`), and FIR echo generation.
- **Echo Delay & Sensor-Array TDOA Estimation** (`acoustic_echo_xcorr_estimation.m`, `radar_tdoa_angle_estimation.m`, `data/*.dat`): Cross-correlation (`xcorr`) peak detection for echo delay estimation, plus Time-Difference-of-Arrival (TDOA) angle estimation at `Fs = 20 MHz` from recorded sensor-array `.dat` files.
- **Chirp Spectrograms & DTMF Decoder** (`chirp_fm_spectrogram_synthesis.m`, `dtmf_decoder_xcorr_and_filterbank.m`): Quadratic/linear FM chirps and decaying FM bell synthesis; DTMF tone decoding (`0–30 dB` SNR and microphone input) comparing `xcorr` against a 4th-order IIR bandpass filterbank.
- **Z-Transform Exercises** (`z_transform_partial_fractions.m`, `symbolic_forward_z_transform.m`, `symbolic_inverse_z_transform.m`): Partial-fraction expansion (`residuez`) and symbolic `ztrans` / `iztrans` checks.

### 4. [`04-Spectral-Analysis-STFT-and-Block-Convolution/`](04-Spectral-Analysis-STFT-and-Block-Convolution)
- **FFT Spectrum & Window Leakage** (`multitone_fft_spectrum_analysis.m`, `windowing_spectral_leakage_comparison.m`): Centered two-sided FFT (`fftshift`) and spectral leakage comparison for Rectangular, Triangular, and Hamming windows (`N = 240`, `1024`-point FFT).
- **2D FFT Magnitude vs. Phase Swap** (`image_2d_fft_magnitude_phase_swap.m`): Reconstructing `cameraman.tif` and RGB test images after swapping 2D FFT magnitude and phase spectra or setting `|F| = 1`.
- **Overlap-Add & Overlap-Save Block Convolution** (`overlap_add_and_overlap_save_convolution.m`): FFT-based block convolution (OLA and OLS) checked against direct `conv`.
- **Two-Channel STFT Speech Separation** (`stft_phase_mask_speech_separation.m`, `STFT_DFT.m`, `iSTFT_OLA.m`, `brian_and_stef_2chan16K.wav`): STFT / overlap-add inverse STFT using 50%-overlapped Hamming windows and inter-channel phase-difference binary masking on a two-microphone speech recording.

### 5. [`05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/`](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay)
- **All-Pass Group Delay & Dispersive Ringing** (`allpass_group_delay_ringing.m`): 12 cascaded 2nd-order all-pass sections (`r = 0.9995`, `f_res = 600 Hz`) showing unity magnitude response, nonlinear phase, narrowband group-delay peaking (`grpdelay`), and ringing on a 50 ms pulse.
- **FIR Structures, Filter Designer & Simulink Profiler** (`fir_structures_and_noise_suppression.slx`, `fir_direct_form_i_benchmark.slx`, `fir_discrete_filter_block_benchmark.slx`, `fir_equiripple_lowpass_*.fda`): Direct Form I vs. folded symmetric linear-phase FIR implementation (7 vs. 4 multipliers), equiripple low-pass filtering of 50 Hz noise, and Simulink Profiler timing comparison.
- **IIR Realization, Stability & Kaiser-FIR vs. Butterworth-IIR** (`iir_realization_comparison_and_stability.slx`, `iir_butterworth_lowpass_order2.fda`, `fir_vs_iir_kaiser_butterworth_comparison.m`): Biquad step/impulse response, pole movement outside the unit circle (`|p| > 1`), and comparing a 36th-order Kaiser FIR filter against an 8th-order Butterworth IIR filter for the same passband/stopband specs (`Fp = 1 kHz`, `Fst = 1.5 kHz`, `Rp = 1 dB`, `Rs = 40 dB`, `Fs = 8 kHz`).

### 6. [`06-EEG-Signal-Processing-and-Classification/`](06-EEG-Signal-Processing-and-Classification)
- **Feature Extraction Helper** (`extract_eeg_features.m`): Computes 6 features per signal segment (mean, variance, skewness, kurtosis, Shannon wavelet entropy, and average power).
- **Single-Channel Epileptic EEG Classification** (`single_channel_epilepsy_eeg_analysis.m`): Healthy, interictal, and seizure EEG preprocessing (`Fs = 173.61 Hz`), 49–51 Hz zero-phase Butterworth notch filtering (`filtfilt`), 5-band rhythm filtering (Delta, Theta, Alpha, Beta, Gamma), and hold-out KNN / MLP (`patternnet`) classification.
- **Four-Channel Alzheimer's & MCI EEG Classification** (`four_channel_alzheimers_mci_eeg_classification.m`): Four-channel preprocessing (`Fs = 128 Hz`), sub-band decomposition, 24 extracted features across 4 channels, and binary KNN (`k = 3, 5`) vs. two-layer MLP (`[15 10]`) tests for Normal vs. MCI and Normal vs. AD subjects (uses the [Mendeley AD/MCI/Normal 4-Channel EEG Dataset](https://data.mendeley.com/datasets/sgzbgwjfkr/5)).

---

## Excluded Datasets & Local Input Files

Simulink build caches (`slprj/`, `*.slxc`), autosaves (`*.asv`), large `.fig` files, generated `.wav` outputs, and external lab datasets are excluded via [`.gitignore`](.gitignore) to keep the repository lightweight. Representative plots and Simulink diagrams from each session are saved under each module's `figures/` folder.

To re-run scripts that read external lab media or biomedical datasets locally:
- **Module 06 (`.mat` EEG datasets):** Place `EEG_data.mat` (epilepsy script) and `Normal.mat` (or `normal.mat`), `MCI.mat`, and `AD.mat` (4-channel AD/MCI script) inside `06-EEG-Signal-Processing-and-Classification/`.
- **Modules 01, 03, 04 (local audio/image test files):** Provide your own sample `.wav` clips (`homayoon.wav`, `my_voice.wav`, `echo.wav`, `DialedSequence_*.wav`) or RGB test images (`5.jpg`, `6.jpg`) in the corresponding module folder, or update the filename at the top of the script. (`brian_and_stef_2chan16K.wav` and `data/*.dat` are included in the repo.)

---

## Requirements

- **MATLAB** (tested on R2021a+) and **Simulink**
- **Signal Processing Toolbox** & **DSP System Toolbox**
- **Image Processing Toolbox** *(Module 04 2D FFT script)*
- **Symbolic Math Toolbox** *(Module 03 symbolic Z-transform scripts)*
- **Wavelet Toolbox**, **Statistics and Machine Learning Toolbox**, and **Deep Learning Toolbox** *(Module 06 EEG scripts)*

## Author

**Arghavan Memari**
