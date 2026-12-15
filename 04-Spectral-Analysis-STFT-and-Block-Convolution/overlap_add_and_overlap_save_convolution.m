clc; clear;
x = cos(pi*(0:3999)/500);
h = [1 -1 1 -1];

L = 20;
P = length(h);
N = 2^nextpow2(L+P-1);   % N >= L+P-1

H = fft(h,N);
y_ref = conv(x,h);

%% Overlap-Add
y_ola = zeros(1,length(x)+P-1);

for i = 1:L:length(x)
    
    x_block = x(i:min(i+L-1,end));
    Y_block = ifft( fft(x_block,N).*H );
    
    end_index = min(i+N-1, length(y_ola));
    
    y_ola(i:end_index) = y_ola(i:end_index) + Y_block(1:end_index-i+1);
                         
end

%% Overlap-Save
x_pad = [zeros(1,P-1) x];
y_ols = [];

for i = 1:L:length(x_pad)-N+1
    
    x_block = x_pad(i:i+N-1);
    
    Y_block = ifft( fft(x_block,N).*H );
    
    y_ols = [y_ols Y_block(P:N)];
end

y_ols = real(y_ols(1:length(y_ref)));


%% Plot 
subplot(3,1,1); plot(y_ref(1:200)); title('Original Conv');
subplot(3,1,2); plot(y_ola(1:200)); title('Overlap-Add');
subplot(3,1,3); plot(y_ols(1:200)); title('Overlap-Save');
