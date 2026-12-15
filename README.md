# DSP Matlab Simulink

MATLAB and Simulink lab assignments from the **Digital Signal Processing (DSP)** course instructed by **Dr. Javadian** (Shahid Beheshti University):

| Folder | Topic | Main tools |
|---|---|---|
| [01-Sampling-Quantization-and-Reconstruction](01-Sampling-Quantization-and-Reconstruction/) | Uniform 6-bit PCM quantization, FFT audio filterbank, additive voice watermarking, Simulink anti-aliasing, and Zero-Order Hold (ZOH) reconstruction | `fft`, `fftshift`, `trapmf`, `snr`, Simulink `Zero-Order Hold` |
| [02-Multirate-Processing-and-Aliasing](02-Multirate-Processing-and-Aliasing/) | Nyquist rate boundary, aliasing at low sampling rates, downsampling (`M = 4`) with/without a low-pass filter, and upsampling (`L = 4`) vs. `interp1` | `fft`, `butter`, `filter`, `interp1` |
| [03-Correlation-TDOA-DTMF-and-Z-Transform](03-Correlation-TDOA-DTMF-and-Z-Transform/) | Discrete-time sequences, convolution/deconvolution, echo & sensor-array TDOA delay estimation, chirp/FM spectrograms, DTMF decoding, and Z-transforms | `conv`, `deconv`, `xcorr`, `findpeaks`, `designfilt`, `residuez`, `ztrans`, `iztrans` |
| [04-Spectral-Analysis-STFT-and-Block-Convolution](04-Spectral-Analysis-STFT-and-Block-Convolution/) | Windowing and spectral leakage, 2D image FFT magnitude/phase swapping, Overlap-Add & Overlap-Save block convolution, and 2-channel STFT speech separation | `rectwin`, `triang`, `hamming`, `fft2`, `ifft2`, custom STFT / iSTFT (OLA) |
| [05-FIR-IIR-Filter-Design-Stability-and-Group-Delay](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/) | All-pass IIR group delay & ringing, Simulink Direct Form I vs. symmetric FIR structures, IIR pole-zero stability, and Kaiser FIR vs. Butterworth IIR comparison | `freqz`, `grpdelay`, `kaiserord`, `fir1`, `buttord`, `butter`, Filter Designer (`.fda`) |
| [06-EEG-Signal-Processing-and-Classification](06-EEG-Signal-Processing-and-Classification/) | 50 Hz notch filtering, 5-band EEG rhythm separation (Delta–Gamma), statistical/entropy feature extraction, and KNN / MLP classification (epilepsy & AD/MCI) | `butter`, `filtfilt`, `wentropy`, `fitcknn`, `patternnet` |

Each folder contains its MATLAB scripts (`.m`), Simulink models (`.slx`) or Filter Designer files (`.fda`) where used, and a `figures/` folder with plots and block diagrams taken from the lab runs and reports.

---

## 1. Sampling, Quantization, and Reconstruction

| Anti-aliasing model in Simulink | ZOH output before and after low-pass filtering |
|---|---|
| ![Anti-aliasing Simulink model](01-Sampling-Quantization-and-Reconstruction/figures/sampling_with_antialiasing_model.png) | ![ZOH Scope](01-Sampling-Quantization-and-Reconstruction/figures/zoh_before_after_filter_scope.png) |

- [`uniform_pcm_quantization_snr.m`](01-Sampling-Quantization-and-Reconstruction/uniform_pcm_quantization_snr.m): Quantizes a 100 Hz sine wave (`Fs = 8 kHz`) to `2^6 = 64` uniform levels over `[-5, 5]`, plots the original and staircase (`stairs`) signals, and computes the quantization SNR.
- [`audio_fft_filterbank_stereo.m`](01-Sampling-Quantization-and-Reconstruction/audio_fft_filterbank_stereo.m): Applies a trapezoidal low-pass mask (`fc = 3 kHz`) and complementary high-pass mask (`1 - LPF`) in the FFT domain and plays both bands together as left/right stereo channels.
- [`audio_time_domain_watermarking.m`](01-Sampling-Quantization-and-Reconstruction/audio_time_domain_watermarking.m): Records a 5-second voice clip at `8 kHz`, embeds it additively into a host audio track, and recovers it by subtracting the original host signal.
- [`anti_aliasing_sampling_simulink.slx`](01-Sampling-Quantization-and-Reconstruction/anti_aliasing_sampling_simulink.slx) & [`sim_parameters.m`](01-Sampling-Quantization-and-Reconstruction/sim_parameters.m): Samples a `10 Hz + 85 Hz` input at `Fs = 100 Hz` (where `85 Hz` aliases to `15 Hz` without an anti-aliasing filter) and `Fs = 1000 Hz`. Run `sim_parameters` first to load workspace variables before starting the Simulink model.
- [`zoh_reconstruction_simulink.slx`](01-Sampling-Quantization-and-Reconstruction/zoh_reconstruction_simulink.slx) & [`zoh_reconstruction_spectrum.m`](01-Sampling-Quantization-and-Reconstruction/zoh_reconstruction_spectrum.m): Passes a sampled sine wave through a `Zero-Order Hold` block and a first-order low-pass reconstruction filter, then compares the FFT spectra before and after filtering.

