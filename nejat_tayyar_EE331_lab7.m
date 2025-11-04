syms t k n
% Original Signal
f0 = 10; 
original_signal = sin(2 * pi * f0 * t);

% Impulse Train for Sampling
Fs = 201; % Sampling frequency
k_values = linspace(0, 1, Fs);
n_values = linspace(0, 450, Fs);
% Initialize arrays for sampled signal and impulse train
sampled_signal = zeros(size(k_values));
impulse_train_plot = zeros(size(k_values));

% Sample the Original Signal using Impulse Train
for i = 1:length(k_values)
    % Create an impulse train using the heaviside function
    impulse_train = heaviside(t - k_values(i) / Fs);
    impulse_train_plot(i) = double(subs(impulse_train, t, k_values(i)));
    
    % Evaluate the product of original_signal and impulse_train
    expression_result = subs(original_signal * impulse_train, t, k_values(i));
    
    % Convert the symbolic expression to double
    sampled_signal(i) = double(expression_result);
end

% Compute DFT of Sampled Signal
DFT_sampled_signal = fft(sampled_signal);
frequencies = linspace(0, Fs-1, Fs);

% Plot the results
figure;

% Plot Original Signal
subplot(4, 1, 1);
fplot(original_signal, [0, 1]);
title('Original Signal');
xlabel('Time (s)');
ylabel('Amplitude');

% Plot Impulse Train
subplot(4, 1, 2);
stem(k_values, impulse_train_plot, '.');
title('Impulse Train');
xlabel('Time (s)');
ylabel('Amplitude');

% Plot Sampled Signal
subplot(4, 1, 3);
stem(k_values, sampled_signal, '.');
title('Sampled Signal with Impulse train');
xlabel('Time (s)');
ylabel('Amplitude');
Y0 = fftshift(DFT_sampled_signal);

% Plot Magnitude Spectrum of DFT
subplot(4, 1, 4);
plot(frequencies, abs(Y0));
title('DFT of Sampled Signal');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

figure;
subplot(2,2,1);
X_up_sampled = upsample(sampled_signal, 2);
x1 = linspace(0,450,Fs);
y1 = double(X_up_sampled);
stem(x1, y1, '.');
title('Up-Sampled Signal');
DFT_X_upsampled = fft(X_up_sampled);
xlim([0;450]);
ylim([-1;1]);
subplot(2,2,2);
plot(frequencies, abs(DFT_X_upsampled));
title('DFT of Up-Sampled Signal')

x_down_sampled = downsample(sampled_signal, 2);
subplot(2,2,3);
stem(n_values, x_down_sampled, '.');
title('down-sampled signal');
DFT_down_sampled = fft(x_down_sampled);

subplot(2,2,4);
plot(frequencies, abs(DFT_down_sampled));
title('DFT of Down-Sampled Signal');