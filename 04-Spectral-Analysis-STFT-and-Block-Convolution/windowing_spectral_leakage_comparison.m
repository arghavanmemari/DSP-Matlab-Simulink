%% a
clc 
clear 
close all
Fs = 8000;              
N = 240;                
n = 0:N-1;             

x1 = 5 * cos(2*pi * 500 * (n/Fs));
x2 = 5 * cos(2*pi * 1200 * (n/Fs) + 0.25*pi);
x3 = 5 * cos(2*pi * 1800 * (n/Fs) + 0.5*pi);
xn = x1 + x2 + x3;

%% b
Nfft = 1024;            
f = (0:Nfft/2) * Fs/Nfft;

x_rect = xn .* rectwin(N)';
x_tri  = xn .* triang(N)';
x_hamm = xn .* hamming(N)';

X_rect = abs(fft(x_rect, Nfft))/N;
X_tri  = abs(fft(x_tri, Nfft))/N;
X_hamm = abs(fft(x_hamm, Nfft))/N;

figure;

subplot(3,2,1);
plot(n,x_rect);
grid on;
title('Rectangular Windowed Signal');
ylabel('Amplitude');

subplot(3,2,3);
plot(n,x_tri);
grid on;
title('Triangular Windowed Signal');
ylabel('Amplitude');

subplot(3,2,5);
plot(n,x_hamm);
grid on;
title('Hamming Windowed Signal');
ylabel('Amplitude');
xlabel('Sample Number');

subplot(3,2,2);
plot(f,X_rect(1:Nfft/2+1));
grid on;
title('Rectangular Spectrum');
ylabel('Magnitude');

subplot(3,2,4);
plot(f,X_tri(1:Nfft/2+1));
grid on;
title('Triangular Spectrum');
ylabel('Magnitude');

subplot(3,2,6);
plot(f,X_hamm(1:Nfft/2+1));
grid on;
title('Hamming Spectrum');
ylabel('Magnitude');
xlabel('Frequency (Hz)');

