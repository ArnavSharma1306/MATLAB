clear all;
clc;

slb = 1; pvb = 1; pqb = 1;
nb = slb + pvb + pqb; 

Y = [ -j*9     j*5       j*4;
       j*5    -j*8.34    j*3.34;
       j*4     j*3.34   -j*7.34 ];

y = abs(Y);   
phi = angle(Y); 

v(1) = 1.0; 
th(1) = 0.0;

v(2) = 1.04;
Psp(2) = 0.4; 

Psp(3) = -0.6; 
Qsp(3) = -0.3; 

th(2) = 0.0;
th(3) = 0.0;
v(3) = 1.02; 

X_unknown = [th(2); th(3); v(3)];

cc = 180 / pi;

t = 0;   
err = 1;  
max_iter = 10; 

fprintf('Iteration   Error\n');
fprintf('--------------------\n');

while (err > 1e-4 && t < max_iter)
    
    Px = zeros(nb, 1);
    Qx = zeros(nb, 1);
    
    for i = 1 : nb
        for k = 1 : nb
            Px(i) = Px(i) + v(i) * v(k) * y(i,k) * cos(th(i) - th(k) - phi(i,k));
            Qx(i) = Qx(i) + v(i) * v(k) * y(i,k) * sin(th(i) - th(k) - phi(i,k));
        end
    end

    J11 = -Qx(2) - (v(2)^2) * y(2,2) * sin(phi(2,2));
    J12 = v(2) * v(3) * y(2,3) * sin(th(2) - th(3) - phi(2,3));
    J13 = v(2) * y(2,3) * cos(th(2) - th(3) - phi(2,3));

    J21 = v(3) * v(2) * y(3,2) * sin(th(3) - th(2) - phi(3,2));
    J22 = -Qx(3) - (v(3)^2) * y(3,3) * sin(phi(3,3));
    J23 = (Px(3) / v(3)) + v(3) * y(3,3) * cos(phi(3,3));

    J31 = -v(3) * v(2) * y(3,2) * cos(th(3) - th(2) - phi(3,2));
    J32 = Px(3) - (v(3)^2) * y(3,3) * cos(phi(3,3));
    J33 = (Qx(3) / v(3)) - v(3) * y(3,3) * sin(phi(3,3));
    
    J = [ J11  J12  J13;
          J21  J22  J23;
          J31  J32  J33 ];
      
    for p = 1 : (pvb + pqb)
        delp(p) = Psp(p + slb) - Px(p + slb);
    end
    
    for p = 1 : pqb
        delq(p) = Qsp(p + slb + pvb) - Qx(p + slb + pvb);
    end
    
    delPQ = [delp'; delq']; 

    delX = inv(J) * delPQ;
    
    X_unknown = X_unknown + delX;
    
    th(2) = X_unknown(1); 
    th(3) = X_unknown(2); 
    v(3)  = X_unknown(3); 
    
    err = max(abs(delPQ));
    
    t = t + 1; 
    
    fprintf('   %2d       %8.5f\n', t, err);
    
end

if (t <= max_iter)
    fprintf('\nConvergence achieved in %d iterations.\n\n', t);
    fprintf('Bus  Voltage (p.u.)  Angle (deg)\n');
    fprintf('----------------------------------\n');
    for i = 1:nb
        fprintf(' %d     %8.4f         %8.4f\n', i, v(i), cc*th(i));
    end
else
    fprintf('\nAlgorithm did not converge in %d iterations.\n', max_iter);
end