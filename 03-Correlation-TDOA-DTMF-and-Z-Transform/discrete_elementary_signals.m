clc
clear
close all

n = -10:10;

%% الف
x1 = (n==0);
stem(n,x1,'filled')
title('\delta[n]')
xlabel('n')
ylabel('x[n]')
grid on
%% ب
x2 = (n >= 0);
stem(n,x2,'filled')
title('u[n]')
xlabel('n')
ylabel('x[n]')
grid on
%% ج
x3= 0.5*(n==-1) + (n==2) - 0.5*(n==3) + (n >= 1);
stem(n,x3,'filled')
title('x[n] = 0.5\delta[n+1] + \delta[n-2] -0.5\delta[n-3] + u[n-1]')
xlabel('n')
ylabel('x[n]')
grid on
%% د
n = 0:1/2:40;
x4 = 1.1.^n .* sin(0.2*pi*n );
stem(n,x4,'filled')
title('Discrete Sinusoidal Signal')
xlabel('n')
ylabel('x[n]')
grid on
%% ه
n = 0:20;
x5 = (-0.8).^n;
stem(n,x5,'filled')
title('Exponential Signal with Negative Base')
xlabel('n')
ylabel('x[n]')
grid on
%% و
fs = 8e6;         
T = 1/fs;          
n = -10:10000;        
x = 10*sin(2000*pi*T*n).*(n >= n*T);

stem(n,x,'filled')
xlabel('n')
ylabel('x[n]')
grid on

