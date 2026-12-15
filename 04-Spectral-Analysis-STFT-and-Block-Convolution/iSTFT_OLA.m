function [x_res] = iSTFT_OLA(X, win_len, hop_size)
    num_frames = size(X, 2);
    len_sig = (num_frames - 1) * hop_size + win_len;
    x_res = zeros(len_sig, 1);
    win = hamming(win_len, 'periodic');
    
    for n = 1:num_frames
        frame_time = real(ifft(X(:, n), win_len));
        start_idx = (n-1)*hop_size + 1;
        % بازسازی با روش OLA
        x_res(start_idx : start_idx + win_len - 1) = ...
            x_res(start_idx : start_idx + win_len - 1) + frame_time;
    end
end
