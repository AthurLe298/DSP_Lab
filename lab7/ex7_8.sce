mode(0);
exec("common/stemplot.sci", -1);
exec("common/savefig.sci", -1);

rand("seed", 7);
x = rand(1, 126);
g = rand(1, 126);

// METHOD 1
y1 = conv(x, g);

// METHOD 2
X = fft([x zeros(1, 120)]);
G = fft([g zeros(1, 120)]);
y2 = real(ifft(X .* G));

// METHOD 3
X = fft([x zeros(1, 125)]);
G = fft([g zeros(1, 125)]);
y3 = real(ifft(X .* G));

// METHOD 4
X = fft([x zeros(1, 130)]);
G = fft([g zeros(1, 130)]);
y4 = real(ifft(X .* G));

// compare with METHOD 1
mprintf("  length: conv %d, method 2 %d, method 3 %d, method 4 %d\n", ..
        length(y1), length(y2), length(y3), length(y4));
mprintf("  method 2: max error on n = 0..245  = %e\n", max(abs(y2 - y1(1:246))));
mprintf("  method 3: max error on n = 0..250  = %e\n", max(abs(y3 - y1)));
mprintf("  method 4: max error on n = 0..250  = %e\n", max(abs(y4(1:251) - y1)));
mprintf("  method 4: max |y(n)| on n = 251..255 = %e\n", max(abs(y4(252:256))));

// plot errors
figure(1); clf();
subplot(3,1,1); plot2d3(0:245, abs(y2 - y1(1:246)));
title("Method 2: |y2(n) - conv(n)|, n = 0..245"); xlabel("n"); ylabel("Error"); xgrid();
subplot(3,1,2); plot2d3(0:250, abs(y3 - y1));
title("Method 3: |y3(n) - conv(n)|, n = 0..250"); xlabel("n"); ylabel("Error"); xgrid();
subplot(3,1,3); plot2d3(0:250, abs(y4(1:251) - y1));
title("Method 4: |y4(n) - conv(n)|, n = 0..250"); xlabel("n"); ylabel("Error"); xgrid();
savefig("lab7_ex8");
