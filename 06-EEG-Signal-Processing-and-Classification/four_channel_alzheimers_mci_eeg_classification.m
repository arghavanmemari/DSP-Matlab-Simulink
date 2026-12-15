%% 1
clc
clear
close all

if isfile('Normal.mat')
    load('Normal.mat')   % normal
else
    load('normal.mat')   % normal
end
load('MCI.mat')      % MCI
load('AD.mat')       % AD

fs = 128;

% انتخاب یک نفر از هر گروه
sigN = squeeze(normal(1).epoch(:,:,1))';   % 600 x 4
sigM = squeeze(MCI(1).epoch(:,:,1))';
sigA = squeeze(AD(1).epoch(:,:,1))';

[numSamples, numChannels] = size(sigN);
t = (0:numSamples-1)/fs;

figure('Name', 'Time Domain - Epoch 1')
for ch = 1:numChannels
    subplot(numChannels,3,(ch-1)*3+1)
    plot(t, sigN(:,ch),'b')
    title(['Normal Ch ' num2str(ch)])
    
    subplot(numChannels,3,(ch-1)*3+2)
    plot(t, sigM(:,ch),'g')
    title(['MCI Ch ' num2str(ch)])
    
    subplot(numChannels,3,(ch-1)*3+3)
    plot(t, sigA(:,ch),'r')
    title(['AD Ch ' num2str(ch)])
end
xlabel('Time (s)')
sgtitle('Time Domain - Epoch 1 - One Subject From Each Group')

%% 2
N = size(sigN,1);        % تعداد نمونه‌ها (600)

figure('Name', 'Magnitude Spectrum - Epoch 1 (Raw FFT)')
for ch = 1:size(sigN,2)
    % Normal
    fx1 = abs(fft(sigN(:,ch)));
    fx1 = fx1(1:round(N/2));

    % MCI
    fx2 = abs(fft(sigM(:,ch)));
    fx2 = fx2(1:round(N/2));

    % AD
    fx3 = abs(fft(sigA(:,ch)));
    fx3 = fx3(1:round(N/2));

    subplot(size(sigN,2),3,(ch-1)*3+1)
    stem(fx1, 'b', 'marker','none')
    title(['Normal - Ch ' num2str(ch)])
    ylabel('Magnitude')

    subplot(size(sigN,2),3,(ch-1)*3+2)
    stem(fx2, 'g', 'marker','none')
    title(['MCI - Ch ' num2str(ch)])

    subplot(size(sigN,2),3,(ch-1)*3+3)
    stem(fx3, 'r', 'marker','none')
    title(['AD - Ch ' num2str(ch)])
end
xlabel('Sample Points');
sgtitle('Magnitude Spectrum - All Channels - Epoch 1')

%% 3
df = fs / N;
fprintf('Frequency Resolution is: %.4f Hz\n', df);
rf = (0:round(N/2)-1) * df;   % Frequency axis

figure('Name', 'Frequency Spectrum - Epoch 1 (Corrected Frequency Axis)')
for ch = 1:size(sigN,2)
    % Normal
    fx1 = abs(fft(sigN(:, ch)));
    fx1 = fx1(1:round(N/2));

    % MCI
    fx2 = abs(fft(sigM(:, ch)));
    fx2 = fx2(1:round(N/2));

    % AD
    fx3 = abs(fft(sigA(:, ch)));
    fx3 = fx3(1:round(N/2));

    subplot(size(sigN,2), 3, (ch-1)*3 + 1)
    stem(rf, fx1, 'b', 'marker', 'none')
    title(['Normal - Ch ' num2str(ch)])
    ylabel('Magnitude')

    subplot(size(sigN,2), 3, (ch-1)*3 + 2)
    stem(rf, fx2, 'y', 'marker', 'none')
    title(['MCI - Ch ' num2str(ch)])
    ylabel('Magnitude')

    subplot(size(sigN,2), 3, (ch-1)*3 + 3)
    stem(rf, fx3, 'r', 'marker', 'none')
    title(['AD - Ch ' num2str(ch)])
    ylabel('Magnitude')
end
xlabel('Frequency (Hz)')
sgtitle('EEG Frequency Spectrum - All Channels - Epoch 1')

%% 4 

order_notch = 3;
fl_notch = 49;
fh_notch = 51;
wn_notch = [fl_notch fh_notch] / (fs/2);
[b_notch, a_notch] = butter(order_notch, wn_notch, 'stop');

sigN_dn = filtfilt(b_notch, a_notch, sigN);
sigM_dn = filtfilt(b_notch, a_notch, sigM);
sigA_dn = filtfilt(b_notch, a_notch, sigA);

