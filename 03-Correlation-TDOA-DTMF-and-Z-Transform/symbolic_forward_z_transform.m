clc
clear

syms n z

%% a) x(n)=4u(n)
xa = 4;
Xa = simplify(ztrans(xa,n,z))

%% b) x(n)=(-0.7)^n u(n)
xb = (-0.7)^n;
Xb = simplify(ztrans(xb,n,z))

%% c) x(n)=4e^(-2n)u(n)
xc = 4*exp(-2*n);
Xc = simplify(ztrans(xc,n,z))

%% d) x(n)=4(0.8)^n cos(0.1*pi*n)u(n)
xd = 4*(0.8)^n*cos(0.1*pi*n);
Xd = simplify(ztrans(xd,n,z))

%% e) x(n)=4e^(-3n)sin(0.1*pi*n)u(n)
xe = 4*exp(-3*n)*sin(0.1*pi*n);
Xe = simplify(ztrans(xe,n,z))