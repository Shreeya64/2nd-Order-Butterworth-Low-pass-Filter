fs = 2000;  
fc = 500;  
N = 2;
Wn=fc/(fs/2);
[b, a] = butter(N, Wn)
bq=round(b*2^15)
aq=round(a*2^15)
rng(1);
L   = 1024;
x   = randn(1, L);
x16 = round(x / max(abs(x)) * 20000);
y = filter(b, a, x16);

yr=round(y);
finv=fopen("input_v.txt", "w");
fprintf(finv, '%d\n', x16);
fclose(finv);
[x16' y'];

fout=fopen("output.txt", "w");
fprintf(fout, '%d\n', y);
fclose(fout);

foutr=fopen("outputr.txt", "w");
fprintf(foutr, '%d\n', yr);
fclose(foutr);

nfft = 64;
[Pxx, f] = pwelch(x16, hann(nfft), nfft/2, nfft, fs);
[Pyy, ~] = pwelch(y,   hann(nfft), nfft/2, nfft, fs);

figure;
plot(f, 10*log10(Pxx), f, 10*log10(Pyy), 'LineWidth', 1.2);
xline(fc, '--k', 'fc = 500 Hz');
legend('input', 'output');
xlabel('Frequency (Hz)'); ylabel('Power (dB)');
title('Input vs output spectrum'); grid on;

%% Gain = output / input, compared with the theoretical response
[H, fh] = freqz(b, a, 1024, fs);
figure;
plot(f, 10*log10(Pyy ./ Pxx), fh, 20*log10(abs(H)), '--', 'LineWidth', 1.2);
xline(fc, '--k');
legend('measured from x16 and y', 'ideal Butterworth');
xlabel('Frequency (Hz)'); ylabel('Gain (dB)'); ylim([-60 5]); grid on;