% Frequency axis calculation (redundant but kept for clarity within section)
rf_notch = (0:round(N/2)-1) * (fs/N); 

fx1_dn = abs(fft(sigN_dn));
fx1_dn = fx1_dn(1:round(N/2), :); % Keep all channels

fx2_dn = abs(fft(sigM_dn));
fx2_dn = fx2_dn(1:round(N/2), :); % Keep all channels

fx3_dn = abs(fft(sigA_dn));
fx3_dn = fx3_dn(1:round(N/2), :); % Keep all channels

figure('Name', 'Frequency Spectrum After 50Hz Notch Filter');
num_channels = size(sigN, 2); 
for ch = 1:num_channels
    % Normal
    subplot(num_channels, 3, (ch-1)*3 + 1)
    stem(rf_notch, fx1_dn(:, ch), 'b', 'marker', 'none') 
    title(['Normal - Ch ' num2str(ch)])
    ylabel('Magnitude')

    % MCI
    subplot(num_channels, 3, (ch-1)*3 + 2)
    stem(rf_notch, fx2_dn(:, ch), 'y', 'marker', 'none') 
    title(['MCI - Ch ' num2str(ch)])
    ylabel('Magnitude')

    % AD
    subplot(num_channels, 3, (ch-1)*3 + 3)
    stem(rf_notch, fx3_dn(:, ch), 'r', 'marker', 'none')
    title(['AD - Ch ' num2str(ch)])
    xlabel('Frequency (Hz)')
    ylabel('Magnitude')
end
sgtitle('EEG Frequency Spectrum After 50Hz Notch Filtering - All Channels - Epoch 1')

%% 5
band_freq = [0.1, 4, 8, 12, 30;  
             4, 8, 12, 30, 50];   
band_names = {'Delta', 'Theta', 'Alpha', 'Beta', 'Gamma'};
band_colors = {'b', 'g', 'm', 'c', 'r'};

signals_filtered_notch = {sigN_dn, sigM_dn, sigA_dn}; 
titles_group = {'Normal', 'MCI', 'AD'};

% Number of Channels 
num_channels = size(sigN, 2); 

figure

for ch = 1:num_channels
    % Calculate FFT for the current channel (using notch-filtered data)
    fx_current_ch_N = abs(fft(sigN_dn(:, ch)));
    fx_current_ch_N = fx_current_ch_N(1:round(N/2));

    fx_current_ch_M = abs(fft(sigM_dn(:, ch)));
    fx_current_ch_M = fx_current_ch_M(1:round(N/2));

    fx_current_ch_A = abs(fft(sigA_dn(:, ch)));
    fx_current_ch_A = fx_current_ch_A(1:round(N/2));

    % Plot for normal Group
    subplot(num_channels, 3, (ch-1)*3 + 1);
    hold on;
    for j = 1:size(band_freq, 2)
        fl = band_freq(1,j);
        fh = band_freq(2,j);
        indx = find(rf >= fl & rf <= fh); 
        if ~isempty(indx)
            stem(rf(indx), fx_current_ch_N(indx), ...
                'Color', band_colors{j}, 'Marker', 'none');
           
            xpos = rf(indx(round(length(indx)/2)));
            ypos = max(fx_current_ch_N(indx));
            if ypos > 0 
                 text(xpos, ypos, band_names{j}, ...
                    'Color', band_colors{j}, ...
                    'FontSize', 8, ... 
                    'FontWeight', 'bold', ...
                    'HorizontalAlignment', 'center', ...
                    'VerticalAlignment', 'bottom');
            end
        end
    end
    title(['Healthy - Ch ' num2str(ch)])
    ylabel('Magnitude')
    hold off

    % Plot for MCI Group
    subplot(num_channels, 3, (ch-1)*3 + 2);
    hold on;
    for j = 1:size(band_freq, 2)
        fl = band_freq(1,j);
        fh = band_freq(2,j);
        indx = find(rf >= fl & rf <= fh);
        if ~isempty(indx)
            stem(rf(indx), fx_current_ch_M(indx), ...
                'Color', band_colors{j}, 'Marker', 'none');
                
            xpos = rf(indx(round(length(indx)/2)));
            ypos = max(fx_current_ch_M(indx));
            if ypos > 0
                 text(xpos, ypos, band_names{j}, ...
                    'Color', band_colors{j}, ...
                    'FontSize', 8, ...
                    'FontWeight', 'bold', ...
                    'HorizontalAlignment', 'center', ...
                    'VerticalAlignment', 'bottom');
            end
        end
    end
    title(['Sick Person (MCI) - Ch ' num2str(ch)])
    ylabel('Magnitude')
    hold off
    
    % Plot for AD Group
    subplot(num_channels, 3, (ch-1)*3 + 3);
    hold on;
    for j = 1:size(band_freq, 2)
        fl = band_freq(1,j);
        fh = band_freq(2,j);
        indx = find(rf >= fl & rf <= fh);
        if ~isempty(indx)
            stem(rf(indx), fx_current_ch_A(indx), ...
                'Color', band_colors{j}, 'Marker', 'none');
                
            xpos = rf(indx(round(length(indx)/2)));
            ypos = max(fx_current_ch_A(indx));
             if ypos > 0
                 text(xpos, ypos, band_names{j}, ...
                    'Color', band_colors{j}, ...
                    'FontSize', 8, ...
                    'FontWeight', 'bold', ...
                    'HorizontalAlignment', 'center', ...
                    'VerticalAlignment', 'bottom');
             end
        end
    end
    title(['Seizure Activity (AD) - Ch ' num2str(ch)])
    xlabel('Frequency (Hz)')
    ylabel('Magnitude')
    grid on
    hold off
