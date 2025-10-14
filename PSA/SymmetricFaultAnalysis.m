clc 
clear all

m=180/pi;
Xg=[j*0.12 j*0.15];

MVAg=[12 12];
V=[11.8 33 6.6];
Xpu_tf_old = [j*0.12 j*0.08];

MVA_tf=[12 3];

Z_line = [9.45+j*12.6 0.54+j*0.4];
MVA_base=12;
Xpu_tf_new = (Xpu_tf_old * MVA_base)./MVA_tf;

Zbase_line = (V(2:end).^2)/MVA_base;
Zpu_line = Z_line./Zbase_line;

Z_eq=(prod(Xg)/sum(Xg))+sum(Xpu_tf_new)+sum(Zpu_line);
Z_11kV_F = sum(Xpu_tf_new)+sum(Zpu_line);
Z_33kV_F = Xpu_tf_new (2) +Zpu_line (2);
Z_6kV_F=Zpu_line (2);  
Z_fault_bus = [Z_11kV_F Z_33kV_F Z_6kV_F];

I_base=MVA_base*1000/(sqrt(3)* V(end));
I_fault_pu=1/Z_eq;
I_fault=I_fault_pu*I_base;m     

V_bus_fault = I_fault_pu*Z_fault_bus.*V;
th= angle(V_bus_fault);
V_mag=abs(V_bus_fault);
fprintf('\nMagnitude of Bus voltages (column1) and');
fprintf('their respective angles (column2) \n');
V_bus_final=[V_mag' m*th']
fprintf('Fault current in pu = .4f pu\n',abs(I_fault_pu));
fprintf('Actual value of Fault current in pu = .2f pA\n\n',abs(I_fault));
