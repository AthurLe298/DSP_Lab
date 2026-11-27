mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);
exec("lab6/spectrum.sci", -1);

// triangular pulse, tau = 1; periodic extension with Tp = 4
tau = 1; Tp = 4;
F  = -4 : 0.005 : 4;
Xa = tau * (sinc(%pi*F*tau)).^2;

// Fourier coefficients of xp(t) by numerical integration
t  = -tau : tau/2000 : tau;
xt = 1 - abs(t)/tau;
k  = -12:12;
ck = zeros(k);
for i = 1:length(k)
    ck(i) = real(inttrap(t, xt .* exp(-%i*2*%pi*k(i)*t/Tp))) / Tp;
end
mprintf("  max |ck - Xa(k/Tp)/Tp| = %e\n", max(abs(ck - tau*(sinc(%pi*k*tau/Tp)).^2 / Tp)));

// plot
figure(1); clf();
subplot(3,1,1); plot(F, Xa);
title("(a) |Xa(F)| = tau [sin(pi F tau) / (pi F tau)]^2,  phase = 0");
xlabel("F (Hz)"); ylabel("Amplitude"); xgrid();
subplot(3,1,2);
tp = -6 : 0.01 : 6;
xp = max(1 - abs(pmodulo(tp + Tp/2, Tp) - Tp/2)/tau, 0);
plot(tp, xp);
title("(b) periodic extension xp(t), Tp = 4 tau"); xlabel("t (s)"); ylabel("Amplitude"); xgrid();
subplot(3,1,3);
stemfit(k/Tp, ck, "(c) ck (stems) and Xa(F)/Tp (curve)");
Fc = -3 : 0.005 : 3;
plot(Fc, tau * (sinc(%pi*Fc*tau)).^2 / Tp, "r");
xlabel("F = k / Tp (Hz)");
savefig("add_ex4_3");
