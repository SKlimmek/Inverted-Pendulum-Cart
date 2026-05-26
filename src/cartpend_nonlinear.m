function dx = cartpend_nonlinear(x, m, M, l, F)

g = -9.81;
sx = sin(x(3));
cx = cos(x(3));

D = m*l*l*(M+m*(1-cx^2));

dx(1,1) = x(2);
dx(2,1) = (1/D)*(-m^2*l^2*g*cx*sx + m*l^2*(m*l*x(4)^2*sx)) + m*l^2*(1/D)*F;
dx(3,1) = x(4);
dx(4,1) = (1/D)*((m+M)*m*g*l*sx - m*l*cx*sx*x(3)^2) - m*l*cx*(1/D)*F;


% 
% dx(1,1) = x(2);
% dx(2,1) = (m*l*x(4)*sin(x(3)) - m*g*sin(x(3))*cos(x(3)) + F)/(M+m*(1+cos(x(3))^2));
% dx(3,1) = x(4);
% dx(4,1) = ((M+m)*g*sin(x(3)) - m*l*x(4)^2*sin(x(3))*cos(x(3)) + F*cos(x(3)))/((M+m)*l + m*l*cos(x(3))^2);

end