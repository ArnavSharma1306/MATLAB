%% IEEE 9-Bus (WSCC) Newton-Raphson Load Flow
% Bus 1 = Slack, Buses 2,3 = PV (generator), Buses 4-9 = PQ (load/junction)
% Base MVA = 100

clear; clc;
baseMVA = 100;
nbus = 9;

%% Line data: [from, to, R(pu), X(pu), B_total(pu)]
linedata = [
    1 4 0.0    0.0576 0.0;
    2 7 0.0    0.0625 0.0;
    3 9 0.0    0.0586 0.0;
    4 5 0.0100 0.0850 0.176;
    4 6 0.0170 0.0920 0.158;
    5 7 0.0320 0.1610 0.306;
    6 9 0.0390 0.1700 0.358;
    7 8 0.0085 0.0720 0.149;
    8 9 0.0119 0.1008 0.209
];

%% Build Ybus
Ybus = zeros(nbus,nbus);
for k = 1:size(linedata,1)
    f = linedata(k,1); t = linedata(k,2);
    z = linedata(k,3) + 1i*linedata(k,4);
    y = 1/z;
    b = 1i*linedata(k,5)/2;
    Ybus(f,f) = Ybus(f,f) + y + b;
    Ybus(t,t) = Ybus(t,t) + y + b;
    Ybus(f,t) = Ybus(f,t) - y;
    Ybus(t,f) = Ybus(t,f) - y;
end
G = real(Ybus); B = imag(Ybus);

%% Bus data
% type: 1 = slack, 2 = PV, 3 = PQ
bustype = [1 2 2 3 3 3 3 3 3];
Vmag    = [1.04 1.025 1.025 1 1 1 1 1 1];   % flat start for PQ buses
theta   = zeros(1,nbus);

Pgen = zeros(1,nbus); Pgen(2)=1.63; Pgen(3)=0.85;
Pload = zeros(1,nbus); Pload(5)=1.25; Pload(6)=0.90; Pload(8)=1.00;
Qload = zeros(1,nbus); Qload(5)=0.50; Qload(6)=0.30; Qload(8)=0.35;

Pspec = Pgen - Pload;
Qspec = -Qload;

pv = find(bustype==2);
pq = find(bustype==3);
nonslack = find(bustype~=1);

tol = 1e-6;
maxit = 20;

for iter = 1:maxit
    % Calculate P, Q injections
    P = zeros(1,nbus); Q = zeros(1,nbus);
    for i = 1:nbus
        for kk = 1:nbus
            ang = theta(i)-theta(kk);
            P(i) = P(i) + Vmag(i)*Vmag(kk)*(G(i,kk)*cos(ang)+B(i,kk)*sin(ang));
            Q(i) = Q(i) + Vmag(i)*Vmag(kk)*(G(i,kk)*sin(ang)-B(i,kk)*cos(ang));
        end
    end

    dP = Pspec(nonslack) - P(nonslack);
    dQ = Qspec(pq) - Q(pq);
    mismatch = [dP'; dQ'];

    if max(abs(mismatch)) < tol
        fprintf('Converged in %d iterations\n', iter-1);
        break;
    end

    % Jacobian (analytical, standard power flow formulation)
    n = length(nonslack); m = length(pq);
    J = zeros(n+m, n+m);

    % J1 = dP/dtheta, J2 = dP/dV, J3 = dQ/dtheta, J4 = dQ/dV
    for a = 1:n
        i = nonslack(a);
        for b = 1:n
            j = nonslack(b);
            if i==j
                J(a,b) = -Q(i) - B(i,i)*Vmag(i)^2;
            else
                ang = theta(i)-theta(j);
                J(a,b) = Vmag(i)*Vmag(j)*(G(i,j)*sin(ang)-B(i,j)*cos(ang));
            end
        end
        for b = 1:m
            j = pq(b);
            if i==j
                J(a,n+b) = P(i)/Vmag(i) + G(i,i)*Vmag(i);
            else
                ang = theta(i)-theta(j);
                J(a,n+b) = Vmag(i)*(G(i,j)*cos(ang)+B(i,j)*sin(ang));
            end
        end
    end
    for a = 1:m
        i = pq(a);
        for b = 1:n
            j = nonslack(b);
            if i==j
                J(n+a,b) = P(i) - G(i,i)*Vmag(i)^2;
            else
                ang = theta(i)-theta(j);
                J(n+a,b) = -Vmag(i)*Vmag(j)*(G(i,j)*cos(ang)+B(i,j)*sin(ang));
            end
        end
        for b = 1:m
            j = pq(b);
            if i==j
                J(n+a,n+b) = Q(i)/Vmag(i) - B(i,i)*Vmag(i);
            else
                ang = theta(i)-theta(j);
                J(n+a,n+b) = Vmag(i)*(G(i,j)*sin(ang)-B(i,j)*cos(ang));
            end
        end
    end

    dx = J\mismatch;
    theta(nonslack) = theta(nonslack) + dx(1:n)';
    Vmag(pq) = Vmag(pq) + dx(n+1:end)';
end

%% Results
fprintf('\nBus | Vmag(pu) | Angle(deg)\n');
for i = 1:nbus
    fprintf('%3d | %7.4f  | %8.3f\n', i, Vmag(i), rad2deg(theta(i)));
end

Pslack = 0; Qslack = 0;
for kk = 1:nbus
    ang = theta(1)-theta(kk);
    Pslack = Pslack + Vmag(1)*Vmag(kk)*(G(1,kk)*cos(ang)+B(1,kk)*sin(ang));
    Qslack = Qslack + Vmag(1)*Vmag(kk)*(G(1,kk)*sin(ang)-B(1,kk)*cos(ang));
end
fprintf('\nSlack bus P = %.2f MW, Q = %.2f MVAr\n', Pslack*baseMVA, Qslack*baseMVA);