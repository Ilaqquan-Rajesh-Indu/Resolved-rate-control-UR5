function pose = pose_to_angle(theta)
%UNTITLED9 Summary of this function goes here
%   Detailed explanation goes here
arguments (Input)
    theta (6,1)
end

arguments (Output)
    pose (4,4)
end

jacobian = manip_jacobian([0 0 0 0 0 0]);
xi1 = jacobian(1:6,1); g1 = EXPCR(xi1,theta(1));
xi2 = jacobian(1:6,2); g2 = EXPCR(xi2,theta(2));
xi3 = jacobian(1:6,3); g3 = EXPCR(xi3,theta(3));
xi4 = jacobian(1:6,4); g4 = EXPCR(xi4,theta(4));
xi5 = jacobian(1:6,5); g5 = EXPCR(xi5,theta(5));
xi6 = jacobian(1:6,6); g6 = EXPCR(xi6,theta(6));

pose = g1*g2*g3*g4*g5*g6;

end