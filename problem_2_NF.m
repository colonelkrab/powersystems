clc;
pkg load symbolic;

z12 = 0.01008 + 0.05040j;
z13 = 0.00744 + 0.03720j;
z24 = 0.00744 + 0.03720j;
z34 = 0.01272 + 0.06360j;

ys1 = 0.05125j + 0.03875j;
ys2 = 0.05125j + 0.03875j;
ys3 = 0.03875j + 0.06375j;
ys4 = 0.03875j + 0.06375j;

Y = [
      (1/z12 + 1/z13 + ys1), -1/z12, -1/z13, 0;
      -1/z12, (1/z12 + 1/z24 + ys2), 0, -1/z24;
      -1/z13, 0, (1/z13 + 1/z34 + ys3), -1/z34;
      0, -1/z24, -1/z34, (1/z24 + 1/z34 + ys4);
    ];

syms v1 v2 v3 v4
syms d1 d2 d3 d4
syms p1 p2 p3 p4
syms q1 q2 q3 q4

del = [0 d2 d3 d4];
V = [1 v2 v3 1.02];
P = [NaN; -1.7;     -2;       1.7;];
Q = [NaN; -1.0535;  -1.2394;  NaN;];

function res = Dp(k, Y, V, del, P)
  sum = 0;
  for r = 1:length(V)
    sum = sum + abs(Y(k,r))*V(r)*cos(angle(Y(k,r)) + del(r) - del(k));
  endfor
  res = V(k) * sum - P(k);
endfunction

function res = Dq(k, Y, V, del, Q)
  sum = 0;
  for r = 1:length(V)
    sum = sum + abs(Y(k,r))*V(r)*sin(angle(Y(k,r)) + del(r) - del(k));
  endfor
  res = -V(k) * sum - Q(k);
endfunction

Xsym = [d2 d3 d4 v2 v3];
X = [0; 0; 0; 1; 1];

Dp2 = Dp(2, Y, V, del, P);
Dp3 = Dp(3, Y, V, del, P);
Dp4 = Dp(4, Y, V, del, P);
Dq2 = Dq(2, Y, V, del, Q);
Dq3 = Dq(3, Y, V, del, Q);

Fsym = [Dp2; Dp3; Dp4; Dq2; Dq3;];
Jsym = jacobian(Fsym, Xsym);
for r = 1:20
  Jnum = double(subs(Jsym, Xsym, X));
  Fnum = double(subs(Fsym, Xsym, X));
  X = X - Jnum\Fnum;
endfor
X;
Vm = [1; X(4); X(5); 1.02]
del = [0; X(1); X(2); X(3)]


output:
    Vm =

       1.0000
       0.9825
       0.9691
       1.0200

    del =

              0
      -0.036358
      -0.045117
      -0.006732
