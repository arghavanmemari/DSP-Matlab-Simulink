%% a
clc; clear; close all;
fs =8000; 
T =1/fs;
t =0:T:0.02;
x =4.5*sin(2*pi*100*t);
m=6;
l=2^m;
min=-5;
max=5;
delta=(max-min)/l;
i=round((x-min)/delta)
xq=i*delta+min;
%% b
plot(t, x, 'b','LineWidth',1);
hold on;
stairs(t, xq, 'r','LineWidth',0.7);
xlabel('t(s)');
ylabel('x(t)');
legend('Original Signal (x)', 'Quantized Signal (xq)'); 
grid on;
%% c
SNR=snr(x,xq)