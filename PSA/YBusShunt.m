nbus = 3;

linedata = [
1 2 0.1 0.3 0.06;
2 3 0.1 0.2 0.04;
3 1 0.05 0.25 0.03
];

Ybus = zeros(nbus, nbus);

for k = 1:size(linedata,1)
i = linedata(k,1);
j = linedata(k,2);
R = linedata(k,3);
X = linedata(k,4);
B = linedata(k,5);

Z = R + 1i*X;
y = 1/Z;
b_shunt = 1i*(B/2);

Ybus(i,i) = Ybus(i,i) + y + b_shunt;
Ybus(j,j) = Ybus(j,j) + y + b_shunt;

Ybus(i,j) = Ybus(i,j) - y;
Ybus(j,i) = Ybus(j,i) - y;
end

disp('Ybus Matrix =');
disp(Ybus);