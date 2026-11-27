mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);
exec("lab6/spectrum.sci", -1);

// x(n) = 0.5^n u(n),  h(n) = d(n) + d(n-1)
N = 40;
n = 0:N-1;
x = 0.5 .^ n;
h = [1 1];

// output in the time domain
y  = convol(x, h);
y  = y(1:N);
yc = [1, 3 * 0.5 .^ n(2:$)];
mprintf("  max |convol(x, h) - closed form y(n)| = %e\n", max(abs(y - yc)));
disp("  y(0..5) ="); disp(yc(1:6));

// spectra
w = linspace(-%pi, %pi, 1001);
X = 1 ./ (1 - 0.5*exp(-%i*w));
H = 1 + exp(-%i*w);
Y = X .* H;
mprintf("  max |X(w)H(w) - DTFT of y(n)| = %e\n", max(abs(Y - dtft(yc, n, w))));
mprintf("  |Y(0)| = %.4f, |Y(pi)| = %.4f\n", abs(Y(501)), abs(Y(1001)));

// plot
figure(1); clf();
subplot(3,1,1); stemplot(0:10, x(1:11),  "x(n) = 0.5^n u(n)");
subplot(3,1,2); stemplot(0:10, [1 1 zeros(1, 9)], "h(n) = d(n) + d(n-1)");
subplot(3,1,3); stemplot(0:10, yc(1:11), "y(n) = d(n) + 3(0.5)^n u(n-1)");
savefig("lab6_ex5_time");

figure(2); clf();
subplot(3,2,1); magspec(w, X,   "|X(w)|");
subplot(3,2,2); phasespec(w, X, "Phase of X(w)");
subplot(3,2,3); magspec(w, H,   "|H(w)|");
subplot(3,2,4); phasespec(w, H, "Phase of H(w)");
subplot(3,2,5); magspec(w, Y,   "|Y(w)| = |X(w)H(w)|");
subplot(3,2,6); phasespec(w, Y, "Phase of Y(w)");
savefig("lab6_ex5_spectrum");
