clc;
z12 = 0.02 + 0.04j;
z13 = 0.01 + 0.03j;
z23 = 0.0125 + 0.025j;

ys1 = 0;
ys2 = 0;
ys3 = 0;

V     =   [1.05; 1; 1.04];
type  =   [0; 1; 2;]; % 0 -> slack; 1-> load; 2-> voltage_controlled
Y = [
      (1/z12 + 1/z13 + ys1), -1/z12, -1/z13;
      -1/z12, (1/z12 + 1/z23 + ys2), -1/z23;
      -1/z13, -1/z23, (1/z13 + 1/z23 + ys3);
    ];

P = [NaN; -4;     2];
Q = [NaN; -2.5;  NaN];

function res = v(k, V, Y, P, Q, type)
  sum = 0;
  for r = 1:length(V)
    if  r==k
      continue;
    endif
    sum = sum + Y(k,r)*V(r);
  endfor
  res = 1/(Y(k,k))*((P(k) - Q(k)*j)/conj(V(k)) - sum);
  if type(k)==2
    res = abs(V(k)) * res/abs(res);
  endif
endfunction

function res = q(k, V, Y)
  sum = 0;
  for r = 1:length(V)
    sum = sum + Y(k,r)*V(r);
  endfor
  res = -imag(V(k)*sum);
endfunction

for m=1:10000
Vprev = V;
V(2) = v(2, V, Y, P, Q, type);
Q(3) = q(3, V, Y);
V(3) = v(3, V, Y, P, Q, type);
V = Vprev + 1.6*(V - Vprev);
endfor
Vm = [abs(V(1)); abs(V(2)); abs(V(3))]
del = [
angle(V(1));
angle(V(2));
angle(V(3));]

output:

    Vm =

       1.0500
       0.9717
       1.0400

    del =

              0
      -0.047266
      -0.009040
