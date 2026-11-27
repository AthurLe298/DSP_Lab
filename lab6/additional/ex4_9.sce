mode(0);
exec("common/savefig.sci", -1);
exec("lab6/spectrum.sci", -1);

w = linspace(-%pi, %pi, 1001);

// (a) x(n) = u(n) - u(n-6)
na = 0:5;
Xa = dtft(ones(na), na, w);

// (f) x(n) = 2 - n/2,  |n| <= 4
nf = -4:4;
Xf = dtft(2 - nf/2, nf, w);
k  = 1:4;
Xfc = 2*sin(4.5*w) ./ sin(w/2) + %i * (k * sin(k' * w));
Xfc(501) = 18;
mprintf("  (f) max |closed form - DTFT| = %e\n", max(abs(Xf - Xfc)));

// (g) x(n) = {-2, -1, 0^, 1, 2}
ng = -2:2;
Xg = dtft([-2 -1 0 1 2], ng, w);
mprintf("  (g) max |closed form - DTFT| = %e\n", max(abs(Xg + 2*%i*(2*sin(2*w) + sin(w)))));

// plot
figure(1); clf();
subplot(3,2,1); magspec(w, Xa,   "(a) |X(w)|");
subplot(3,2,2); phasespec(w, Xa, "(a) Phase of X(w)");
subplot(3,2,3); magspec(w, Xf,   "(f) |X(w)|");
subplot(3,2,4); phasespec(w, Xf, "(f) Phase of X(w)");
subplot(3,2,5); magspec(w, Xg,   "(g) |X(w)|");
subplot(3,2,6); phasespec(w, Xg, "(g) Phase of X(w)");
savefig("add_ex4_9");
