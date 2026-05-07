x_spec_half = [8:-1:0, 0.2*randn(1,33-9)];
x_spec = [x_spec_half, x_spec_half(32:-1:2)];
x = real(ifft(x_spec));
x = x(:);

x_dec2 = decimate(x, 2);
x_dec4 = decimate(x, 4);

figure('Name', 'Q1: Time Domain');
subplot(3,1,1); stem(x, 'k', 'filled'); title('Original Signal'); grid on;
subplot(3,1,2); stem(x_dec2, 'r', 'filled'); title('Decimated M=2'); grid on;
subplot(3,1,3); stem(x_dec4, 'b', 'filled'); title('Decimated M=4'); grid on;

X_orig = abs(fftshift(fft(x)));
X_dec2 = abs(fftshift(fft(x_dec2)));
X_dec4 = abs(fftshift(fft(x_dec4)));
f_orig = linspace(-1, 1, length(X_orig));
f_dec2 = linspace(-1, 1, length(X_dec2));
f_dec4 = linspace(-1, 1, length(X_dec4));

figure('Name', 'Q1: Frequency Domain');
hold on;
plot(f_orig, X_orig/max(X_orig), 'k', 'LineWidth', 1.5);
plot(f_dec2, X_dec2/max(X_dec2), 'r--', 'LineWidth', 1.5);
plot(f_dec4, X_dec4/max(X_dec4), 'b:', 'LineWidth', 1.5);
title('Q1: Spectrum (with Anti-Aliasing)');
legend('Original', 'M=2', 'M=4'); grid on;

x_down2 = x(1:2:end);
x_down4 = x(1:4:end);

figure('Name', 'Q2: Time Domain');
subplot(3,1,1); stem(x, 'k', 'filled'); title('Original'); grid on;
subplot(3,1,2); stem(x_down2, 'm', 'filled'); title('Downsampled M=2'); grid on;
subplot(3,1,3); stem(x_down4, 'c', 'filled'); title('Downsampled M=4'); grid on;

X_down2 = abs(fftshift(fft(x_down2)));
X_down4 = abs(fftshift(fft(x_down4)));
f_down2 = linspace(-1, 1, length(X_down2));
f_down4 = linspace(-1, 1, length(X_down4));

figure('Name', 'Q2: Frequency Domain');
hold on;
plot(f_orig, X_orig/max(X_orig), 'k', 'LineWidth', 1.5);
plot(f_down2, X_down2/max(X_down2), 'm--', 'LineWidth', 1.5);
plot(f_down4, X_down4/max(X_down4), 'c:', 'LineWidth', 1.5);
title('Q2: Spectrum (WITHOUT Anti-Aliasing)');
legend('Original', 'M=2', 'M=4'); grid on;

x_down8 = x(1:8:end);
x_dec8 = decimate(x, 8);

figure('Name', 'Q3: Time Domain');
subplot(3,1,1); stem(x, 'k', 'filled'); title('Original'); grid on;
subplot(3,1,2); stem(x_down8, 'r', 'filled'); title('Downsampled M=8 (No Filter)'); grid on;
subplot(3,1,3); stem(x_dec8, 'g', 'filled'); title('Decimated M=8 (With Filter)'); grid on;

X_down8 = abs(fftshift(fft(x_down8)));
X_dec8 = abs(fftshift(fft(x_dec8)));
f_down8 = linspace(-1, 1, length(X_down8));
f_dec8 = linspace(-1, 1, length(X_dec8));

figure('Name', 'Q3: Frequency Domain');
hold on;
plot(f_orig, X_orig/max(X_orig), 'k', 'LineWidth', 1.5);
plot(f_down8, X_down8/max(X_down8), 'r--', 'LineWidth', 1.5);
plot(f_dec8, X_dec8/max(X_dec8), 'g:', 'LineWidth', 1.5);
title('Q3: Spectrum M=8');
legend('Original', 'No Filter', 'With Filter'); grid on;

x_up4 = upsample(x, 4);
x_int4 = interp(x, 4);
x_up8 = upsample(x, 8);
x_int8 = interp(x, 8);

figure('Name', 'Q4: Time Domain');
subplot(3,1,1); stem(x, 'k', 'filled'); title('Original'); grid on;
subplot(3,1,2); stem(x_int4, 'm', 'filled'); title('Interpolated M=4'); grid on;
subplot(3,1,3); stem(x_int8, 'b', 'filled'); title('Interpolated M=8'); grid on;

X_up4 = abs(fftshift(fft(x_up4)));
X_int4 = abs(fftshift(fft(x_int4)));
X_up8 = abs(fftshift(fft(x_up8)));
X_int8 = abs(fftshift(fft(x_int8)));
f_up4 = linspace(-1, 1, length(X_up4));
f_int4 = linspace(-1, 1, length(X_int4));
f_up8 = linspace(-1, 1, length(X_up8));
f_int8 = linspace(-1, 1, length(X_int8));

figure('Name', 'Q4: Frequency Domain');
hold on;
plot(f_orig, X_orig/max(X_orig), 'k', 'LineWidth', 1.5);
plot(f_int4, X_int4/max(X_int4), 'm--', 'LineWidth', 1.5);
plot(f_int8, X_int8/max(X_int8), 'b:', 'LineWidth', 1.5);
title('Q4: Spectrum Interpolation M=4, 8');
legend('Original', 'M=4', 'M=8'); grid on;

x_up2 = upsample(x, 2);
x_int2 = interp(x, 2);
x_up16 = upsample(x, 16);
x_int16 = interp(x, 16);

figure('Name', 'Q5: Time Domain (M=2, 16)');
subplot(5,1,1); stem(x, 'k', 'filled'); title('Original'); grid on;
subplot(5,1,2); stem(x_up2, 'r', 'filled'); title('Upsampled M=2 (No Filter)'); grid on;
subplot(5,1,3); stem(x_int2, 'g', 'filled'); title('Interpolated M=2 (With Filter)'); grid on;
subplot(5,1,4); stem(x_up16, 'm', 'filled'); title('Upsampled M=16 (No Filter)'); grid on;
subplot(5,1,5); stem(x_int16, 'b', 'filled'); title('Interpolated M=16 (With Filter)'); grid on;

X_up2 = abs(fftshift(fft(x_up2)));
X_int2 = abs(fftshift(fft(x_int2)));
X_up16 = abs(fftshift(fft(x_up16)));
X_int16 = abs(fftshift(fft(x_int16)));
f_up2 = linspace(-1, 1, length(X_up2));
f_int2 = linspace(-1, 1, length(X_int2));
f_up16 = linspace(-1, 1, length(X_up16));
f_int16 = linspace(-1, 1, length(X_int16));

figure('Name', 'Q5: Frequency Domain M=2, 16');
hold on;
plot(f_orig, X_orig/max(X_orig), 'k', 'LineWidth', 1.5);
plot(f_up16, X_up16/max(X_up16), 'm--', 'LineWidth', 1.2);
plot(f_int16, X_int16/max(X_int16), 'b:', 'LineWidth', 1.5);
title('Q5: Spectrum Interpolation M=16 (With/Without Filter)');
legend('Original', 'Upsampled M=16 (No filter)', 'Interpolated M=16 (Filter)'); grid on;
