mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);

// x(n) = sin(2 pi 2 n / N),  N = 20
N = 20;
n = 0:N-1;
x = sin(2*%pi*2*n/N);
X = clean(fft(x));

k = 0:N-1;
disp("  nonzero X(k):");
for i = find(abs(X) > 1e-9)
    mprintf("    X(%d) = %g %+gj\n", k(i), real(X(i)), imag(X(i)));
end

// plot
figure(1); clf();
subplot(3,1,1); stemplot(n, x, "x(n) = sin(2 pi 2 n / 20)");
subplot(3,1,2); stemplot(k, real(X), "Re X(k)");
xlabel("k");
subplot(3,1,3); stemplot(k, imag(X), "Im X(k)");
xlabel("k");
savefig("lab7_ex5");
