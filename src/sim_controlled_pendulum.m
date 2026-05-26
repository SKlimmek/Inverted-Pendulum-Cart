%Parameter
m = 1;
M = 5;
l = 4;
g = -10;

%Pendulum up (s=1)
s = 1; 

%Matrices
A = [0        1            0           0;
     0       -1/M        -m*g/M         0;
     0        0            0           1;
     0     -s/(M*l)  -s*(m+M)*g/(M*l)  0];


B = [0; 1/M; 0; s/(M*l)];


%eig(A) sollte einen positiven haben, weil nicht stabil

%check controlability
controlable_matrix = [B, A*B, A^2*B, A^3*B];
if rank(controlable_matrix) < size(A,1)
    error('System nicht kontrollierbar')
end


%Placing Poles
P = [-1.1 -1.2 -1.3 -1.4];
K = place(A,B,P);

Ak = A - B*K;
if (real(eig(Ak))<0)
    %Alle Eigenwerte < 0
else
    error('Ein Eigenwert immernoch > 0')
end


%Initialize simulation
tspan = 0:0.1:10;
x0 = [-3, 0, pi+0.2, 0];

%Solve system
[t, x] = ode45(@(t,x) cartpend_nonlinear(x, m, M, l, -K*(x-[1; 0; pi; 0])), tspan, x0);

%Plot
fig = figure;
ax = axes(fig, 'XLim', [-10 10], 'YLim', [-5 10]);
grid on
for i=1:length(tspan)
    drawcartpend(ax, x(i,:), l);
end

