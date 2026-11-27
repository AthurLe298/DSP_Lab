mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);
exec("lab6/spectrum.sci", -1);

// x(n) = 2 + 2cos(pi n/4) + cos(pi n/2) + 0.5cos(3 pi n/4),  N = 8
N = 8;
n = 0:N-1;
xN = 2 + 2*cos(%pi*n/4) + cos(%pi*n/2) + 0.5*cos(3*%pi*n/4);

// Fourier series coefficients and power
c = fft(xN) / N;
disp("  ck, k = 0..7 ="); disp(clean(real(c)));
Pt = sum(xN.^2) / N;
Pf = sum(abs(c).^2);
mprintf("  P (time) = %.4f, P (frequency) = %.4f\n", Pt, Pf);

// plot
k  = -8:8;
Sk = abs(c(pmodulo(k, N) + 1)).^2;

figure(1); clf();
subplot(2,1,1); stemplot(-8:15, xN(pmodulo(-8:15, N) + 1), "x(n), period N = 8");
subplot(2,1,2); stemfit(k, Sk, "Power density spectrum |ck|^2");
xlabel("k  (frequency 2 pi k / 8)");
savefig("add_ex4_5");
