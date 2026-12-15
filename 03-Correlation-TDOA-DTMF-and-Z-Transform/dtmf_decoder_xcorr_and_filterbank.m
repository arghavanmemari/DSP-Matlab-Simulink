%% correlation
clear; clc;

files = { ...
    'DialedSequence_NoNoise.wav', ...
    'DialedSequence_SNR00dB.wav', ...
    'DialedSequence_SNR10dB.wav', ...
    'DialedSequence_SNR20dB.wav', ...
    'DialedSequence_SNR30dB.wav'};

f1  = [697 770 852 941];
f2  = [1209 1336 1477 1633];

DTMF_table = [ ...
    697 1209 '1'; 697 1336 '2'; 697 1477 '3'; 697 1633 'A';
    770 1209 '4'; 770 1336 '5'; 770 1477 '6'; 770 1633 'B';
    852 1209 '7'; 852 1336 '8'; 852 1477 '9'; 852 1633 'C';
    941 1209 '*'; 941 1336 '0'; 941 1477 '#'; 941 1633 'D'];

for n = 1:length(files)

    [x, Fs] = audioread(files{n});
    x = x(:)';
    N = length(x);
    t = (0:N-1)/Fs;

    corr1 = zeros(1,4);
    corr2 = zeros(1,4);

    for k = 1:4
        f = f1(k);
        ref = sin(2*pi*f*t);
        a = xcorr(x, ref);
        corr1(k) = max(abs(a));
    end

    for k = 1:4
        f = f2(k);
        ref = sin(2*pi*f*t);
        a = xcorr(x, ref);
        corr2(k) = max(abs(a));
    end

    [~, idx1] = max(corr1);
    [~, idx2] = max(corr2);

    det1 = f1(idx1);
    det2 = f2(idx2);

    key = '';
    for i = 1:size(DTMF_table,1)
        if det1 == DTMF_table(i,1) && det2 == DTMF_table(i,2)
            key = DTMF_table(i,3);
            break;
        end
    end

    fprintf('File %d (%s): %.0f Hz & %.0f Hz  --> Key = %s\n', ...
        n, files{n}, det1, det2, key);

end
%% فیلتر میان‌گذر
clear; clc;

files = { ...
  'DialedSequence_NoNoise.wav', ...
    'DialedSequence_SNR00dB.wav', ...
    'DialedSequence_SNR10dB.wav', ...
    'DialedSequence_SNR20dB.wav', ...
    'DialedSequence_SNR30dB.wav'};

low_freqs  = [697 770 852 941];
high_freqs = [1209 1336 1477 1633];

DTMF = ['1','2','3','A';
        '4','5','6','B';
        '7','8','9','C';
        '*','0','#','D'];

for n = 1:length(files)

    [x, Fs] = audioread(files{n});

    e1 = zeros(1,4);
    for k = 1:4

        f = low_freqs(k);

        bp = designfilt('bandpassiir', ...
            'FilterOrder',4, ...
            'HalfPowerFrequency1',f-20, ...
            'HalfPowerFrequency2',f+20, ...
            'SampleRate',Fs);

        y = filter(bp, x);
        e1(k) = sum(y.^2);
    end

    e2 = zeros(1,4);
    for k = 1:4

        f = high_freqs(k);

        bp = designfilt('bandpassiir', ...
            'FilterOrder',4, ...
            'HalfPowerFrequency1',f-20, ...
            'HalfPowerFrequency2',f+20, ...
            'SampleRate',Fs);

        y = filter(bp, x);

        e2(k) = sum(y.^2);
    end

    [~, row] = max(e1);
    [~, col] = max(e2);

    detected_key = DTMF(row,col);

    fprintf('File %d (%s) Key = %s\n', ...
        n, files{n}, detected_key);

end
%% انلاین
clear; clc;

Fs = 8000;     
recObj = audiorecorder;

f1  = [697 770 852 941];
f2  = [1209 1336 1477 1633];

DTMF = ['1','2','3','A';
        '4','5','6','B';
        '7','8','9','C';
        '*','0','#','D'];

disp('Press ENTER to record DTMF...');
disp('Press CTRL+C to exit.');

while true
    pause;    

    disp('Recording...');
    recordblocking(recObj,0.5);
    x = getaudiodata(recObj);
    disp('Processing...');

    x = x(:)';
    N = length(x);
    t = (0:N-1)/Fs;

    corr1 = zeros(1,4);
    corr2 = zeros(1,4);
   
    for k = 1:4
        ref = sin(2*pi*f1(k)*t);
        c = xcorr(x,ref);
        corr1(k) = max(abs(c));
    end

    for k = 1:4
        ref = sin(2*pi*f2(k)*t);
        c = xcorr(x,ref);
        corr2(k) = max(abs(c));
    end

    [~, row] = max(corr1);
    [~, col] = max(corr2);

    key = DTMF(row,col);

    fprintf('Detected key: %s\n\n', key);
end

