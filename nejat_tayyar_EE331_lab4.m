fs=210;
t = 0:1/fs:0.5;
f = 5;
y = square(2 * pi * f * t);
figure;
subplot(2,3,1)
plot(t, y,'r');
xlabel('Time (s)');
ylabel('Amplitude');
title('Square Wave');
N = 1;
y_fourier1 = zeros(size(t));
for n = 1:2:(2 * N - 1)
    y_fourier1 = y_fourier1 + (4 / (pi * n)) * sin(2 * pi * n * f*t);
end
subplot(2,3,2)
plot(t, y_fourier1, 'r');
xlabel('Time (s)');
ylabel('Amplitude');
title('Truncated Square Wave Signal(N=1)');
N = 2;
y_fourier2 = zeros(size(t));
for n = 1:2:(2 * N - 1)
    y_fourier2 = y_fourier2 + (4 / (pi * n)) * sin(2 * pi * n * f*t);
end
subplot(2,3,3)
plot(t, y_fourier2, 'r');
xlabel('Time (s)');
ylabel('Amplitude');
title('Truncated Square Wave Signal(N=2)');
N = 4;
y_fourier3 = zeros(size(t));
for n = 1:2:(2 * N - 1)
    y_fourier3 = y_fourier3 + (4 / (pi * n)) * sin(2 * pi * n * f*t);
end
subplot(2,3,4)
plot(t, y_fourier3, 'r');
xlabel('Time (s)');
ylabel('Amplitude');
title('Truncated Square Wave Signal(N=4)');
N = 8;
y_fourier4 = zeros(size(t));
for n = 1:2:(2 * N - 1)
    y_fourier4 = y_fourier4 + (4 / (pi * n)) * sin(2 * pi * n * f*t);
end
subplot(2,3,5)
plot(t, y_fourier4, 'r');
xlabel('Time (s)');
ylabel('Amplitude');
title('Truncated Square Wave Signal(N=8)');
N = 21;
y_fourier5 = zeros(size(t));
for n = 1:2:(2 * N - 1)
    y_fourier5 = y_fourier5 + (4 / (pi * n)) * sin(2 * pi * n * f*t);
end
subplot(2,3,6)
plot(t, y_fourier5, 'r');
xlabel('Time (s)');
ylabel('Amplitude');
title('Truncated Square Wave Signal(N=21)');