---

## 2. Multirate Processing and Aliasing

| Downsampling (`M = 4`) with and without LPF | Upsampling (`L = 4`) spectra |
|---|---|
| ![Downsampling spectra](02-Multirate-Processing-and-Aliasing/figures/downsampling_with_and_without_lpf.jpg) | ![Upsampling spectra](02-Multirate-Processing-and-Aliasing/figures/upsampling_anti_imaging_spectra.jpg) |

- [`nyquist_sampling_aliasing_demo.m`](02-Multirate-Processing-and-Aliasing/nyquist_sampling_aliasing_demo.m): Samples `cos(2*pi*15*t)` at `Fs = 20, 30, 50, 1000 Hz` to check the `Fs >= 30 Hz` Nyquist threshold in time and frequency.
- [`downsampling_anti_aliasing_filter.m`](02-Multirate-Processing-and-Aliasing/downsampling_anti_aliasing_filter.m): Downsamples `cos(2*pi*180*t) + cos(2*pi*380*t)` (`Fs = 2000 Hz`) by `M = 4` (`Fs_new = 500 Hz`), comparing direct decimation (aliasing of the `380 Hz` tone) against filtering first with a 6th-order `250 Hz` Butterworth low-pass filter.
- [`upsampling_interpolation_comparison.m`](02-Multirate-Processing-and-Aliasing/upsampling_interpolation_comparison.m): Upsamples a `20 Hz` and `100 Hz` composite signal (`Fs = 500 Hz`) by `L = 4` using zero-insertion plus a `60 Hz` Butterworth low-pass filter (removing spectral images and the `100 Hz` component) and compares it with `interp1` linear interpolation.

---

## 3. Correlation, TDOA, DTMF, and Z-Transform

| Sensor-array cross-correlation lags (TDOA) | Aliased linear chirp spectrogram |
|---|---|
| ![TDOA cross-correlation](03-Correlation-TDOA-DTMF-and-Z-Transform/figures/tdoa_cross_correlation_lags.jpg) | ![Aliased chirp spectrogram](03-Correlation-TDOA-DTMF-and-Z-Transform/figures/aliased_linear_chirp_spectrogram.jpg) |

- [`discrete_elementary_signals.m`](03-Correlation-TDOA-DTMF-and-Z-Transform/discrete_elementary_signals.m), [`convolution_and_deconvolution.m`](03-Correlation-TDOA-DTMF-and-Z-Transform/convolution_and_deconvolution.m), [`multi_echo_fir_audio_generator.m`](03-Correlation-TDOA-DTMF-and-Z-Transform/multi_echo_fir_audio_generator.m): Discrete impulse/step/exponential signals, linear convolution and impulse-response recovery (`deconv`), and a 10-echo FIR delay line.
- [`acoustic_echo_xcorr_estimation.m`](03-Correlation-TDOA-DTMF-and-Z-Transform/acoustic_echo_xcorr_estimation.m): Uses `xcorr` and `findpeaks` between the dry and echoed voice signals to estimate echo delay times, distance between reflectors (`v = 340 m/s`), and the channel impulse response `h[n]` with and without `10 dB` white noise.
- [`radar_tdoa_angle_estimation.m`](03-Correlation-TDOA-DTMF-and-Z-Transform/radar_tdoa_angle_estimation.m): Loads three pairs of array recordings from [`data/`](03-Correlation-TDOA-DTMF-and-Z-Transform/data/) (`Fs = 20 MHz`, sensor spacing `d = 500 m`), finds time delays from cross-correlation peaks, estimates arrival angles `theta = asind(c * dt / d)`, and predicts the next angle with `polyfit`.
- [`chirp_fm_spectrogram_synthesis.m`](03-Correlation-TDOA-DTMF-and-Z-Transform/chirp_fm_spectrogram_synthesis.m): Synthesizes a quadratic-phase chirp, a `500 -> 5000 Hz` linear chirp folding at the `4 kHz` Nyquist frequency, beating tones, and a decaying FM bell sound.
- [`dtmf_decoder_xcorr_and_filterbank.m`](03-Correlation-TDOA-DTMF-and-Z-Transform/dtmf_decoder_xcorr_and_filterbank.m): Decodes dialed DTMF keys (`697–941 Hz` low group, `1209–1633 Hz` high group) across `0–30 dB` SNR using both reference-sine cross-correlation and 4th-order IIR bandpass filter energy, plus an interactive microphone recording loop.
- [`z_transform_partial_fractions.m`](03-Correlation-TDOA-DTMF-and-Z-Transform/z_transform_partial_fractions.m), [`symbolic_forward_z_transform.m`](03-Correlation-TDOA-DTMF-and-Z-Transform/symbolic_forward_z_transform.m), [`symbolic_inverse_z_transform.m`](03-Correlation-TDOA-DTMF-and-Z-Transform/symbolic_inverse_z_transform.m): Partial-fraction expansion with `residuez` and symbolic `ztrans` / `iztrans` exercises.

