close all   
clc      
x_before_filter = squeeze(out.x_before_filter.Data);
x_after_filter  = squeeze(out.x_after_filter.Data);
Fs = 1000;                 % فرکانس نمونه‌برداری
N  = length(x_before_filter);  % تعداد نمونه‌ها
X1 = fft(x_before_filter);
X2 = fft(x_after_filter);
Xs1 = fftshift(X1);
Xs2 = fftshift(X2);
f0 = Fs/N;
f = -Fs/2 : f0 : Fs/2 - f0;   % محور فرکانس از منفی تا مثبت
figure;
subplot(2,1,1)
stem(f, abs(Xs1))          % رسم دامنه طیف
xlim([0 20])
xlabel('Frequency (Hz)')
ylabel('Amplitude')
title('Before Filter (0–20 Hz)')
grid on
subplot(2,1,2)
stem(f, abs(Xs2))          % رسم دامنه طیف
% xlim([0 20])
xlabel('Frequency (Hz)')
ylabel('Amplitude')
title('After Filter (0–20 Hz)')
grid on
