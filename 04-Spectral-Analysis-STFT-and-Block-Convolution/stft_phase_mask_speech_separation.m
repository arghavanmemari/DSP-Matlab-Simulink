% Load Audio
[y, fs] = audioread('brian_and_stef_2chan16K.wav');
win_len = 320; 
hop_size = 160; % 50% overlap

% STFT for both channels
X1 = STFT_DFT(y(:,1), fs, win_len, hop_size);
X2 = STFT_DFT(y(:,2), fs, win_len, hop_size);

% Calculate Phase Difference
phase_diff = angle(X1) - angle(X2);
% Unwrapping maybe needed, but simple sign often works for separation
maskA = phase_diff > 0;
maskB = phase_diff <= 0;

% Apply Masks
XA = X1 .* maskA; % Or X2 .* maskA
XB = X2 .* maskB;

% Reconstruction
speechA = iSTFT_OLA(XA, win_len, hop_size);
speechB = iSTFT_OLA(XB, win_len, hop_size);

% Plot Spectrograms
subplot(3,1,1); imagesc(log10(abs(X1))); title('Original Mixed');
subplot(3,1,2); imagesc(log10(abs(XA))); title('Separated Speaker A');
subplot(3,1,3); imagesc(log10(abs(XB))); title('Separated Speaker B');

% Save results
audiowrite('SpeakerA_recovered.wav', speechA, fs);
audiowrite('SpeakerB_recovered.wav', speechB, fs);
