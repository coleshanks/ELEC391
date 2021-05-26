tc = gauspuls('cutoff',298e3,0.6,[],-50); 
t = (-tc: (12/50000000) : tc); 
[yi,yq,ye] = gauspuls(t,298e3,0.6); 
t2= linspace(0,(1.41999810298*10^-5),711);
t3=[zeros(1,711)];
gg.signals.values=[transpose(ye)]
gg.time=[];

plot(t2,ye)
legend('Inphase','Quadrature','Envelope')