clc
clear all
close all

spec_x=[0 100000 200000 250000 400000 600000];%spectral mask x values
spec_y=[0 0 -30 -32.5 -60 -60]; %spectral mask y values


fs = 5*10e6; %sampling Frequency, currently set to fpga clock speed
t = -(0.01):1/fs:(0.01); %range of pulse
w = (1/24000); %pulse width (1/pulse frequency)
x = tripuls(t,w); %plots triangle



N=length(x);
X_mags = abs(fft(x));
bin_vals = [0 : N-1];
fax_Hz = bin_vals*fs/N;
N_2 = ceil(N/2);

subplot(2,1,1);
plot(t,x)
xlabel('Time (S)')
ylabel('Amplitude');
title('Triangle Pulse');
xlim([-0.00005 0.00005])

subplot(2,1,2);
plot(fax_Hz(1:N_2), 20*log10(X_mags(1:N_2)/X_mags(1)))
xlabel('Frequency (Hz)')
ylabel('Power Spectral Density(dB)');
title('Triangle pulse @ 24k pulses/sec');
xlim([0 600000])
ylim([-60 10])
hold on;
plot(spec_x,spec_y);
hold off;
 



