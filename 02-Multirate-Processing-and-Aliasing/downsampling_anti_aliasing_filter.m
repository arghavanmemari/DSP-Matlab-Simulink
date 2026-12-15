clc
clear
close all

fs=2000;
t=0:1/fs:1;
x=cos(2*pi*180*t)+cos(2*pi*380*t);

M=4;
fs_new = fs/M;

x_down_one = x(1:M:end);
fc = 250;
[b,a] = butter(6, fc/(fs/2),'low');
x_filtered = filter(b,a,x);
x_down_two = x_filtered(1:M:end);

N = length(x);
f = (-N/2:N/2-1)*(fs/N);
X = abs(fftshift(fft(x)));

N1 = length(x_down_one);
f1 = (-N1/2:N1/2-1)*(fs_new/N1);
X1 = abs(fftshift(fft(x_down_one)));

N2 = length(x_down_two);
f2 = (-N2/2:N2/2-1)*(fs_new/N2);
X2 = abs(fftshift(fft(x_down_two)));

figure

subplot(3,1,1)
plot(f,X)
title('FFT x')
xlabel('Frequency (Hz)')
ylabel('|X(f)|')

subplot(3,1,2)
plot(f1,X1)
title('FFT Downsampled without Filter')
xlabel('Frequency (Hz)')
ylabel('|X(f)|')

subplot(3,1,3)
plot(f2,X2)
title('FFT Downsampled with Lowpass Filter')
xlabel('Frequency (Hz)')
ylabel('|X(f)|')