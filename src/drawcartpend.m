function [] = drawcartpend(ax, y, L)

%y = [4, 0, pi/4];
%L = 5;



%Ground
p_Ground = patch(ax, [-10 10], [0 0], 'black');




%Cart
p1_Cart = [y(1)-1.5, 0.25];
p2_Cart = [y(1)-1.5, 1.75];
p3_Cart = [y(1)+1.5, 1.75];
p4_Cart = [y(1)+1.5, 0.25];

X_Cart = [p1_Cart(1), p2_Cart(1), p3_Cart(1), p4_Cart(1)];
Y_Cart = [p1_Cart(2), p2_Cart(2), p3_Cart(2), p4_Cart(2)];

p_Cart = patch(ax, X_Cart, Y_Cart, 'red');




%Roll left
points_left_roll = zeros(2,62);

idx_left = 1;
for i = 0:0.1:2*pi-0.1
    points_left_roll(1, idx_left) = 0.25*cos(i) + y(1) - 1;
    points_left_roll(2, idx_left) = 0.25*sin(i) + 0.25;
    idx_left = idx_left + 1;
end

p_left_roll = patch(ax, points_left_roll(1,:), points_left_roll(2,:), 'white');





%Roll right
points_right_roll = zeros(2,62);

idx_right = 1;
for i = 0:0.1:2*pi-0.1
    points_right_roll(1, idx_right) = 0.25*cos(i) + y(1) + 1;
    points_right_roll(2, idx_right) = 0.25*sin(i) + 0.25;
    idx_right = idx_right +1;
end

p_right_roll = patch(ax, points_right_roll(1,:), points_right_roll(2,:), 'white');





%Rod

p1_rod = [y(1) 1];
p2_rod = p1_rod + [L*cos(y(3)-pi/2) L*sin(y(3)-pi/2)];

X_Rod = [p1_rod(1), p2_rod(1)];
Y_Rod = [p1_rod(2), p2_rod(2)];

p_Rod = patch(ax, X_Rod, Y_Rod, 'black');




%Ball

points_ball = zeros(2,62);

idx_ball = 1;
for i = 0:0.1:2*pi-0.1
    points_ball(1, idx_ball) = 0.5*cos(i) + p2_rod(1);
    points_ball(2, idx_ball) = 0.5*sin(i) + p2_rod(2);
    idx_ball = idx_ball +1;
end

p_ball = patch(ax, points_ball(1,:), points_ball(2,:), 'blue');

pause(0.1)

delete(p_Ground) 
delete(p_Cart)
delete(p_left_roll) 
delete(p_right_roll) 
delete(p_Rod) 
delete(p_ball)

end