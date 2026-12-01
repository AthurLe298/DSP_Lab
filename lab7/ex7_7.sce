mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);
exec("lab7/fftconv.sci", -1);

// test 1: short sequences of different lengths
x = [1 2 3 4 5 6 7];
h = [1 -1 2 1];
y1 = fftconv(x, h);
y2 = conv(x, h);
disp("  fftconv ="); disp(clean(y1));
disp("  conv    ="); disp(y2);
mprintf("  test 1: max |fftconv - conv| = %e\n", max(abs(y1 - y2)));

// test 2: random sequences of length 50 and 13
rand("seed", 7);
a = rand(1, 50) - 0.5;
b = rand(1, 13) - 0.5;
z1 = fftconv(a, b);
z2 = conv(a, b);
mprintf("  test 2: lengths %d and %d, output length %d\n", length(a), length(b), length(z1));
mprintf("  test 2: max |fftconv - conv| = %e\n", max(abs(z1 - z2)));

// plot
figure(1); clf();
subplot(3,1,1); stemplot(0:6, x, "x(n)");
subplot(3,1,2); stemplot(0:3, h, "h(n)");
subplot(3,1,3); stemplot(0:9, y1, "fftconv(x, h) (stems) and conv(x, h) (red x)");
plot2d(0:9, y2, -2);
e = gce(); e.children.mark_foreground = 5;
alignaxes();
savefig("lab7_ex7");
