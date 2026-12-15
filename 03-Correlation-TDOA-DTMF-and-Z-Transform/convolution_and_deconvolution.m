%% الف
clc
clear
close all

x = [2 1 3 2 -1];
h = [4 3 2 1];
y = conv(x,h);
n = 0:length(y)-1;
stem(n,y,'filled')
title('Convolution of x and h')
xlabel('n'), ylabel('y[n]')
grid on
y
%% ب
clc
clear
close all

x0 = [1 2 1];              
y0 = [1 -2 -1 0 2 1];      

h = deconv(y0, x0);        
nh = -1 : (-1 + length(h) - 1);
h
figure(1)
stem(nh, h , 'filled')
xlabel('n')
ylabel('h[n]')
title('h[n]')
grid on

x1  = [1 2 3 4 3 2 1];
nx1 = 1:7;

y1 = conv(x1, h);
y1
ny1_begin = nx1(1) + nh(1);  
ny1_end   = nx1(end) + nh(end); 
ny1 = ny1_begin : ny1_end;

figure(2)
stem(ny1, y1, 'filled')
grid on
xlabel('n')
ylabel('y_1[n]')
title('y1[n]')
