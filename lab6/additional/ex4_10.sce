mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);
exec("lab6/spectrum.sci", -1);

// inverse DTFT by numerical integration over one period
M  = 20000;
w  = -%pi + (0:M-1) * 2*%pi/M;
n  = -20:20;
function x = idtft(X, w, n)
    x = real(mean(ones(n') * X .* exp(%i * n' * w), "c"))';
endfunction

// (a) high-pass, w0 = pi/3
w0 = %pi/3;
xa  = idtft(bool2s(abs(w) > w0), w, n);
xac = -sin(w0*n) ./ (%pi*n);  xac(n == 0) = 1 - w0/%pi;

// (b) X(w) = cos^2(w)
xb  = idtft(cos(w).^2, w, n);
xbc = 0.25*bool2s(abs(n) == 2) + 0.5*bool2s(n == 0);

// (c) band around w0 = pi/2, width dw = pi/8
w0 = %pi/2; dw = %pi/8;
xc  = idtft(bool2s(abs(abs(w) - w0) <= dw/2), w, n);
xcc = 2*cos(w0*n) .* sin(n*dw/2) ./ (%pi*n);  xcc(n == 0) = dw/%pi;

// (d) Fig. P4.10
aw = abs(w);
Xd = 2*bool2s(aw <= %pi/8) + bool2s(aw > %pi/8 & aw <= 3*%pi/8) ..
   + bool2s(aw >= 6*%pi/8 & aw < 7*%pi/8) + 2*bool2s(aw >= 7*%pi/8);
xd  = idtft(Xd, w, n);
xdc = (sin(%pi*n/8) + sin(3*%pi*n/8) - sin(3*%pi*n/4) - sin(7*%pi*n/8)) ./ (%pi*n);
xdc(n == 0) = 7/8;

mprintf("  max |numerical - closed form|: (a) %.1e  (b) %.1e  (c) %.1e  (d) %.1e\n", ..
        max(abs(xa - xac)), max(abs(xb - xbc)), max(abs(xc - xcc)), max(abs(xd - xdc)));

// plot
figure(1); clf();
subplot(2,2,1); stemfit(n, xac, "(a) x(n), w0 = pi/3");
subplot(2,2,2); stemfit(n, xbc, "(b) x(n) for X(w) = cos^2(w)");
subplot(2,2,3); stemfit(n, xcc, "(c) x(n), w0 = pi/2, dw = pi/8");
subplot(2,2,4); stemfit(n, xdc, "(d) x(n) for Fig. P4.10");
savefig("add_ex4_10");
