mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);
exec("lab6/spectrum.sci", -1);

// one period of x(n) = {..., 1, 0, 1, 2, 3^, 2, 1, 0, 1, ...},  N = 6
xN = [3 2 1 0 1 2];
N  = length(xN);

// Fourier series coefficients ck = (1/N) sum x(n) e^(-j 2 pi k n / N)
c = fft(xN) / N;
disp("  ck, k = 0..5 ="); disp(real(c));
mprintf("  max |imag(ck)| = %e\n", max(abs(imag(c))));

// Parseval
Pt = sum(xN.^2) / N;
Pf = sum(abs(c).^2);
mprintf("  P (time) = %.4f, P (frequency) = %.4f\n", Pt, Pf);

// plot
n  = -8:9;
xn = xN(pmodulo(n, N) + 1);
k  = -8:9;
ck = c(pmodulo(k, N) + 1);
ph = atan(imag(ck), real(ck));
ph(abs(ck) < 1e-10) = 0;

figure(1); clf();
subplot(3,1,1); stemplot(n, xn, "x(n), period N = 6");
subplot(3,1,2); stemfit(k, abs(ck), "Magnitude spectrum |ck|");
xlabel("k");
subplot(3,1,3); stemfit(k, ph, "Phase spectrum of ck");
xlabel("k"); ylabel("Phase (rad)");
savefig("add_ex4_4");
