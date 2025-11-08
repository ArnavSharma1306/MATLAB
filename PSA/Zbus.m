clear;
clc;

Zbus = [];
Quit = 0; 

disp('--- Zbus Building Program ---');

while Quit == 0
    
    if isempty(Zbus)
        disp('Current Zbus is empty.');
    else
        fprintf('Current Zbus is %d x %d:\n', size(Zbus, 1), size(Zbus, 1));
        disp(Zbus);
    end
    
    fprintf('Select the case to implement:\n');
    fprintf('  1. Add a new bus connected to the REFERENCE bus.\n');
    fprintf('  2. Add a new bus connected to an EXISTING bus.\n');
    fprintf('  3. Add a branch from an EXISTING bus to the REFERENCE bus.\n');
    fprintf('  4. Add a branch between two EXISTING buses.\n');
    Case = input('Enter case number (1-4): ');

    switch Case
        case 1
            Zb = input('Enter the impedance of the new branch = ');
            m = size(Zbus, 1); 
            k = m + 1; 
            
            Zbus(1:m, k) = 0; 
            Zbus(k, 1:m) = 0; 
            Zbus(k, k) = Zb;  
            
            fprintf('Added new bus %d to reference.\n', k);

        case 2
            if isempty(Zbus)
                disp('Error: Zbus is empty. Use Case 1 to add the first bus.');
            else
                Zb = input('Enter the impedance of the new branch = ');
                m = size(Zbus, 1);
                j = input(sprintf('Enter the existing bus number to connect to [1-%d]: ', m));
                
                if j < 1 || j > m
                    disp('Error: Invalid bus number.');
                else
                    k = m + 1; 
                    
                    Zbus(1:m, k) = Zbus(1:m, j); 
                    Zbus(k, 1:m) = Zbus(j, 1:m); 
                    Zbus(k, k) = Zbus(j, j) + Zb; 
                    
                    fprintf('Added new bus %d connected to existing bus %d.\n', k, j);
                end
            end

        case 3
            if isempty(Zbus)
                disp('Error: Zbus is empty.');
            else
                Zb = input('Enter the impedance of the new branch = ');
                m = size(Zbus, 1);
                j = input(sprintf('Enter the existing bus number to connect to reference [1-%d]: ', m));
                
                if j < 1 || j > m
                    disp('Error: Invalid bus number.');
                else
                    Z_temp = zeros(m+1, m+1);
                    Z_temp(1:m, 1:m) = Zbus;
                    
                    Z_temp(1:m, m+1) = Zbus(1:m, j);
                    Z_temp(m+1, 1:m) = Zbus(j, 1:m);
                    Z_temp(m+1, m+1) = Zbus(j, j) + Zb;
                    
                    Z_aa = Z_temp(1:m, 1:m);
                    Z_ab = Z_temp(1:m, m+1);
                    Z_ba = Z_temp(m+1, 1:m);
                    Z_bb = Z_temp(m+1, m+1);
                    
                    Zbus = Z_aa - (Z_ab * Z_ba) / Z_bb;
                    
                    fprintf('Added branch from existing bus %d to reference.\n', j);
                end
            end

        case 4
            if size(Zbus, 1) < 2
                disp('Error: You need at least two buses to use this case.');
            else
                Zb = input('Enter the impedance of the new branch = ');
                m = size(Zbus, 1);
                j = input(sprintf('Enter the first existing bus number (j) [1-%d]: ', m));
                k = input(sprintf('Enter the second existing bus number (k) [1-%d]: ', m));
                
                if j < 1 || j > m || k < 1 || k > m || j == k
                    disp('Error: Invalid bus numbers. They must be different and within range.');
                else
                    Z_temp = zeros(m+1, m+1);
                    Z_temp(1:m, 1:m) = Zbus;
                    
                    Z_temp(1:m, m+1) = Zbus(1:m, j) - Zbus(1:m, k);
                    Z_temp(m+1, 1:m) = Zbus(j, 1:m) - Zbus(k, 1:m);
                    
                    Z_temp(m+1, m+1) = Zb + Zbus(j, j) + Zbus(k, k) - 2 * Zbus(j, k);
                    
                    Z_aa = Z_temp(1:m, 1:m);
                    Z_ab = Z_temp(1:m, m+1);
                    Z_ba = Z_temp(m+1, 1:m);
                    Z_bb = Z_temp(m+1, m+1);
                    
                    Zbus = Z_aa - (Z_ab * Z_ba) / Z_bb;
                    
                    fprintf('Added branch between existing bus %d and existing bus %d.\n', j, k);
                end
            end
            
        otherwise
            disp('Invalid selection. Please enter a number from 1 to 4.');
    end 

    disp('---------------------------------');
    Quit = input('Do you want to quit? (1 for Yes, 0 for No): ');
    disp('---------------------------------');

end 

fprintf('Final Zbus is %d x %d:\n', size(Zbus, 1), size(Zbus, 1));
disp(Zbus);
disp('Program finished.');