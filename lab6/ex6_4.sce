mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);
exec("lab6/spectrum.sci", -1);

// impulse response of y(n) + 0.1y(n-1) + 0.2y(n-2) = x(n)
N = 40;
n = 0:N-1;
h = zeros(1, N);
for k = 1:N
    h(k) = bool2s(k == 1);
    if k > 1 then h(k) = h(k) - 0.1*h(k-1); end
    if k > 2 then h(k) = h(k) - 0.2*h(k-2); end
end

// closed form h(n) = r^n sin((n+1)theta) / sin(theta)
r  = sqrt(0.2);
th = acos(-0.05 / r);
hc = r.^n .* sin((n+1)*th) / sin(th);
mprintf("  r = %.4f, theta = %.4f rad = %.4f pi\n", r, th, th/%pi);
mprintf("  max |h(n) - closed form| = %e\n", max(abs(h - hc)));

// frequency response
w = linspace(-%pi, %pi, 1001);
H = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-2*%i*w));
mprintf("  max |H(w) - DTFT of h(n)| = %e\n", max(abs(H - dtft(h, n, w))));
[Hmax, imax] = max(abs(H));
mprintf("  |H(0)| = %.4f, |H(pi)| = %.4f, max |H| = %.4f at w = %.4f pi\n", ..
        abs(H(501)), abs(H(1001)), Hmax, abs(w(imax))/%pi);

// plot
figure(1); clf();
subplot(3,1,1); stemplot(0:15, h(1:16), "h(n)");
subplot(3,1,2); magspec(w, H, "Amplitude spectrum |H(w)|");
subplot(3,1,3); phasespec(w, H, "Phase spectrum of H(w)");
savefig("lab6_ex4");
