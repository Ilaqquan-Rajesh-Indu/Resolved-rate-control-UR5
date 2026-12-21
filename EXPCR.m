function output = EXPCR(xi,theta)
%UNTITLED4 Summary of this function goes here
%   Detailed explanation goes here
arguments (Input)
    xi (6,1) 
    theta 
end

v = [xi(1) xi(2) xi(3)];
w = [xi(4) xi(5) xi(6)];

w_cap = [0 -w(3) w(2); w(3) 0 -w(1); -w(2) w(1) 0];

xi_cap = [w_cap v'; 0 0 0 0];
output = expm(xi_cap*theta);
end