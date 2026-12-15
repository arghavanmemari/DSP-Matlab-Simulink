clc
clear

%% Part a
b1 = [1];
a1 = conv([1 -1],[1 -0.5]);

[r1,p1,k1] = residuez(b1,a1)

%% Part b
b2 = [1 1];
a2 = conv([1 -1],[1 -1 0.5]);

[r2,p2,k2] = residuez(b2,a2)

%% Part c
b3 = [0 1];
a3 = conv([1 -1],conv([1 -0.5],[1 -0.5]));

[r3,p3,k3] = residuez(b3,a3)