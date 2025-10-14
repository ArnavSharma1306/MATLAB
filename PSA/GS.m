clc; clear; close all;
Ybus = [-9i, 5i, 4i ;
         5i, -8i, 3i ;
         4i, 3i, -5i] ;
nbus = size(Ybus,1);
bustype = [1 2 3];
Pspec = [0 0.4 -0.6];    
Qspec = [0 0 -0.25];      
Vspec = [1.05 1.04 0];    

V = ones(1,nbus); 
V(1) = Vspec(1);        
maxIter = 50;
tol = 1e-6;

for iter = 1:maxIter
    Vold = V;
    
    for i = 2:nbus
        if bustype(i) == 3   
            S = Pspec(i) + 1j*Qspec(i);
            sumYV = 0;
            for k = 1:nbus
                if k ~= i
                    sumYV = sumYV + Ybus(i,k)*V(k);
                end
            end
            V(i) = (1/Ybus(i,i)) * ((conj(S)/conj(V(i))) - sumYV);
            
        elseif bustype(i) == 2  
            sumYV = 0;
            for k = 1:nbus
                sumYV = sumYV + Ybus(i,k)*V(k);
            end
            Q = -imag(conj(V(i))*sumYV); 
            S = Pspec(i) + 1j*Q;
            
            sumYV = 0;
            for k = 1:nbus
                if k ~= i
                    sumYV = sumYV + Ybus(i,k)*V(k);
                end
            end
            Vtemp = (1/Ybus(i,i)) * ((conj(S)/conj(V(i))) - sumYV);
            
            V(i) = Vspec(i)*exp(1j*angle(Vtemp));
        end
    end
    if max(abs(V - Vold)) < tol
        break;
    end
end
disp('Final Bus Voltages (magnitude ∠ angle in degrees):');
for i=1:nbus
    fprintf('Bus %d: %.4f ∠ %.2f°\n', i, abs(V(i)), angle(V(i))*180/pi);
end
