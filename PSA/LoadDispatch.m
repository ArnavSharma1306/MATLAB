clear all
a = [0.003124 0 0 -1;
     0 0.00388 0 -1;
     0 0 0.00964 -1;
     1 1 1 0];

pd = 850;
b = [-7.92; -7.85; -7.97; pd];
x = inv(a)*b;
lam = x(end);

err = 100;
t = 0;

fprintf('\n%-10s %-15s\n','Iteration','Error');
fprintf('-----------------------------\n');

while err >= 1e-1
    al = [0.003124+0.00006*lam 0 0;
          0 0.00388+0.00018*lam 0;
          0 0 0.00964+0.00024*lam];
    b1 = [lam-7.92; lam-7.85; lam-7.97];
    pg = inv(al)*b1;
    ploss = 0.00003*(pg(1)^2) + 0.00009*(pg(2)^2) + 0.00012*(pg(3)^2);
    
    if sum(pg) - ploss - pd >= 0
        lam = lam - 0.01;
    else
        lam = lam + 0.01;
    end
    
    err = abs(sum(pg) - ploss - pd);
    t = t + 1;

    fprintf('%-10d %-15.6f\n', t, err);
end

fprintf('\nConverged after %d iterations.\n', t);
fprintf('Final error = %.6f\n', err);
fprintf('Final Lambda = %.4f\n', lam);
fprintf('Final Pg values (MW): %.4f, %.4f, %.4f\n', pg(1), pg(2), pg(3));
