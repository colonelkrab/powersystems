clc;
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
B = imag(Y);
V = [1; 1; 1; 1.02];
del = [0; 0; 0; 0];
P = [NaN; -1.7;     -2;       1.7;];
Q = [NaN; -1.0535;  -1.2394;  NaN;];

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

B_ = B(2:4, 2:4);
B__ = B(2:3, 2:3);

Xdel_idx = [2, 3, 4];
Xv_idx = [2, 3];

for g=1:10000
for r=1:length(Xdel_idx)
   DP(r) = Dp(Xdel_idx(r), Y, V, del, P);
endfor

for r=1:length(Xv_idx)
   DQ(r) = Dq(Xv_idx(r), Y, V, del, Q);
endfor

del(2:4) = del(2:4) + B_\transpose(DP);
V(2:3) = V(2:3) + B__\transpose(DQ);
endfor
V
del

output:

    V =

       1.0000
       0.9825
       0.9691
       1.0200

    del =

              0
      -0.036361
      -0.045118
      -0.006734