end
sgtitle('EEG Multi-Band Rhythm Identification in Frequency Domain (Filtered)')


band_freq = [0.5, 4, 8, 12, 30;  
             4,   8, 12, 30, 45];
band_names = {'Delta', 'Theta', 'Alpha', 'Beta', 'Gamma'};
band_colors = {'b', 'g', 'm', 'c', 'r'};

signals_filtered_notch = {sigN_dn, sigM_dn, sigA_dn};
titles_group = {'Normal', 'MCI', 'AD'};

for s = 1:3
    current_signal_filtered_notch = signals_filtered_notch{s};

    figure

    for ch = 1:num_channels
        for j = 1:size(band_freq, 2)

            fl = band_freq(1,j);
            fh = band_freq(2,j);
            wn_bandpass = [fl fh] / (fs/2);

            if wn_bandpass(1) > 0 && wn_bandpass(2) < 1 && wn_bandpass(1) < wn_bandpass(2)

                [b_bandpass, a_bandpass] = butter(3, wn_bandpass, 'bandpass');
                sig_band_filtered = filtfilt(b_bandpass, a_bandpass, current_signal_filtered_notch(:, ch));

                subplot(num_channels, size(band_freq,2), (ch-1)*size(band_freq,2) + j);
                plot(t, sig_band_filtered, 'Color', band_colors{j}, 'LineWidth', 1);
                grid on

                if ch == 1
                    title(band_names{j});
                end
                if j == 1
                    ylabel(['Ch ' num2str(ch)]);
                end
                if ch == num_channels
                    xlabel('Time (s)');
                end

            else
                subplot(num_channels, size(band_freq,2), (ch-1)*size(band_freq,2) + j);
                text(0.5, 0.5, 'Invalid Band', ...
                    'HorizontalAlignment', 'center', ...
                    'VerticalAlignment', 'middle');
                grid on

                if ch == 1
                    title(band_names{j});
                end
                if j == 1
                    ylabel(['Ch ' num2str(ch)]);
                end
                if ch == num_channels
                    xlabel('Time (s)');
                end
            end
        end
    end

    sgtitle(['EEG Rhythms in Time Domain - ' titles_group{s}]);
end

%% 6
for ch = 1:size(sigN_dn,2)
    featuresN_all(:,ch) = extract_eeg_features(sigN_dn(:,ch));
    featuresM_all(:,ch) = extract_eeg_features(sigM_dn(:,ch));
    featuresA_all(:,ch) = extract_eeg_features(sigA_dn(:,ch));
end

featuresN = mean(featuresN_all, 2);
featuresM = mean(featuresM_all, 2);
featuresA = mean(featuresA_all, 2);

T = table({'Mean'; 'Variance'; 'Skewness'; 'Kurtosis'; 'Entropy'; 'Power'}, ...
          featuresN, featuresM, featuresA, ...
          'VariableNames', {'Feature', 'Normal', 'MCI', 'AD'});

disp(T)
%% 7
band_limits = [0.1, 4, 8, 12, 30; 
               4,   8, 12, 30, 50];

rowNames = {'Mean', 'Variance', 'Skewness', 'Kurtosis', 'Entropy', 'Power'};
colNames = {'Delta', 'Theta', 'Alpha', 'Beta', 'Gamma'};

features_normal = [];

