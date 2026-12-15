%% الف
clc; clear; close all;
[y Fs]=audioread('homayoon.wav');
%% ب
Xf = fft(y);
%% ج
XfS= fftshift(Xf);
%% د
N=length(y);
f0=Fs/N;
figure (1)
f=0:f0:(N-1)*f0;
plot(f,abs(Xf));
title("fft شیفت نیافته ی سیگنال");
xlabel('f');
ylabel('|Xf|')
figure (2)
f=-(N/2)*f0:f0:(N-1)/2*f0;
plot(f,abs(XfS));
title("fft شیفت یافته ی سیگنال");
xlabel('f(Hz)');
ylabel('|XfS|')
%% ه
fc = 3000;
LPFilt = trapmf(f, [-fc, -fc, fc, fc])';
figure(3)
plot(f, LPFilt,'r');
title('Low-pass filter (trapmf)');
xlabel('f (Hz)');
grid on;
XfSFiltered = XfS .* LPFilt;
%% و
LPFilterdSignal = ifft(fftshift(XfSFiltered));
p = audioplayer(real(LPFilterdSignal),Fs); 
play(p); 
pause(10);
%% ز
HPFilt = 1-LPFilt;
figure(4)
plot(f, HPFilt,'r');
title('High-pass filter');
xlabel('f (Hz)');
grid on;
XfSFiltered1 = XfS .* HPFilt;
HPFilterdSignal = ifft(fftshift(XfSFiltered1));
p = audioplayer(real(HPFilterdSignal),Fs); 
play(p); 
pause(10);
%% ح
Signalsterio = [HPFilterdSignal, LPFilterdSignal]; 
p = audioplayer(real(Signalsterio),Fs) ; 
play(p) ; 


