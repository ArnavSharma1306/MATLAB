clc
clear all

Pd = 850; 
a = [0.003124; 0.00388; 0.00964];      
b = [7.92;     7.85;    7.97];         
k = [0.0006;   0.00018; 0.00024];      

B = [3e-5; 9e-5; 1.2e-4];
lam = 8;                 
err = 1;                 
tol = 1e-3;              
step = 0.01;             
maxit = 5000;            
t = 0;
disp('Running Lambda Iteration...')
while err > tol && t < maxit
    t = t + 1;
    
    Pg1 = (lam - b(1)) / (2*a(1) + k(1)*lam);
    Pg2 = (lam - b(2)) / (2*a(2) + k(2)*lam);
    Pg3 = (lam - b(3)) / (2*a(3) + k(3)*lam);
    Pg = [Pg1; Pg2; Pg3];
    
    Ploss = B(1)*Pg1^2 + B(2)*Pg2^2 + B(3)*Pg3^2;
    
    mismatch = sum(Pg) - Ploss - Pd;
    err = abs(mismatch);
    
    if mismatch > 0
        lam = lam - step;
    else
        lam = lam + step;
    end
end
fprintf('\n================= RESULTS =================\n');
fprintf('Lambda = %.5f \n', lam);
fprintf('PG1 = %.4f MW\n', Pg1);
fprintf('PG2 = %.4f MW\n', Pg2);
fprintf('PG3 = %.4f MW\n', Pg3);
fprintf('Total Generation = %.4f MW\n', sum(Pg));
fprintf('Transmission Loss = %.4f MW\n', Ploss);
fprintf('Load Demand (Pd) = %.4f MW\n', Pd);
fprintf('Power Balance = %.6f MW\n', sum(Pg) - Ploss - Pd);
fprintf('Iterations = %d\n', t);
fprintf('================================================\n');
if t >= maxit
    disp('Stopped: Max iterations reached (not converged)');
else
    disp('Converged Successfully');
end