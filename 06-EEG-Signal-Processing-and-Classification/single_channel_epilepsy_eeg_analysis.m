%% 1
clc
clear 
close all
load('EEG_data.mat');

sig1 = A(:, 1);  % فرد سالم
sig2 = D(:, 1);  % فرد بیمار
sig3 = E(:, 1);  % فرد در حال تشنج

figure;
subplot(3, 1, 1); plot(sig1,'b'); 
title('Healthy Person'); ylabel('Amplitude');

subplot(3, 1, 2); plot(sig2,'y'); 
title('Sick Person'); ylabel('Amplitude');

subplot(3, 1, 3); plot(sig3,'r'); 
title('Seizure Activity'); xlabel('Samples'); ylabel('Amplitude');

sgtitle('Time Domain Analysis of EEG Signals'); 

%% 2
fs = 173.61; 
N = length(sig1);

% محاسبه FFT برای هر سه سیگنال
fx1 = abs(fft(sig1)); 
fx1 = fx1(1:round(N/2)); 

fx2 = abs(fft(sig2)); 
fx2 = fx2(1:round(N/2)); 

fx3 = abs(fft(sig3)); 
fx3 = fx3(1:round(N/2)); 

figure; 
subplot(3, 1, 1); stem(fx1, 'b', 'marker', 'none'); 
title('Healthy Person'); ylabel('Magnitude');

subplot(3, 1, 2); stem(fx2, 'y', 'marker', 'none'); 
title('Sick Person'); ylabel('Magnitude');

subplot(3, 1, 3); stem(fx3, 'r', 'marker', 'none'); 
title('Seizure Activity'); xlabel('Sample Points'); ylabel('Magnitude');

sgtitle('Magnitude Spectrum'); 

%% 3
df = fs / N; 
fprintf('Frequency Resolution is: %.4f Hz\n', df);

rf = (0:round(N/2)-1) * df; 

figure;

subplot(3,1,1);stem(rf,fx1,'b','marker','none')
title('Healthy');
ylabel('Magnitude'); 

subplot(3,1,2);stem(rf,fx2,'y','marker','none')
title('Sick Person');
ylabel('Magnitude'); 

subplot(3,1,3);stem(rf,fx3,'r','marker','none')
title('Seizure Activity');
xlabel('Frequency (Hz)'); 
ylabel('Magnitude'); 

sgtitle('EEG Frequency Spectrum');

%% 4
order=3; 
fl= 49; 
fh= 51; 
wn=[fl fh] / (fs/2); 
type= 'stop'; 
[b,a]= butter(order,wn,type); 

sig1_dn= filtfilt(b,a,sig1); 
sig2_dn= filtfilt(b,a,sig2); 
sig3_dn= filtfilt(b,a,sig3); 

fx1_dn = abs(fft(sig1_dn)); fx1_dn = fx1_dn(1:round(N/2));
fx2_dn = abs(fft(sig2_dn)); fx2_dn = fx2_dn(1:round(N/2));
fx3_dn = abs(fft(sig3_dn)); fx3_dn = fx3_dn(1:round(N/2));

figure;

subplot(3,1,1);stem(rf,fx1_dn,'b','marker','none')
title('Healthy - Frequency Domain');
ylabel('Magnitude'); 

subplot(3,1,2);stem(rf,fx2_dn,'y','marker','none')
title('Sick Person - Frequency Domain');
ylabel('Magnitude'); 

subplot(3,1,3);stem(rf,fx3_dn,'r','marker','none')
title('Seizure Activity - Frequency Domain');
xlabel('Frequency (Hz)'); 
ylabel('Magnitude'); 

sgtitle('After Filtering'); 

%% 5
band = [0, 4, 8, 12, 30;  
        4, 8, 12, 30, 70];   

name = {'Delta', 'Theta', 'Alpha', 'Beta', 'Gamma'};
band_colors = {'b', 'g', 'm', 'c', 'r'};

signals_fx = {fx1_dn, fx2_dn, fx3_dn}; 
titles = {'Healthy Person', 'Sick Person', 'Seizure Activity'};

