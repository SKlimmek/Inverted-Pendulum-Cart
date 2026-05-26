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

%get K matrix with LQR
Q = [1  0  0   0;
     0  1  0   0; 
     0  0  10  0;
     0  0  0  100];

R = 0.001;

K = lqr(A, B, Q, R);


%Initialize simulation
tspan = 0:0.1:10;
x0 = [-4.5, 0, pi+0.2, 0.1];

%Solve system
[t, x] = ode45(@(t,x) cartpend_nonlinear(x, m, M, l, -K*(x-[0; 0; pi; 0])), tspan, x0);

%Plot
fig = figure;
ax = axes(fig, 'XLim', [-10 10], 'YLim', [-5 10]);
grid on
for i=1:length(tspan)
    drawcartpend(ax, x(i,:), l);
end

