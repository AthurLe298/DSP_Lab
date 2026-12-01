mode(0);

// X(k) = [5, 6, 1, 2, 9],  g(n) = W5^(-2n) x(n)
N = 5;
n = 0:N-1;
X = [5 6 1 2 9];
x = ifft(X);
W = exp(-2*%pi*%i/N);
g = W.^(-2*n) .* x;

G = fft(g);
disp("  G(k) ="); disp(clean(G));
disp("  X((k-2) mod 5) ="); disp(X(pmodulo(n - 2, N) + 1));
