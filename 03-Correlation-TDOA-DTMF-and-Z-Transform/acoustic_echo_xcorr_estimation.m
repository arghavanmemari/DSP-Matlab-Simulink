%% الف
clc
clear
close all

[x, fs] = audioread('my_voice.wav');
[y, fs] = audioread('echo.wav');

[a, lag] = xcorr(y, x);

a = a(lag > round(0.1*fs));
lag = lag(lag > round(0.1*fs));

[pks, locs] = findpeaks(a,'MinPeakDistance',round(0.35*fs), ...
                          'SortStr','descend');

delay_samples = sort(lag(locs(1:10)));
delay_time = delay_samples / fs;

fprintf('زمان تاخیر اکوها (ثانیه):\n');
disp(delay_time);

%% ب
% سرعت صوت (متر بر ثانیه)
v = 340;
% فاصله زمانی بین دو اکو
delta_t = delay_time(2) - delay_time(1);
% distance = v * t / 2
distance_between_mountains = (v * delta_t) / 2;
fprintf('فاصله زمانی بین دو اکو: %.4f ثانیه\n', delta_t);
fprintf('فاصله بین دو کوه: %.2f متر\n', distance_between_mountains);
%% ج
n = length(delay_samples);

% گرفتن مقدار پیک‌های متناظر با هر اکو
alpha = zeros(n,1);

for k = 1:n
    idx = find(lag == delay_samples(k));
    alpha(k) = a(idx);
end

% نرمال‌سازی نسبت به سیگنال اصلی
alpha = alpha ./ max(alpha);

% ساخت h[n]
h = zeros(max(delay_samples)+1 ,1);
h(1) = 1;

for k = 1:n
    h(delay_samples(k)+1) = alpha(k);
end

figure
stem(h,'filled')
title('h[n]')
xlabel('n')
ylabel('h[n]')
grid on

%% د
SNR = 10;  

y_noisy = awgn(y, SNR, 'measured');

[a_n, lag_n] = xcorr(y_noisy, x);

idx = lag_n >= 0;
a_n = a_n(idx);
lag_n = lag_n(idx);

[pks_n, locs_n] = findpeaks(a_n, ...
    'MinPeakDistance', round(0.35*fs), ...
    'SortStr','descend');

delay_samples_n = sort(lag_n(locs_n));

num_echo = length(delay_samples_n);
alpha_n = zeros(num_echo,1);

for k = 1:num_echo
    alpha_n(k) = a_n(lag_n == delay_samples_n(k));
end

alpha_n = alpha_n ./ max(alpha_n);  

% ساخت پاسخ ضربه جدید
h_n = zeros(max(delay_samples_n)+1 ,1);
h_n(1) = 1;

for k = 1:num_echo
    h_n(delay_samples_n(k)+1) = alpha_n(k);
end

figure
stem(h_n,'filled')
title(' h[n] with White Noise')
xlabel('n')
ylabel('h[n]')
grid on
