%% الف
clc
clear
close all

alpha = 0.7;    
N0 = [15,3,-1];   
n = -5:40; 

figure(1)
hold on
grid on

for i=1:1:length(N0)
h = (n == 0) + alpha * (n == N0(i));

subplot(length(N0),1,i);
stem(n, h, 'filled');
title(['h[n] = \delta[n] + \alpha\delta[n - ', num2str(N0(i)), ']']);
xlabel('n');
ylabel('h[n]');
grid on;

end

%% ب
clc;
clear;
close all;

[x, fs] = audioread('homayoon.wav'); 

alpha = 0.7;          
delay = 0.6;      
N0 = round(delay * fs);

x_shift = [zeros(N0,1); x];    
x_padded = [x; zeros(N0,1)];   

y = x_padded + alpha * x_shift;

sound(y, fs);
%% ج ضبط صدا
clc;
clear;
close all;

recObj = audiorecorder;
recDuration = 1.5; 
disp('Start speaking.'); 
recordblocking(recObj, recDuration); 
disp('End of recording.'); 
my_voice = getaudiodata(recObj); 
fs=8000;
audiowrite('my_voice.wav', my_voice, fs);

%% ج
clc;
clear;
close all;
[x, fs] = audioread('my_voice.wav');
alpha = 0.6;          
delay_sec = 0.4;      
N0 = round(delay_sec * fs); 
num_echoes = 10;        

y = [x; zeros(num_echoes*N0,1)];

for k = 1:num_echoes

    delayed = [zeros(k*N0,1); x];
    delayed = [delayed; zeros(num_echoes*N0 - k*N0,1)];  
    
    y = y + (alpha^k) * delayed;
end

disp('در حال پخش صدای با 10 اکو...');
p = audioplayer(y,fs); 
play(p); 

audiowrite('echo.wav', y, fs);
