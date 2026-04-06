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

B = imag(Y);
V = [1.05; 1; 1];
del = [0; 0; 0];
P = [NaN; -2.568;     -1.386];
Q = [NaN; -1.102;  -0.452];

function res = Dp(k, Y, V, del, P)
  sum = 0;
  for r = 1:length(V)
    sum = sum + abs(Y(k,r))*V(r)*cos(angle(Y(k,r)) + del(r) - del(k));
  endfor
  res = V(k) * sum - P(k);
  res = res / V(k);
endfunction

function res = Dq(k, Y, V, del, Q)
  sum = 0;
  for r = 1:length(V)
    sum = sum + abs(Y(k,r))*V(r)*sin(angle(Y(k,r)) + del(r) - del(k));
  endfor
  res = -V(k) * sum - Q(k);
  res = res / V(k);
endfunction

B_ = B(2:3, 2:3);
B__ = B(2:3, 2:3);

Xdel_idx = [2, 3];
Xv_idx = [2, 3];
DP = zeros(length(Xdel_idx),1);
DQ = zeros(length(Xv_idx), 1);
for g=1:10000
for r=1:length(Xdel_idx)
   DP(r) = Dp(Xdel_idx(r), Y, V, del, P);
endfor

for r=1:length(Xv_idx)
   DQ(r) = Dq(Xv_idx(r), Y, V, del, Q);
endfor

del(2:3) = del(2:3) + B_\DP;
V(2:3) = V(2:3) + B__\DQ;
endfor
V
del

output:
    V =

       1.0500
       0.9818
       1.0012

    del =

              0
      -0.061195
      -0.049983