---

## 4. Spectral Analysis, STFT, and Block Convolution

| Rectangular, Triangular, and Hamming windows | 2-channel STFT speaker separation |
|---|---|
| ![Windowing comparison](04-Spectral-Analysis-STFT-and-Block-Convolution/figures/windowing_rect_tri_hamming_spectra.jpg) | ![STFT speaker separation](04-Spectral-Analysis-STFT-and-Block-Convolution/figures/stft_two_speaker_separation_spectrograms.jpg) |

- [`multitone_fft_spectrum_analysis.m`](04-Spectral-Analysis-STFT-and-Block-Convolution/multitone_fft_spectrum_analysis.m) & [`windowing_spectral_leakage_comparison.m`](04-Spectral-Analysis-STFT-and-Block-Convolution/windowing_spectral_leakage_comparison.m): Three-tone (`500, 1200, 1800 Hz` at `Fs = 8 kHz`) spectrum analysis and sidelobe leakage comparison across Rectangular, Triangular, and Hamming windows (`N = 240`, `1024`-point FFT).
- [`image_2d_fft_magnitude_phase_swap.m`](04-Spectral-Analysis-STFT-and-Block-Convolution/image_2d_fft_magnitude_phase_swap.m): Reconstructs `cameraman.tif` from `fft2`, swaps 2D FFT magnitudes and phases between two images (grayscale and RGB), and reconstructs phase-only images (`|F| = 1`) to show that edge/structural geometry lives in the phase spectrum.
- [`overlap_add_and_overlap_save_convolution.m`](04-Spectral-Analysis-STFT-and-Block-Convolution/overlap_add_and_overlap_save_convolution.m): Implements FFT-based **Overlap-Add** and **Overlap-Save** block filtering (`L = 20`) on a 4000-sample signal and verifies both outputs against `conv(x, h)`.
- [`stft_phase_mask_speech_separation.m`](04-Spectral-Analysis-STFT-and-Block-Convolution/stft_phase_mask_speech_separation.m), [`STFT_DFT.m`](04-Spectral-Analysis-STFT-and-Block-Convolution/STFT_DFT.m), [`iSTFT_OLA.m`](04-Spectral-Analysis-STFT-and-Block-Convolution/iSTFT_OLA.m): Computes the STFT (`320`-sample Hamming window, `50%` overlap) of stereo mixture [`brian_and_stef_2chan16K.wav`](04-Spectral-Analysis-STFT-and-Block-Convolution/brian_and_stef_2chan16K.wav), builds binary time-frequency masks from the sign of the inter-channel phase difference `angle(X1) - angle(X2)`, and reconstructs each speaker with Overlap-Add iSTFT.

---

## 5. FIR & IIR Filter Design, Stability, and Group Delay

| Folded symmetric FIR (4 multipliers instead of 7) | Kaiser FIR (order 36) vs. Butterworth IIR (order 8) |
|---|---|
| ![Symmetric folded FIR](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/figures/fir_symmetric_folded_4mult_simulink.png) | ![FIR vs IIR freqz](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/figures/kaiser_fir_vs_butterworth_iir_freqz.png) |