figure;

for s = 1:3 
    subplot(3,1,s);
    hold on;
    
    for j = 1:size(band,2) 
        fl = band(1,j);
        fh = band(2,j);
        
        indx = find(rf >= fl & rf <= fh);
        
        if ~isempty(indx)
            stem(rf(indx), signals_fx{s}(indx), ...
                'Color', band_colors{j},'Marker', 'none');
            
            xpos = rf(indx(round(length(indx)/2))); 
            ypos = max(signals_fx{s}(indx));       
            
            text(xpos, ypos, name{j}, ...
                'Color', band_colors{j}, ...
                'FontSize', 10, ...
                'FontWeight', 'bold', ...
                'HorizontalAlignment', 'center', ...
                'VerticalAlignment', 'bottom');
        end
    end
    
    title(titles{s});
    ylabel('Magnitude');
    grid on;
    
    if s == 3
        xlabel('Frequency (Hz)');
    end
end

sgtitle('EEG Multi-Color Rhythm Identification in Frequency Domain');

band = [0.1, 4, 8, 12, 30; 
        4,   8, 12, 30, 70];

name = {'Delta', 'Theta', 'Alpha', 'Beta', 'Gamma'};
colors = {'b', 'g', 'm', 'c', 'r'};

signals = {sig1_dn, sig2_dn, sig3_dn};
row_titles = {'Healthy Person', 'Sick Person', 'Seizure Activity'};

t = (0:N-1)/fs;

figure;

for s = 1:3
    for j = 1:5
        
        % design bandpass filter
        wn = band(:,j)/(fs/2);
        [b2,a2] = butter(3, wn, 'bandpass');
        
        % apply bandpass filter
        sig_band = filtfilt(b2, a2, signals{s});
        
        % plot each rhythm in time domain
        subplot(3,5,(s-1)*5 + j)
        plot(t, sig_band, 'Color', colors{j}, 'LineWidth', 1)
        grid on
        
        if s == 1
            title(name{j})
        end
        
        if j == 1
            ylabel(row_titles{s})
        end
        
        if s == 3
            xlabel('Time (s)')
        end
    end
end

sgtitle('EEG Rhythms in Time Domain');
%% 6
[features1] = extract_eeg_features(sig1_dn);
[features2] = extract_eeg_features(sig2_dn);
[features3] = extract_eeg_features(sig3_dn);
T = table({'Mean'; 'Variance'; 'Skewness'; 'Kurtosis'; 'Entropy'; 'Power'}, features1, features2, features3, ...
    'VariableNames', {'Feature', 'Healthy', 'Sick', 'Seizure'});
disp(T)

%% 7
band_limits = [0.1, 4, 8, 12, 30; 
               4,   8, 12, 30, 70];

%  بردار ویژگی برای فرد سالم 
features_healthy = [];
for j = 1:5
    wn = band_limits(:,j)/(fs/2);
    [b, a] = butter(3, wn, 'bandpass');
    sig_band = filtfilt(b, a, sig1_dn);
    
    % استخراج ۶ ویژگی از این باند
    feat_band = extract_eeg_features(sig_band);
    
    % چسباندن ویژگی‌ها به انتهای بردار
    features_healthy = [features_healthy; feat_band];
end

%  بردار ویژگی برای فرد بیمار 
features_sick = [];
for j = 1:5
    wn = band_limits(:,j)/(fs/2);
    [b, a] = butter(3, wn, 'bandpass');
    sig_band = filtfilt(b, a, sig2_dn);
    
    % استخراج ۶ ویژگی از این باند
    feat_band = extract_eeg_features(sig_band);
    
    % چسباندن ویژگی‌ها به انتهای بردار
    features_sick = [features_sick; feat_band];
end

%  بردار ویژگی برای فرد در حال تشنج 
features_seizure = [];
for j = 1:5
    wn = band_limits(:,j)/(fs/2);
    [b, a] = butter(3, wn, 'bandpass');
    sig_band = filtfilt(b, a, sig3_dn);
    
    % استخراج ۶ ویژگی از این باند
    feat_band = extract_eeg_features(sig_band);
    
    % چسباندن ویژگی‌ها به انتهای بردار
    features_seizure = [features_seizure; feat_band];
