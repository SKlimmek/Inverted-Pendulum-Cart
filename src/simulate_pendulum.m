

m = 1;
M = 2;
l = 5;

tspan = 0:0.1:10;

x0 = [0, 0, pi-.2, 0];

[t, x] = ode45(@(t,x) cartpend_nonlinear(x, m, M, l, 0), tspan, x0);


fig = figure;
ax = axes(fig, 'XLim', [-10 10], 'YLim', [-5 10]);
for i=1:length(tspan)
    drawcartpend(ax, x(i,:), l);
end

