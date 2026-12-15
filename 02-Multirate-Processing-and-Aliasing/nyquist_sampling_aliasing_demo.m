fs = 30; 
t = -0.1:1/fs:0.1; 
x = cos(2*pi*15*t); 
figure
subplot(1,2,1) 
stem(t, x); 
title('Signal in Time Domain Fs=30');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
L = length(x); 
f = (0:L-1)/L*fs; 
fft_x = abs(fft(x)); 
subplot(1,2,2) 
stem(f, fft_x);
title('Magnitude Spectrum Fs=30');
xlabel('Frequency (Hz)');
ylabel('Magnitude');