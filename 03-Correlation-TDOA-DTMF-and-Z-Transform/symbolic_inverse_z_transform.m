clc
clear

syms z n

%% a)
Xa = 1/(z^2 - (3/10)*z - (1/25));
xa = simplify(iztrans(Xa,z,n))

%% b)
Xb = z/((z - 1/5)*(z + 2/5));
xb = simplify(iztrans(Xb,z,n))

%% c)
Xc = z/((z + 1/5)*(z^2 - z + 1/2));
xc = simplify(iztrans(Xc,z,n))

%% d)
Xd = z*(z + 1/2)/((z - 1/10)^2*(z - 3/5));
xd = simplify(iztrans(Xd,z,n))