for j = 1:5
    
    wn = band_limits(:,j)/(fs/2);
    [b, a] = butter(3, wn, 'bandpass');
    
    features_band_all = [];
    
    % حلقه روی 4 کانال
    for ch = 1:size(sigN_dn,2)
        sig_band = filtfilt(b, a, sigN_dn(:,ch));
        feat_band = extract_eeg_features(sig_band);
        features_band_all(:,ch) = feat_band;
    end
    
    % میانگین گرفتن از کانال‌ها
    feat_band_mean = mean(features_band_all, 2);
    
    features_normal = [features_normal, feat_band_mean];
end

T_normal = array2table(features_normal, ...
    'RowNames', rowNames, ...
    'VariableNames', colNames);

features_mci = [];

for j = 1:5
    
    wn = band_limits(:,j)/(fs/2);
    [b, a] = butter(3, wn, 'bandpass');
    
    features_band_all = [];
    
    for ch = 1:size(sigM_dn,2)
        sig_band = filtfilt(b, a, sigM_dn(:,ch));
        feat_band = extract_eeg_features(sig_band);
        features_band_all(:,ch) = feat_band;
    end
    
    feat_band_mean = mean(features_band_all, 2);
    features_mci = [features_mci, feat_band_mean];
end

T_mci = array2table(features_mci, ...
    'RowNames', rowNames, ...
    'VariableNames', colNames);

features_ad = [];

for j = 1:5
    
    wn = band_limits(:,j)/(fs/2);
    [b, a] = butter(3, wn, 'bandpass');
    
    features_band_all = [];
    
    for ch = 1:size(sigA_dn,2)
        sig_band = filtfilt(b, a, sigA_dn(:,ch));
        feat_band = extract_eeg_features(sig_band);
        features_band_all(:,ch) = feat_band;
    end
    
    feat_band_mean = mean(features_band_all, 2);
    features_ad = [features_ad, feat_band_mean];
end

T_ad = array2table(features_ad, ...
    'RowNames', rowNames, ...
    'VariableNames', colNames);

fprintf('NORMAL\n');
disp(T_normal);

fprintf('MCI\n');
disp(T_mci);

fprintf('AD\n');
disp(T_ad);

%% 8
% Classes:
% Normal = 1
% MCI    = 2
% AD     = 3

% Band-pass filter for feature extraction
[b_cls, a_cls] = butter(3, [0.5 45]/(fs/2), 'bandpass');

nN = length(normal);
nM = length(MCI);
nA = length(AD);

numChannels = 4;
numFeaturesPerChannel = 6;
totalFeatures = numChannels * numFeaturesPerChannel;

FN = zeros(totalFeatures, nN);
FM = zeros(totalFeatures, nM);
FA = zeros(totalFeatures, nA);

% -------- Normal --------
for i = 1:nN
    epochData = squeeze(normal(i).epoch(:,:,1))';   % 600 x 4
    featVec = [];
    
    for ch = 1:numChannels
        sig = filtfilt(b_cls, a_cls, epochData(:,ch));
        feat = extract_eeg_features(sig);   % 6x1
        featVec = [featVec; feat];
    end
    
    FN(:,i) = featVec;
end

% -------- MCI --------
for i = 1:nM
    epochData = squeeze(MCI(i).epoch(:,:,1))';   % 600 x 4
    featVec = [];
    
    for ch = 1:numChannels
        sig = filtfilt(b_cls, a_cls, epochData(:,ch));
        feat = extract_eeg_features(sig);   % 6x1
        featVec = [featVec; feat];
    end
    
    FM(:,i) = featVec;
end

% -------- AD --------
for i = 1:nA
    epochData = squeeze(AD(i).epoch(:,:,1))';   % 600 x 4
    featVec = [];
    
    for ch = 1:numChannels
        sig = filtfilt(b_cls, a_cls, epochData(:,ch));
        feat = extract_eeg_features(sig);   % 6x1
        featVec = [featVec; feat];
    end
    
    FA(:,i) = featVec;
end

%% Normal / MCI
n = min(size(FN,2), size(FM,2));

X = [FN(:,1:n) FM(:,1:n)]';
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

fprintf('Normal vs MCI\n');
fprintf('KNN Train = %.2f%% , Test = %.2f%%\n',a1,a2);
fprintf('MLP Train = %.2f%% , Test = %.2f%%\n',a3,a4);

%% Normal / AD
n = min(size(FN,2), size(FA,2));

X = [FN(:,1:n) FA(:,1:n)]';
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

fprintf('Normal vs AD\n');
fprintf('KNN Train = %.2f%% , Test = %.2f%%\n',a1,a2);
fprintf('MLP Train = %.2f%% , Test = %.2f%%\n',a3,a4);