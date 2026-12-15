%% a
clc 
clear 
close all
Fs = 8000;        % Sampling frequency (Hz)
T = 0.1;          
N = Fs*T;         % number of samples
n = 0:N-1;        

% x[n] = x(n/Fs)
x1 = 5*cos(2*pi*500*n/Fs);
x2 = 5*cos(2*pi*1200*n/Fs + 0.25*pi);
x3 = 5*cos(2*pi*1800*n/Fs + 0.5*pi);

x = x1 + x2 + x3;

figure;
plot(n/Fs,x);
grid on;
xlabel('Time (s)');
ylabel('x(n)');
title('x(n) = x_1(n) + x_2(n) + x_3(n)');

%% b
X = fft(x);                  
f = (0:N-1)*(Fs/N);           

figure;
subplot(2,1,1);
plot(f,abs(X)/N,'LineWidth',1.2);
grid on;
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Magnitude Spectrum');

Xshift = fftshift(X);
fshift = (-N/2:N/2-1)*(Fs/N);

subplot(2,1,2);
plot(fshift,abs(Xshift)/N,'LineWidth',1.2);
grid on;
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('shift');
