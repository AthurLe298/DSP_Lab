// y = circconv_direct(x, h)
// N-point circular convolution computed directly:
// y(n) = sum_k x(k) h((n-k) mod N),  x and h of equal length N
function y = circconv_direct(x, h)
    N = length(x);
    if length(h) <> N then
        error("circconv_direct: x and h must have the same length");
    end
    y = zeros(1, N);
    for n = 0:N-1
        for k = 0:N-1
            y(n+1) = y(n+1) + x(k+1) * h(pmodulo(n - k, N) + 1);
        end
    end
endfunction
