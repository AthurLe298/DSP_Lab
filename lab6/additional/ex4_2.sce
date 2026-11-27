mode(0);
exec("common/savefig.sci", -1);

// A = 1, a = 1
A = 1; a = 1;
F = -2 : 0.005 : 2;

// (a) xa(t) = A e^(-at) u(t)
Xa = A ./ (a + %i*2*%pi*F);

// (b) xa(t) = A e^(-a|t|)
Xb = 2*a*A ./ (a^2 + (2*%pi*F).^2);

mprintf("  (a) |Xa(0)| = %.4f, phase at F = 1: %.4f rad\n", abs(Xa(401)), atan(imag(Xa(601)), real(Xa(601))));
mprintf("  (b) Xb(0) = %.4f\n", Xb(401));

// plot
figure(1); clf();
subplot(2,2,1); plot(F, abs(Xa));
title("(a) |Xa(F)| = A / sqrt(a^2 + (2 pi F)^2)"); xlabel("F (Hz)"); ylabel("Amplitude"); xgrid();
subplot(2,2,2); plot(F, atan(imag(Xa), real(Xa)));
title("(a) Phase = -atan(2 pi F / a)"); xlabel("F (Hz)"); ylabel("Phase (rad)"); xgrid();
subplot(2,2,3); plot(F, abs(Xb));
title("(b) |Xb(F)| = 2aA / (a^2 + (2 pi F)^2)"); xlabel("F (Hz)"); ylabel("Amplitude"); xgrid();
subplot(2,2,4); plot(F, zeros(F));
a4 = gca(); a4.data_bounds(:, 2) = [-1; 1];
title("(b) Phase = 0"); xlabel("F (Hz)"); ylabel("Phase (rad)"); xgrid();
savefig("add_ex4_2");
