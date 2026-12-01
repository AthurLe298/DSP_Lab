// y = fftconv(x, h)
// Linear convolution through the FFT, with zero-padding to at least length(x) + length(h) - 1
function y = fftconv(x, h)
    L = length(x) + length(h) - 1;
    M = 2^ceil(log2(L));
    xp = [matrix(x, 1, -1), zeros(1, M - length(x))];
    hp = [matrix(h, 1, -1), zeros(1, M - length(h))];
    y = ifft(fft(xp) .* fft(hp));
    y = y(1:L);
    if isreal(x) & isreal(h) then
        y = real(y);
    end
endfunction
