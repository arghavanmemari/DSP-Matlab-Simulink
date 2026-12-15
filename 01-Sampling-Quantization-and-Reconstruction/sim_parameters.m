clear 
clc 
close all; 
Fs = 100; 
sample_time = 1/Fs; 
smooth_filt = [sample_time 1]; 
buff_len = 10/sample_time; 