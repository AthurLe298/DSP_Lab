mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);
exec("lab6/spectrum.sci", -1);

w = linspace(-%pi, %pi, 1001);

// x1(n) = 0.1^n u(n)
n1 = 0:30;
x1 = 0.1 .^ n1;
X1 = 1 ./ (1 - 0.1*exp(-%i*w));
mprintf("  x1: max |closed form - DTFT of samples| = %e\n", max(abs(X1 - dtft(x1, n1, w))));
mprintf("  x1: |X1(0)| = %.4f, |X1(pi)| = %.4f\n", abs(X1(501)), abs(X1(1001)));

// x2(n) = d(n) + d(n-1) + d(n-2) + d(n-3)
n2 = 0:3;
x2 = [1 1 1 1];
X2 = dtft(x2, n2, w);
X2c = exp(-%i*1.5*w) .* sin(2*w) ./ sin(w/2);
X2c(501) = 4;
mprintf("  x2: max |closed form - DTFT| = %e\n", max(abs(X2 - X2c)));
mprintf("  x2: |X2(0)| = %.4f, |X2(pi/2)| = %.4f\n", abs(X2(501)), abs(X2(751)));

// plot
figure(1); clf();
subplot(3,1,1); stemplot(0:10, x1(1:11), "x1(n) = 0.1^n u(n)");
subplot(3,1,2); magspec(w, X1, "Amplitude spectrum |X1(w)|");
subplot(3,1,3); phasespec(w, X1, "Phase spectrum of X1(w)");
savefig("lab6_ex3_x1");

figure(2); clf();
subplot(3,1,1); stemplot(n2, x2, "x2(n) = d(n) + d(n-1) + d(n-2) + d(n-3)");
subplot(3,1,2); magspec(w, X2, "Amplitude spectrum |X2(w)|");
subplot(3,1,3); phasespec(w, X2, "Phase spectrum of X2(w)");
savefig("lab6_ex3_x2");
