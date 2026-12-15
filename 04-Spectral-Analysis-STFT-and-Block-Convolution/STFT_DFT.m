function [X] = STFT_DFT(sig, fs, win_len, hop_size)
    % sig: سیگنال ورودی تک کاناله
    % fs: نرخ نمونه برداری (16000)
    % win_len: طول پنجره (320)
    % hop_size: گام حرکت (مثلا 160 برای 50% اورلپ)
    
    win = hamming(win_len, 'periodic');
    num_frames = floor((length(sig) - win_len) / hop_size) + 1;
    X = zeros(win_len, num_frames);
    
    for n = 1:num_frames
        start_idx = (n-1)*hop_size + 1;
        frame = sig(start_idx : start_idx + win_len - 1) .* win;
        X(:, n) = fft(frame, win_len);
    end
end