- [`allpass_group_delay_ringing.m`](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/allpass_group_delay_ringing.m): Cascades 12 second-order all-pass stages (`r = 0.9995`, pole angle at `600 Hz`, `Fs = 16 kHz`). Although the magnitude response stays flat (`0 dB`), the nonlinear phase creates a sharp group-delay peak at `600 Hz` that turns a `50 ms` rectangular pulse into a ~2-second ringing tone.
- [`fir_structures_and_noise_suppression.slx`](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/fir_structures_and_noise_suppression.slx), [`fir_direct_form_i_benchmark.slx`](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/fir_direct_form_i_benchmark.slx), [`fir_discrete_filter_block_benchmark.slx`](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/fir_discrete_filter_block_benchmark.slx), and `.fda` designs: Simulink Direct Form I realization, folded symmetric realization exploiting linear-phase tap symmetry (`7 -> 4` multipliers), `50 Hz` noise attenuation with Filter Designer, and Simulink Profiler runtime comparison against the built-in `Discrete FIR Filter` block.
- [`iir_realization_comparison_and_stability.slx`](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/iir_realization_comparison_and_stability.slx) & [`iir_butterworth_lowpass_order2.fda`](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/iir_butterworth_lowpass_order2.fda): Second-order IIR step/impulse responses, Simulink comparison of an order-2 IIR filter against an order-50 FIR filter on a `10 Hz + 50 Hz` input, and feedback gain perturbation (`1.647 -> 1.71`) pushing a pole outside the unit circle into unbounded oscillation.
- [`fir_vs_iir_kaiser_butterworth_comparison.m`](05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/fir_vs_iir_kaiser_butterworth_comparison.m): Designs both a Kaiser-window FIR filter (order `36`) and a Butterworth IIR filter (order `8`) for `Fp = 1 kHz`, `Fst = 1.5 kHz`, `Rp = 1 dB`, `Rs = 40 dB` at `Fs = 8 kHz`, comparing magnitude/phase responses (`freqz`) and filtering of a `200 Hz + 2500 Hz` signal.

---

## 6. EEG Signal Processing and Classification

| Single-channel EEG rhythms (Healthy / Sick / Seizure) | 4-channel EEG rhythms (Normal subject) |
|---|---|
| ![Epilepsy EEG rhythms](06-EEG-Signal-Processing-and-Classification/figures/epilepsy_eeg_rhythm_bands_spectrum.jpg) | ![4-channel EEG rhythms](06-EEG-Signal-Processing-and-Classification/figures/ad_mci_4ch_rhythms_normal.jpg) |

