mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);
exec("lab7/circconv_direct.sci", -1);
exec("lab7/circconv_fft.sci", -1);

// test 1: the signals of Exercise 4
g = [1 2 1 -1];
h = [0 1/3 -1/3 1/3];
y1 = circconv_direct(g, h);
y2 = circconv_fft(g, h);
disp("  direct ="); disp(clean(y1));
disp("  fft    ="); disp(clean(y2));
mprintf("  test 1: max |direct - fft| = %e\n", max(abs(y1 - y2)));

// test 2: random 32-point sequences
rand("seed", 7);
a = rand(1, 32) - 0.5;
b = rand(1, 32) - 0.5;
z1 = circconv_direct(a, b);
z2 = circconv_fft(a, b);
mprintf("  test 2: max |direct - fft| = %e\n", max(abs(z1 - z2)));

// plot
n = 0:31;
figure(1); clf();
subplot(3,1,1); stemplot(n, a, "a(n), random");
subplot(3,1,2); stemplot(n, b, "b(n), random");
subplot(3,1,3); stemplot(n, z1, "circconv_direct (stems) and circconv_fft (red x)");
plot2d(n, z2, -2);
e = gce(); e.children.mark_foreground = 5;
savefig("lab7_ex6");
