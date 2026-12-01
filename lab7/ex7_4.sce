mode(0);
exec("lab7/circconv_direct.sci", -1);

// g = [1, 2, 1, -1],  h = [0, 1/3, -1/3, 1/3]
g = [1 2 1 -1];
h = [0 1/3 -1/3 1/3];

y = circconv_direct(g, h);
disp("  y = g (4) h ="); disp(clean(y));

// DFTs
disp("  G(k) ="); disp(clean(fft(g)));
disp("  H(k) ="); disp(clean(fft(h)));
disp("  G(k)H(k) ="); disp(clean(fft(g) .* fft(h)));
