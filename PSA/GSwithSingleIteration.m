clc;
clear all;

slb = 1; pvb = 1; pqb = 1;
nb = slb + pvb + pqb;

y12 = 1/(1j*0.20);
y13 = 1/(1j*0.25);
y23 = 1/(1j*0.333);
ysh3 = 1j*0.2;

Y = [ y12+y13,    -y12,         -y13;
     -y12,        y12+y23,     -y23;
     -y13,        -y23,     y13+y23+ysh3 ];

Psp = [ NaN; 0.40; -0.60 ];
Qsp = [ NaN; 0.00; -0.25 ];

Vmag_spec = [ 1.05; 1.04; NaN ];

V = [1.05; 1.04; 1.00];
th = [0; 0; 0];
V = V .* (cos(th) + 1j*sin(th));
Q = [ NaN; 0; -0.25 ];

Vprev = V;

for i = 2:nb
    if i <= (slb + pvb)
        Vk_old = V(i);
        Ykk = Y(i,i);
        Sspec = Psp(i) - 1j*Q(i);
        Vnew_raw = (1/Ykk) * (Sspec/conj(Vk_old) - sum(Y(i,:).*V.') + Ykk*Vk_old);
        V(i) = Vmag_spec(i) * exp(1j*angle(Vnew_raw));
        I = Y(i,:) * V;
        Si = V(i) * conj(I);
        Q(i) = -imag(Si);
    else
        Vk_old = V(i);
        Ykk = Y(i,i);
        Sspec = Psp(i) - 1j*Qsp(i);
        V(i) = (1/Ykk) * (Sspec/conj(Vk_old) - sum(Y(i,:).*V.') + Ykk*Vk_old);
    end
end

Vm = abs(V);
Va_deg = rad2deg(angle(V));

fprintf('\nPerformed 1 iteration only\n');
for i = 1:nb
    fprintf('Bus %d : |V| = %.6f p.u.   angle = %.6f deg\n', i, Vm(i), Va_deg(i));
end
fprintf('Q at PV bus (bus 2) = %.6f p.u.\n', Q(2));

theta2 = Va_deg(2);
theta3 = Va_deg(3);
V3mag = Vm(3);
result = [ theta2; theta3; V3mag ];
