clc
clear
close all

% Original Signal
fs = 500;
t = 0:1/fs:1;
x = cos(2*pi*100*t) - 2*sin(2*pi*20*t);

% Upsampling
L = 4;
fs_new = L*fs;

x_up = zeros(1, L*length(x));
x_up(1:L:end) = x;

% filter
fc = 60;
[b,a] = butter(6, fc/(fs_new/2),'low');
x_fil = filter(b,a,x_up);

% interp
t_new = (0:length(x_up)-1)/fs_new;
x_interp = interp1(t, x, t_new, 'linear', 'extrap');

% FFT Original
N = length(x);
f = (-N/2:N/2-1)*(fs/N);
X = abs(fftshift(fft(x)));

% FFT Upsampled
N_up = length(x_up);
f_up = (-N_up/2:N_up/2-1)*(fs_new/N_up);
X_up = abs(fftshift(fft(x_up)));

% FFT Filtered
N_fil = length(x_fil);
f_fil = (-N_fil/2:N_fil/2-1)*(fs_new/N_fil);
X_fil = abs(fftshift(fft(x_fil)));

% FFT of Interpolated signal
N_int = length(x_interp);
f_int = (-N_int/2:N_int/2-1)*(fs_new/N_int);
X_int = abs(fftshift(fft(x_interp)));        

figure(1)

subplot(3,1,1)
plot(f,X)
title('Original Signal Spectrum')
xlabel('Frequency (Hz)')
ylabel('|X(f)|')

subplot(3,1,2)
plot(f_up,X_up)
title('Spectrum after Upsampling')
xlabel('Frequency (Hz)')
ylabel('|X(f)|')

subplot(3,1,3)
plot(f_fil,X_fil)
title('Spectrum after Lowpass Filter')
xlabel('Frequency (Hz)')
ylabel('|X(f)|')

figure(2)

subplot(3,1,1)
plot(t,x)
title('Original Signal')
xlabel('Time (s)')
ylabel('x(t)')

subplot(3,1,2)
plot(t_new,x_up)
title('Upsampled Signal')
xlabel('Time (s)')
ylabel('x(t)')

subplot(3,1,3)
plot(t_new,x_fil)
title('Reconstructed Signal')
xlabel('Time (s)')
ylabel('x(t)')


figure(3)

subplot(2,1,1)
plot(f_int,X_int)
title('Spectrum (interp1)')
xlabel('Frequency (Hz)')
ylabel('|X(f)|')

subplot(2,1,2)
plot(t_new,x_interp)
title('(interp1)')
xlabel('Time (s)')
ylabel('x(t)')
