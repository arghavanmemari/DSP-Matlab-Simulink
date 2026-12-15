clc
clear
close all

Fs = 8000;
Fp = 1000;
Fst = 1500;
Rp = 1;
Rs = 40;
%% الف) فیلتر FIR
dp = (10^(Rp/20)-1)/(10^(Rp/20)+1);
ds = 10^(-Rs/20);
[nFIR,WnFIR,beta,type] = kaiserord([Fp Fst],[1 0],[dp ds],Fs);
bFIR = fir1(nFIR,WnFIR,type,kaiser(nFIR+1,beta));
aFIR = 1;
fprintf('FIR order = %d\n',nFIR);
%% ب) فیلتر IIR
Wp = Fp/(Fs/2);
Ws = Fst/(Fs/2);
[nIIR,WnIIR] = buttord(Wp,Ws,Rp,Rs);
[bIIR,aIIR] = butter(nIIR,WnIIR);
fprintf('IIR order = %d\n',nIIR);
%% ج) پاسخ دامنه و فاز
[HFIR,f] = freqz(bFIR,aFIR,2048,Fs);
[HIIR,~] = freqz(bIIR,aIIR,2048,Fs);
figure;
subplot(2,1,1);
plot(f,20*log10(abs(HFIR)),f,20*log10(abs(HIIR)));
grid on;
legend('FIR','IIR');
ylabel('Magnitude (dB)');
subplot(2,1,2);
plot(f,unwrap(angle(HFIR)),f,unwrap(angle(HIIR)));
grid on;
legend('FIR','IIR');
xlabel('Frequency (Hz)');
ylabel('Phase');
%% د) فیلترکردن سیگنال
t = 0:1/Fs:1-1/Fs;
x1 = sin(2*pi*200*t);
x = x1 + sin(2*pi*2500*t);
yFIR = filter(bFIR,aFIR,x);
yIIR = filter(bIIR,aIIR,x);
figure;
subplot(4,1,1); plot(t,x1);   title('Original');xlim([0 0.05]);
subplot(4,1,2); plot(t,x);    title('Noisy');xlim([0 0.05]);
subplot(4,1,3); plot(t,yFIR); title('FIR Output');xlim([0 0.05]);
subplot(4,1,4); plot(t,yIIR); title('IIR Output');xlim([0 0.05]);

