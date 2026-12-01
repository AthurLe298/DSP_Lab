mode(0);

// even samples of the 9-point DFT
N = 9;
X = zeros(1, N);
X([0 2 4 6 8] + 1) = [3.1, 2.5+4.6*%i, -1.7+5.2*%i, 9.3+6.3*%i, 5.5-8.0*%i];

// real x(n)  =>  X(k) = conj(X(N-k))
for k = [1 3 5 7]
    X(k+1) = conj(X(N-k+1));
end
disp("  X(1), X(3), X(5), X(7) ="); disp(X([1 3 5 7] + 1).');

// check: the inverse DFT is real
x = ifft(X);
mprintf("  max |imag(x(n))| = %e\n", max(abs(imag(x))));
