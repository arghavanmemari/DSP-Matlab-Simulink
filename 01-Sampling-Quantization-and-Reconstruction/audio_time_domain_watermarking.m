%% Part 1: Record 5-Second Voice Clip at Fs = 8000 Hz
clear; clc; close all;
Fs = 8000;
recObj = audiorecorder(Fs, 16, 1);
recDuration = 5;
disp('Start speaking...');
recordblocking(recObj, recDuration);
disp('End of recording. Playing back...');
my_voice = getaudiodata(recObj);
play(audioplayer(my_voice, Fs));
audiowrite('My_DSP_voice.wav', my_voice, Fs);

%% Part 2: Additive Time-Domain Audio Watermarking
[y1, Fs1] = audioread('homayoon.wav');
[y2, Fs2] = audioread('My_DSP_voice.wav');
N2 = min(numel(y1), length(y2));
y_watermarked = y1;
y_watermarked(1:N2) = y1(1:N2) + y2(1:N2);
audiowrite('watermarked_voice.wav', y_watermarked, Fs1);

%% Part 3: Informed Watermark Extraction Using Host Key
[y_key, ~] = audioread('homayoon.wav');
[y_wm, ~] = audioread('watermarked_voice.wav');
y_extracted = y_wm - y_key;
p = audioplayer(y_extracted, Fs);
play(p);
