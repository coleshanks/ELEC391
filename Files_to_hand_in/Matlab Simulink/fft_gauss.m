clc
clear all
close all

spec_x=[0 100000 200000 250000 400000 600000];%spectral mask x values
spec_y=[0 0 -30 -32.5 -60 -60]; %spectral mask y values

tc = gauspuls('cutoff',298e3,0.6,[],-35); 
t = -tc : (1/50000000) : tc; %range of pulse
[yi,yq,ye] = gauspuls(t,298e3,0.6); 

ts = [ye;t];

fs = 50000000; %sampling Frequency

x = ye; 



N=length(x);
X_mags = abs(fft(x));
bin_vals = [0 : N-1];
fax_Hz = bin_vals*fs/N;
N_2 = ceil(N/2);

subplot(2,1,1);
plot(t,x)
xlabel('Time (S)')
ylabel('Amplitude');
title('Gaussian Pulse');


subplot(2,1,2);
plot(fax_Hz(1:N_2), 20*log10(X_mags(1:N_2)/X_mags(1)))

xlabel('Frequency (Hz)')
ylabel('Power Spectral Density(dB)');
title('Gaussian Pulse @ 83.3k pulses/sec');
xlim([0 600000])
ylim([-60 10])
hold on;
plot(spec_x,spec_y);
hold off;
 



