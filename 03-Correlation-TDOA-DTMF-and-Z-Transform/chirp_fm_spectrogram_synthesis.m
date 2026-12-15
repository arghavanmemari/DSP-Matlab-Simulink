%% Part A: Quadratic-Phase FM Chirp
fs = 8000;
dt = 1/fs;
dur = 1.8;
tt = 0:dt:dur;
psi = 2*pi*(100 + 200*tt + 500*tt.*tt);
xx = real(7.7*exp(1j*psi));
sound(xx, fs);
figure; spectrogram(xx, 256, 128, 256, fs, 'yaxis');
title('Quadratic-Phase Chirp Spectrogram');

%% Part B: Linear Chirp with Nyquist Folding (500 Hz -> 5000 Hz at Fs = 8000 Hz)
fs = 8000;
dt = 1/fs;
dur = 5;
tt = 0:dt:dur;
xx = chirp(tt, 500, dur, 5000);
sound(xx, fs);
figure; spectrogram(xx, 256, 128, 256, fs, 'yaxis');
title('Aliased Linear Chirp Spectrogram');

%% Part C: Dual-Tone Amplitude Beating
fs = 8000;
dur = 1;
xx = beat(10, 10, 1000, 100, fs, dur);
sound(xx, fs);
figure; spectrogram(xx, 256, 128, 256, fs, 'yaxis');
title('Amplitude-Beating Tones Spectrogram');

%% Part D: Exponentially Decaying FM Bell Synthesis
fs = 11025;
xx = bell(110, 220, 10, 10, 2, 6, fs);
sound(xx, fs);
figure; spectrogram(xx, 256, 128, 256, fs, 'yaxis');
title('FM Bell Synthesis Spectrogram');

%% Local Helper Functions
function xx = beat(A, B, fc, delf, fs, dur)
    tt = 0 : (1/fs) : (dur - 1/fs);
    xx = A * cos(2*pi*(fc - delf)*tt) + B * cos(2*pi*(fc + delf)*tt);
end

function xx = bell(fc, fm, A0, I0, tau, dur, fs)
    tt = 0 : (1/fs) : (dur - 1/fs);
    xx = A0 .* exp(-tt/tau) .* cos(2*pi*fc*tt + I0 .* exp(-tt/tau) .* cos(2*pi*fm*tt));
end
