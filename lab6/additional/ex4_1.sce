mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);
exec("lab6/spectrum.sci", -1);

// full-wave rectified sinusoid, A = 1, tau = 1
A = 1; tau = 1;
t  = -tau : tau/200 : 2*tau;
xa = A * abs(sin(%pi*t/tau));

// Fourier series coefficients
k  = -8:8;
ck = 2*A ./ (%pi * (1 - 4*k.^2));

// power: time domain vs Parseval
tt = 0 : tau/10000 : tau;
Pt = inttrap(tt, (A*sin(%pi*tt/tau)).^2) / tau;
kk = -5000:5000;
Pf = sum((2*A ./ (%pi*(1 - 4*kk.^2))).^2);
mprintf("  c0 = %.4f, c1 = %.4f, c2 = %.4f\n", ck(9), ck(10), ck(11));
mprintf("  P (time) = %.6f, sum |ck|^2 = %.6f, A^2/2 = %.6f\n", Pt, Pf, A^2/2);

// plot
figure(1); clf();
subplot(3,1,1);
plot(t, xa);
title("xa(t) = A|sin(pi t / tau)|,  A = 1, tau = 1");
xlabel("t (s)"); ylabel("Amplitude"); xgrid();
subplot(3,1,2); stemfit(k, abs(ck), "Magnitude spectrum |ck| at F = k / tau");
xlabel("F (Hz)");
subplot(3,1,3); stemfit(k, abs(ck).^2, "Power spectral density |ck|^2 at F = k / tau");
xlabel("F (Hz)");
savefig("add_ex4_1");
