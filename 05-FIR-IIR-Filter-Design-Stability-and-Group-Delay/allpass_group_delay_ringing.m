clear; close all; clc; 
fs = 16000;               %  برداری فرکانس نمونه (Hz) 
t_dur = 3;                % 3  ثانیه 
t = 0:1/fs:t_dur-1/fs; 
%  ثانیه میلی   ۵۰ ساخت پالس  

pulse_len = round(0.05 * fs);   % 50 ms 
x = zeros(size(t)); 
start_idx = round(0.2 * fs); 
x(start_idx : start_idx + pulse_len - 1) = 1; 
% گوش دادن به ورودی  

soundsc(x, fs); 
pause(1.5);

f_res = 600;              % )فرکانس تشدید (قابل شنیدن خوب 
theta = 2 * pi * f_res / fs; 
r = 0.9995;               %  ) 1 فاصله قطب از مبدأ (بسیار نزدیک به 
%  گذر ضرایب فیلتر تمام  

b = [r^2, -2*r*cos(theta), 1]; 
a = [1, -2*r*cos(theta), r^2]; 
%  بررسی پاسخ فرکانسی و تأخیر گروه  

figure; 
freqz(b, a, 1024, fs); 
title('پاسخ فرکانسی فیلتر تمام گذر (دامنه ثابت، فاز غیرخطی)')
 
figure; 
grpdelay(b, a, 1024, fs); 
title(' هرتز ۶۰۰ پیک در  - تأخیر گروه فیلتر '); 

num_stages = 12;% تعداد مراحل سری           
y = x;   %شروع با سیگنال ورودی  
                  
for k = 1:num_stages 
y = filter(b, a, y); 
end
% نرماالیز برای بلندی مناسب  
y = y / max(abs(y)) * 0.95;

figure; 
plot(t, x, 'b', 'LineWidth', 1.5); hold on; 
plot(t, y, 'r', 'LineWidth', 1); 
xlabel('Time (s)'); ylabel('Amplitude'); 
legend('ورودی (پالس)', 'خروجی (زنگ)');
title(sprintf('مقایسه ورودی و خروجی - %d  مرحله فیلتر، فرکانس %d Hz', num_stages, f_res)); 
xlim([0.15, 2.5]); grid on; 

figure; 
spectrogram(y, 512, 480, 1024, fs, 'yaxis'); 
title(sprintf(' انرژی متمرکز در  - اسپکتروگرام خروجی %d Hz با محو شدن تدریجی', f_res)); 
caxis([-80 0]); 
colorbar; 

disp('  ثانیه) میلی   ۵۰ پخش ورودی (پالس :'); 
soundsc(x, fs); 
pause(2); 
disp(' ثانیه) 2 پخش خروجی (زنگ بلند حدود :'); 
soundsc(y, fs); 

audiowrite('ringing_effect.wav', y, fs); 
