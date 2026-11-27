mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);
exec("lab6/spectrum.sci", -1);

// x(n) = {1, 0, -1, 2^, 3}
nx = -3:1;
x  = [1 0 -1 2 3];

// Y(w) = XI(w) + XR(w) e^(j2w)
M = 4096;
w = -%pi + (0:M-1) * 2*%pi/M;
X = dtft(x, nx, w);
Y = imag(X) + real(X) .* exp(2*%i*w);

// inverse DTFT of Y(w)
ny = -6:4;
y  = mean(ones(ny') * Y .* exp(%i * ny' * w), "c").';

// closed form: y(n) = xe(n+2) - j xo(n)
yc = [0, 0.5, 0, 1-0.5*%i, 2, 1+2*%i, 0, 0.5-2*%i, 0, 0.5*%i, 0];
mprintf("  max |numerical - closed form| = %e\n", max(abs(y - yc)));
disp("  y(n), n = -6..4 ="); disp(clean(y));

// plot
figure(1); clf();
subplot(3,1,1); stemplot(nx, x, "x(n)");
subplot(3,1,2); stemplot(ny, real(yc), "Re{y(n)} = xe(n+2)");
subplot(3,1,3); stemplot(ny, imag(yc), "Im{y(n)} = -xo(n)");
alignaxes();
savefig("add_ex4_11");
