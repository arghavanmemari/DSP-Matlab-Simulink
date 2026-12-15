%% a
I = imread('cameraman.tif'); % استفاده از تصویر پیش‌فرض متلب
if size(I, 3) == 3
    I = rgb2gray(I); % تبدیل به خاکستری در صورت رنگی بودن
end

% محاسبه تبدیل فوریه دوبعدی
F = fft2(I);
z = real(ifft2(abs(F).*exp(1i*angle(F)))); 

figure;
subplot(1,2,1);
imshow(I);
title('Original Image (تصویر اصلی)');
subplot(1,2,2);
imshow(z, []);
title('Reconstructed ');

%% b
clc
clear
close all

% خواندن تصاویر
im1 = imread("5.jpg"); 
im2 = imread("6.jpg"); 

% سایز
disp('Size of im1:'); disp(size(im1));
disp('Size of im2:'); disp(size(im2));

% یکسان سازی سایز
im1 = imresize(im1,[size(im2,1),size(im2,2)]); 

% نمایش تصاویر اصلی
figure; imshow(im1); title('Original Image 1');
figure; imshow(im2); title('Original Image 2');

% تبدیل به خاکستری
im1 = rgb2gray(im1); 
im2 = rgb2gray(im2); 

% نمایش تصاویر خاکستری
figure; imshow(im1); title('Grayscale Image 1');
figure; imshow(im2); title('Grayscale Image 2');

% محاسبه تبدیل فوریه دوبعدی
imf1 = fft2(im1); 
imf2 = fft2(im2);

% بازسازی تصاویر با فاز و دامنه خودشان
z1 = real(ifft2(abs(imf1).*exp(1i*angle(imf1)))); 
z2 = real(ifft2(abs(imf2).*exp(1i*angle(imf2)))); 

figure; imshow(z1,[0 255]); title('Reconstructed 1 (Self Phase)');
figure; imshow(z2,[0 255]); title('Reconstructed 2 (Self Phase)');

% دامنه تصویر ۱ + فاز تصویر ۲
swap1 = real(ifft2(abs(imf1) .* exp(1i * angle(imf2))));

% دامنه تصویر ۲ + فاز تصویر ۱
swap2 = real(ifft2(abs(imf2) .* exp(1i * angle(imf1))));

% نمایش نتایج جابه‌جایی فاز
figure; imshow(swap1, [0 255]); title('Magnitude 1 + Phase 2');
figure; imshow(swap2, [0 255]); title('Magnitude 2 + Phase 1');

% دامنه هر دو را برابر با 1 قرار می‌دهیم و فقط از فازها استفاده می‌کنیم
phase1 = real(ifft2(1 .* exp(1i * angle(imf1))));
phase2 = real(ifft2(1 .* exp(1i * angle(imf2))));

figure; imshow(phase1, []);title('img1 Phase Only, Mag=1');
figure; imshow(phase2, []);title('img2 Phase Only, Mag=1');

%%
clc
clear
close all
im1 = imread("5.jpg");
im2 = imread("6.jpg");
% یکسان‌سازی اندازه‌ها
im1 = imresize(im1,[size(im2,1) size(im2,2)]);

% جدا کردن کانال‌های رنگی 
r1 = im1(:,:,1);  g1 = im1(:,:,2);  b1 = im1(:,:,3);
r2 = im2(:,:,1);  g2 = im2(:,:,2);  b2 = im2(:,:,3);

figure(1)
subplot(4,2,1),imshow(im1),title('Original 1')
subplot(4,2,2),imshow(im2),title('Original 2')
subplot(4,2,3),imshow(r1),title('Red 1')
subplot(4,2,4),imshow(r2),title('Red 2')
subplot(4,2,5),imshow(g1),title('Green 1')
subplot(4,2,6),imshow(g2),title('Green 2')
subplot(4,2,7),imshow(b1),title('Blue 1')
subplot(4,2,8),imshow(b2),title('Blue 2')

Fr1 = fft2(r1); Fg1 = fft2(g1); Fb1 = fft2(b1);
Fr2 = fft2(r2); Fg2 = fft2(g2); Fb2 = fft2(b2);

zr1 = real(ifft2(abs(Fr1).*exp(1i*angle(Fr1))));
zg1 = real(ifft2(abs(Fg1).*exp(1i*angle(Fg1))));
zb1 = real(ifft2(abs(Fb1).*exp(1i*angle(Fb1))));

zr2 = real(ifft2(abs(Fr2).*exp(1i*angle(Fr2))));
zg2 = real(ifft2(abs(Fg2).*exp(1i*angle(Fg2))));
zb2 = real(ifft2(abs(Fb2).*exp(1i*angle(Fb2))));

% دامنه تصویر 1 + فاز تصویر 2
zr3 = real(ifft2(abs(Fr1).*exp(1i*angle(Fr2))));
zg3 = real(ifft2(abs(Fg1).*exp(1i*angle(Fg2))));
zb3 = real(ifft2(abs(Fb1).*exp(1i*angle(Fb2))));

% دامنه تصویر 2 + فاز تصویر 1
zr4 = real(ifft2(abs(Fr2).*exp(1i*angle(Fr1))));
zg4 = real(ifft2(abs(Fg2).*exp(1i*angle(Fg1))));
zb4 = real(ifft2(abs(Fb2).*exp(1i*angle(Fb1))));

z1 = cat(3,uint8(zr1),uint8(zg1),uint8(zb1));
z2 = cat(3,uint8(zr2),uint8(zg2),uint8(zb2));
z3 = cat(3,uint8(zr3),uint8(zg3),uint8(zb3));
z4 = cat(3,uint8(zr4),uint8(zg4),uint8(zb4));

figure(2)
subplot(3,2,1),imshow(im1),title('Original Image 1')
subplot(3,2,2),imshow(im2),title('Original Image 2')
subplot(3,2,3),imshow(z1),title('Reconstructed 1')
subplot(3,2,4),imshow(z2),title('Reconstructed 2')
subplot(3,2,5),imshow(z3),title('Mag1 + Phase2')
subplot(3,2,6),imshow(z4),title('Mag2 + Phase1')





