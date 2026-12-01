// y = circconv_fft(x, h)
// N-point circular convolution through the DFT:
// y = IDFT( DFT(x) .* DFT(h) ),  x and h of equal length N
function y = circconv_fft(x, h)
    if length(h) <> length(x) then
        error("circconv_fft: x and h must have the same length");
    end
    y = ifft(fft(matrix(x, 1, -1)) .* fft(matrix(h, 1, -1)));
    if isreal(x) & isreal(h) then
        y = real(y);
    end
endfunction
