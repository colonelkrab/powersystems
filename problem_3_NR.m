clc;
pkg load symbolic;

z12 = 0.02 + 0.04j;
z13 = 0.01 + 0.03j;
z23 = 0.0125 + 0.025j;

ys1 = 0;
ys2 = 0;
ys3 = 0;

Y = [
      (1/z12 + 1/z13 + ys1), -1/z12, -1/z13;
      -1/z12, (1/z12 + 1/z23 + ys2), -1/z23;
      -1/z13, -1/z23, (1/z13 + 1/z23 + ys3);
    ];

syms v1 v2 v3
syms d1 d2 d3
syms p1 p2 p3
syms q1 q2 q3

del = [0 d2 d3 ];
V = [1.05 v2 v3 ];

P = [NaN; -2.568;     -1.386];
Q = [NaN; -1.102;  -0.452];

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

Xsym = [d2 d3 v2 v3];
X = [0; 0; 1; 1];

Dp2 = Dp(2, Y, V, del, P);
Dp3 = Dp(3, Y, V, del, P);
Dq2 = Dq(2, Y, V, del, Q);
Dq3 = Dq(3, Y, V, del, Q);

Fsym = [Dp2; Dp3; Dq2; Dq3;];
Jsym = jacobian(Fsym, Xsym);
for r = 1:20
  Jnum = double(subs(Jsym, Xsym, X));
  Fnum = double(subs(Fsym, Xsym, X));
  X = X - Jnum\Fnum;
endfor
X;
Vm = [1; X(3); X(4)]
del = [0; X(1); X(2)]

output:

    Vm =

       1.0000
       0.9818
       1.0012

    del =

              0
      -0.061194
      -0.049982
