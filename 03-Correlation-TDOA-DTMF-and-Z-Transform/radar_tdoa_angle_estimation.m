%% الف
clc 
clear
close all
x1 = load(fullfile('data', 'x101.dat'));
x2 = load(fullfile('data', 'x102.dat'));
x3 = load(fullfile('data', 'x103.dat'));
y1 = load(fullfile('data', 'y101.dat'));
y2 = load(fullfile('data', 'y102.dat'));
y3 = load(fullfile('data', 'y103.dat'));  

subplot(3,2,1),plot(x1);title('x101');
subplot(3,2,3),plot(x2);title('x102');
subplot(3,2,5),plot(x3);title('x103');

subplot(3,2,2),plot(y1);title('y101');
subplot(3,2,4),plot(y2);title('y102');
subplot(3,2,6),plot(y3);title('y103');
%% ب
Fs = 20e6;   
c = 3e8;
d = 500;

[r1, lag1] = xcorr(y1, x1);
[r2, lag2] = xcorr(y2, x2);
[r3, lag3] = xcorr(y3, x3);

subplot(3,1,1);
plot(lag1, r1, 'LineWidth', 1.2);
title('Cross-correlation t = 10100 s');

subplot(3,1,2);
plot(lag2, r2, 'LineWidth', 1.2);
title('Cross-correlation t = 10200 s');

subplot(3,1,3);
plot(lag3, r3, 'LineWidth', 1.2);
title('Cross-correlation t = 10300 s');

[~, idx1] = max(abs(r1));
lag1 = lag1(idx1);
time1 = lag1 / Fs

[~, idx2] = max(abs(r2));
lag2 = lag2(idx2);
time2 = lag2 / Fs

[~, idx3] = max(abs(r3));
lag3 = lag3(idx3);
time3 = lag3 / Fs

theta1 = asind((c * time1) / d);
theta2 = asind((c * time2) / d);
theta3 = asind((c * time3) / d);

fprintf('t = 10100 s : %.3f degrees\n', theta1);
fprintf('t = 10200 s : %.3f degrees\n', theta2);
fprintf('t = 10300 s : %.3f degrees\n', theta3);
%% ج
t = [10100, 10200, 10300];

theta = [theta1, theta2, theta3];

p = polyfit(t, theta, 2);   

tnew = 10450;
thetanew = polyval(p, tnew);

fprintf('\nt = 10450 s : %.3f degrees\n', thetanew);
