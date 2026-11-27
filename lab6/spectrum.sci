// X = dtft(x, n, w)
// DTFT of a finite sequence x(n), n = sample indices, on the frequency grid w
function X = dtft(x, n, w)
    X = matrix(x, 1, -1) * exp(-%i * matrix(n, -1, 1) * matrix(w, 1, -1));
endfunction

// magspec(w, X, ttl)
// Amplitude spectrum |X(w)|, frequency axis in units of pi
function magspec(w, X, ttl)
    plot(w / %pi, abs(X));
    a = gca();
    a.data_bounds(:, 2) = [0; 1.1 * max(abs(X))];
    xgrid();
    title(ttl);
    xlabel("w / pi");
    ylabel("Amplitude");
endfunction

// phasespec(w, X, ttl)
// Phase spectrum of X(w) in radians, set to 0 where |X(w)| is 0
function phasespec(w, X, ttl)
    ph = atan(imag(X), real(X));
    ph(abs(X) < 1e-10) = 0;
    plot(w / %pi, ph);
    b = max(1.15 * max(abs(ph)), 0.2);
    a = gca();
    a.data_bounds(:, 2) = [-b; b];
    xgrid();
    title(ttl);
    xlabel("w / pi");
    ylabel("Phase (rad)");
endfunction

// stemfit(n, x, ttl)
// Same as stemplot, with the amplitude axis fitted to the data
function stemfit(n, x, ttl)
    stemplot(n, x, ttl);
    lo = min(min(x), 0);
    hi = max(max(x), 0);
    m  = 0.15 * (hi - lo);
    if m < 1e-12 then m = 1; end
    a = gca();
    a.data_bounds(:, 2) = [lo - m; hi + m];
endfunction
