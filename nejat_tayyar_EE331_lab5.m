t = -3:1/250:3;
Fs=250;
figure;
u_t_plus_3 = ones(size(t))/2;
u_t_plus_3(t< -1)=0;
u_t_minus_3 = ones(size(t))/2;
u_t_minus_3(t<1)=0;
x_t=u_t_plus_3 - u_t_minus_3;
plot(t,x_t,'r');
title('original signal x(t)');
xlabel('Time (seconds)')
ylabel('amplitude');
ylim([0,0.7]);
figure;
N = linspace(-Fs/2,Fs/2,3001);
X_f=fft(x_t,3001);
Y = fftshift(X_f,3001);
M = abs(Y);
plot(N,abs(Y));
title('Frequency spectrum X(f)');
xlabel('Frequency (Hz)');
ylabel('magnitude');