- [`extract_eeg_features.m`](06-EEG-Signal-Processing-and-Classification/extract_eeg_features.m): Computes six features for an EEG segment: mean, variance, skewness, kurtosis, Shannon wavelet entropy (`wentropy`), and average power.
- [`single_channel_epilepsy_eeg_analysis.m`](06-EEG-Signal-Processing-and-Classification/single_channel_epilepsy_eeg_analysis.m): Processes healthy, interictal, and seizure EEG recordings (`EEG_data.mat`, `Fs = 173.61 Hz`) with a 3rd-order `49–51 Hz` Butterworth notch filter (`filtfilt`), separates Delta (`0.1–4 Hz`), Theta (`4–8 Hz`), Alpha (`8–12 Hz`), Beta (`12–30 Hz`), and Gamma (`30–70 Hz`) bands, tabulates per-band features, and trains `70/30` hold-out **KNN** and **MLP (`patternnet`)** classifiers.
- [`four_channel_alzheimers_mci_eeg_classification.m`](06-EEG-Signal-Processing-and-Classification/four_channel_alzheimers_mci_eeg_classification.m): Applies `50 Hz` notch filtering and 5-band decomposition across 4 EEG channels (`Fs = 128 Hz`) for **Normal**, **MCI** (mild cognitive impairment), and **AD** (Alzheimer's disease) subjects ([Mendeley 4-channel EEG dataset](https://data.mendeley.com/datasets/sgzbgwjfkr/5)), concatenates the `4 x 6 = 24` features per subject, and compares KNN (`k = 3, 5`) against a two-layer `[15 10]` MLP on Normal vs. MCI and Normal vs. AD.

> [!NOTE]
> The raw EEG datasets (`EEG_data.mat`, `Normal.mat` / `normal.mat`, `MCI.mat`, and `AD.mat`, ~42 MB total) are excluded from the repository and ignored by `.gitignore`. Place them inside `06-EEG-Signal-Processing-and-Classification/` before running the two EEG scripts.

---

## Excluded Files & How to Run

To keep the repository small (`~7.3 MB` instead of `>70 MB`), temporary and oversized files were left out and added to [`.gitignore`](.gitignore):

- **Simulink caches & backups:** `slprj/`, `*.slxc`, and `*.asv` autosave files.
- **EEG `.mat` datasets:** Place `EEG_data.mat` and `Normal.mat` (or `normal.mat`), `MCI.mat`, and `AD.mat` in `06-EEG-Signal-Processing-and-Classification/`.
- **Local audio/image test files & reports:** Large `.fig` files (`51.fig`), duplicate/generated `.mp3`/`.wav` clips, stock photos, repetitive piano-melody exercises, and the raw `.docx` reports (their diagrams and plots are saved in each folder's `figures/` directory). For scripts that read local `.wav` or `.jpg` test inputs (`homayoon.wav`, `my_voice.wav`, `echo.wav`, `DialedSequence_*.wav`, `5.jpg`, `6.jpg`), drop your own test files into that folder or change the filename at the top of the script (`brian_and_stef_2chan16K.wav` and `data/*.dat` are already included).

**MATLAB toolboxes used:** MATLAB & Simulink, Signal Processing Toolbox, DSP System Toolbox, Image Processing Toolbox (folder `04`), Symbolic Math Toolbox (folder `03`), and Wavelet / Statistics and Machine Learning / Deep Learning Toolboxes (folder `06`).

---

## Repository Structure

```text
DSP-Matlab-Simulink/
├── .gitignore
├── README.md
├── 01-Sampling-Quantization-and-Reconstruction/
│   ├── anti_aliasing_sampling_simulink.slx
│   ├── audio_fft_filterbank_stereo.m
│   ├── audio_time_domain_watermarking.m
│   ├── sim_parameters.m
│   ├── uniform_pcm_quantization_snr.m
│   ├── zoh_reconstruction_simulink.slx
│   ├── zoh_reconstruction_spectrum.m
│   └── figures/
├── 02-Multirate-Processing-and-Aliasing/
│   ├── downsampling_anti_aliasing_filter.m
│   ├── nyquist_sampling_aliasing_demo.m
│   ├── upsampling_interpolation_comparison.m
│   └── figures/
├── 03-Correlation-TDOA-DTMF-and-Z-Transform/
│   ├── acoustic_echo_xcorr_estimation.m
│   ├── chirp_fm_spectrogram_synthesis.m
│   ├── convolution_and_deconvolution.m
│   ├── discrete_elementary_signals.m
│   ├── dtmf_decoder_xcorr_and_filterbank.m
│   ├── multi_echo_fir_audio_generator.m
│   ├── radar_tdoa_angle_estimation.m
│   ├── symbolic_forward_z_transform.m
│   ├── symbolic_inverse_z_transform.m
│   ├── z_transform_partial_fractions.m
│   ├── data/
│   └── figures/
├── 04-Spectral-Analysis-STFT-and-Block-Convolution/
│   ├── STFT_DFT.m
│   ├── brian_and_stef_2chan16K.wav
│   ├── iSTFT_OLA.m
│   ├── image_2d_fft_magnitude_phase_swap.m
│   ├── multitone_fft_spectrum_analysis.m
│   ├── overlap_add_and_overlap_save_convolution.m
│   ├── stft_phase_mask_speech_separation.m
│   ├── windowing_spectral_leakage_comparison.m
│   └── figures/
├── 05-FIR-IIR-Filter-Design-Stability-and-Group-Delay/
│   ├── allpass_group_delay_ringing.m
│   ├── fir_direct_form_i_benchmark.slx
│   ├── fir_discrete_filter_block_benchmark.slx
│   ├── fir_equiripple_lowpass_modified.fda
│   ├── fir_equiripple_lowpass_order99.fda
│   ├── fir_structures_and_noise_suppression.slx
│   ├── fir_vs_iir_kaiser_butterworth_comparison.m
│   ├── iir_butterworth_lowpass_order2.fda
│   ├── iir_realization_comparison_and_stability.slx
│   └── figures/
└── 06-EEG-Signal-Processing-and-Classification/
    ├── extract_eeg_features.m
    ├── four_channel_alzheimers_mci_eeg_classification.m
    ├── single_channel_epilepsy_eeg_analysis.m
    └── figures/
```

## Author

**Arghavan Memari**, Digital Signal Processing (DSP) course (Instructor: Dr. Javadian)
