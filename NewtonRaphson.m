f = @(x) x^3 - x - 1;        
df = @(x) 3*x^2 - 1;          
e = 1e-7;                       
x0 = 1;                          
n = 20;                          

i = 1;                           

while i <= n
    x1 = x0 - f(x0)/df(x0);     
    
    if abs(f(x1)) < e            
        fprintf('Approx solution of x = %.7f\n', x1);
        fprintf('Number of iterations = %d\n', i);
        break;
    else
        x0 = x1;           
        i = i + 1;  
        fprintf('Approx solution of x = %.7f\n', x1);
    end
end