end

rowNames = {'Mean', 'Variance', 'Skewness', 'Kurtosis', 'Entropy', 'Power'};
colNames = {'Delta', 'Theta', 'Alpha', 'Beta', 'Gamma'};

%  جدول ویژگی‌های فرد سالم
% 5تبدیل بردار 30تایی به ماتریس 6
feat_mat_healthy = reshape(features_healthy, 6, 5);
T_healthy = array2table(feat_mat_healthy, 'RowNames', rowNames, 'VariableNames', colNames);

%  جدول ویژگی‌های فرد بیمار
feat_mat_sick = reshape(features_sick, 6, 5);
T_sick = array2table(feat_mat_sick, 'RowNames', rowNames, 'VariableNames', colNames);

%  جدول ویژگی‌های فرد در حال تشنج
feat_mat_seizure = reshape(features_seizure, 6, 5);
T_seizure = array2table(feat_mat_seizure, 'RowNames', rowNames, 'VariableNames', colNames);

fprintf('     HEALTHY PERSON     \n');
disp(T_healthy);

fprintf('     SICK PERSON       \n');
disp(T_sick);

fprintf('    SEIZURE ACTIVITY   \n');
disp(T_seizure);

%% 8

n = size(A,2);

F1 = zeros(6,n);
F2 = zeros(6,n);
F3 = zeros(6,n);

for i = 1:n
    F1(:,i) = extract_eeg_features(filtfilt(b,a,A(:,i)));
    F2(:,i) = extract_eeg_features(filtfilt(b,a,D(:,i)));
    F3(:,i) = extract_eeg_features(filtfilt(b,a,E(:,i)));
end
%% healthy / sick
X = [F1 F2]';
Y = [ones(n,1); 2*ones(n,1)];
c = cvpartition(Y,'HoldOut',0.3);

xtr = X(training(c),:);
ytr = Y(training(c));
xts = X(test(c),:);
yts = Y(test(c));

m = fitcknn(xtr,ytr,'NumNeighbors',3);
a1 = 100*sum(predict(m,xtr)==ytr)/length(ytr);
a2 = 100*sum(predict(m,xts)==yts)/length(yts);

net = patternnet(10);
net.trainParam.showWindow = false;
net = train(net,xtr',dummyvar(ytr)');
[~,p1] = max(net(xtr'));
[~,p2] = max(net(xts'));
a3 = 100*sum(p1'==ytr)/length(ytr);
a4 = 100*sum(p2'==yts)/length(yts);

fprintf('Healthy vs Sick\n');
fprintf('KNN Train = %.2f%% , Test = %.2f%%\n',a1,a2);
fprintf('MLP Train = %.2f%% , Test = %.2f%%\n',a3,a4);
%% healthy / seizure
X = [F1 F3]';
Y = [ones(n,1); 2*ones(n,1)];
c = cvpartition(Y,'HoldOut',0.3);

xtr = X(training(c),:);
ytr = Y(training(c));
xts = X(test(c),:);
yts = Y(test(c));

m = fitcknn(xtr,ytr,'NumNeighbors',5);
a1 = 100*sum(predict(m,xtr)==ytr)/length(ytr);
a2 = 100*sum(predict(m,xts)==yts)/length(yts);

net = patternnet([15 10]);
net.trainParam.showWindow = false;
net = train(net,xtr',dummyvar(ytr)');
[~,p1] = max(net(xtr'));
[~,p2] = max(net(xts'));
a3 = 100*sum(p1'==ytr)/length(ytr);
a4 = 100*sum(p2'==yts)/length(yts);

fprintf('Healthy vs Seizure\n');
fprintf('KNN Train = %.2f%% , Test = %.2f%%\n',a1,a2);
fprintf('MLP Train = %.2f%% , Test = %.2f%%\n',a3,a4);
