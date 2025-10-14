slb=1; pvb=1; pqb=1; nb=slb+pvb+pqb;

Y=[-j*9 j*5 j*4; j*5 -j*8.33 j*3.33; j*4 j*3.33 -j*7.3];

y=abs(Y); phi=angle(Y);
B=imag(Y);

v(1)=1.0; th(1)=0; v(2)=1.05;
Psp(2)=0.40; Psp(3)=-0.6; Qsp(3)=-0.3;

th(2)=0; v(3)=1.0; th(3)=0;

B_prime = -B(slb+1:end, slb+1:end);
Jpth = inv(B_prime);
B_double_prime = -B(slb+pvb+1:end, slb+pvb+1:end);
Jqv = inv(B_double_prime);

err = 1.0;
t = 0;
tolerance = 1e-5;

while err > tolerance && t < 20
    t = t+1;
    Px = zeros(1,nb);
    for i=(slb+1):nb
        for k=1:nb
            Px(i) = Px(i) + v(i)*v(k)*y(i,k)*cos(th(i)-th(k)-phi(i,k));
        end
    end

    delp = zeros(1, pvb+pqb);
    for p=1:(pvb+pqb)
        delp(p)=(Psp(p+slb) - Px(p+slb)) / v(p+slb);
    end

    dth = Jpth * delp';
    th(slb+1:end) = th(slb+1:end) + dth';
    
    Qx = zeros(1,nb);
    for i=(slb+pvb+1):nb
        for k=1:nb
            Qx(i) = Qx(i) + v(i)*v(k)*y(i,k)*sin(th(i)-th(k)-phi(i,k));
        end
    end

    delq = zeros(1, pqb);
    for p=1:pqb
       delq(p) = (Qsp(p+slb+pvb) - Qx(p+slb+pvb)) / v(p+slb+pvb);
    end

    dv = Jqv * delq';
    v(slb+pvb+1:end) = v(slb+pvb+1:end) + dv';
    err = max(abs([delp delq]));
    fprintf('Iteration: %d, error : %.6f\n', t, err);
end

if (err <= tolerance)
    results = table((1:nb)', v', th'*180/pi, 'VariableNames', {'Bus', ...
        'Voltage', 'Angle'});
    disp(results);
else
    disp('Solution did not converge.');
end