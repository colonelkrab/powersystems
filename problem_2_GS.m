clc;
z12 = 0.01008 + 0.05040j;
z13 = 0.00744 + 0.03720j;
z24 = 0.00744 + 0.03720j;
z34 = 0.01272 + 0.06360j;

ys1 = 0.05125j + 0.03875j;
ys2 = 0.05125j + 0.03875j;
ys3 = 0.03875j + 0.06375j;
ys4 = 0.03875j + 0.06375j;

V     =   [1; 1; 1; 1.02 ];
type  =   [0; 1; 1; 2    ]; % 0 -> slack; 1-> load; 2-> voltage_controlled
Y = [
      (1/z12 + 1/z13 + ys1), -1/z12, -1/z13, 0;
      -1/z12, (1/z12 + 1/z24 + ys2), 0, -1/z24;
      -1/z13, 0, (1/z13 + 1/z34 + ys3), -1/z34;
      0, -1/z24, -1/z34, (1/z24 + 1/z34 + ys4);
    ];

P = [NaN; -1.7;     -2;       1.7;];
Q = [NaN; -1.0535;  -1.2394;  NaN;];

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
V(3) = v(3, V, Y, P, Q, type);
Q(4) = q(4, V, Y);
V(4) = v(4, V, Y, P, Q, type);
Vacc = Vprev + 1.6*(V - Vprev);
endfor
Vm = [abs(V(1)); abs(V(2)); abs(V(3)); abs(V(4))]
del = [
angle(V(1));
angle(V(2));
angle(V(3));
angle(V(4));]



output:
      Vm =

         1.0000
         0.9825
         0.9691
         1.0200

      del =

                0
        -0.036495
        -0.045205
        -0.006966

