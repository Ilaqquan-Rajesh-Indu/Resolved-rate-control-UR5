function output = manip_jacobian(joint_angles)
%UNTITLED5 Summary of this function goes here
%   Detailed explanation goes here
arguments (Input)
    joint_angles (6,1)
end

l1 = 0.0892;
l2 = 0.1093;
l3 = 0.425;
l4 = 0.392;
l5 = 0.09475;

theta1 = joint_angles(1);
theta2 = joint_angles(2);
theta3 = joint_angles(3);
theta4 = joint_angles(4);
theta5 = joint_angles(5);
theta6 = joint_angles(6);


R0 = eye(3);
R1 = [cos(theta1) -sin(theta1) 0; sin(theta1) cos(theta1) 0; 0 0 1];
p1 = [0 0 0]';
R2 = [cos(theta2) 0 sin(theta2); 0 1 0; -sin(theta2) 0 cos(theta2)];
p2 = [-l1*sin(theta2) 0 l1*(1-cos(theta2))]';
R3 = [cos(theta3) 0 sin(theta3); 0 1 0; -sin(theta3) 0 cos(theta3)];
p3 = [-(l1+l3)*sin(theta3) 0  (l1+l3)*(1-cos(theta3))]';
R4 = [cos(theta4) 0 sin(theta4); 0 1 0; -sin(theta4) 0 cos(theta4)];
p4 = [-(l1 + l3 + l4)*sin(theta4) 0 (l1+ l3 + l4)*(1 - cos(theta4))]';
R5 = [cos(theta5) -sin(theta5) 0; sin(theta5) cos(theta5) 0; 0 0 1];
p5 = [l2*sin(theta5) l2*(1- cos(theta5)) 0]';
R6 = [cos(theta6) 0 sin(theta6); 0 1 0; -sin(theta6) 0 cos(theta6)];
p6 = [-(l1 + l3 + l4 + l5)*sin(theta6) 0 (l1 + l3 + l4 + l5)*(1 - cos(theta6))]';

q1 = [0 0 0]';
q2 = [0 0 l1]';
q3 = [0 l2 l1+l3]';
q4 = [0 0 l1+l3+l4]';
q5 = [0 l2 l1+l3+l4]';
q6 = [0 l2 l1+l3+l4+l5]';

w1 = [0 0 1]';
w2 = [0 1 0]';
w3 = [0 1 0]';
w4 = [0 1 0]';
w5 = [0 0 1]';
w6 = [0 1 0]';

g1 = [R1 p1; 0 0 0 1];
g2 = [R2 p2; 0 0 0 1];
g3 = [R3 p3; 0 0 0 1];
g4 = [R4 p4; 0 0 0 1];
g5 = [R5 p5; 0 0 0 1];
g6 = [R6 p6; 0 0 0 1];
g0 = eye(4);

ga = g1; pa = ga(1:3,4);
gb = g1*g2; pb = gb(1:3,4);
gc = g1*g2*g3; pc = gc(1:3,4);
gd = g1*g2*g3*g4; pd = gd(1:3,4);
ge = g1*g2*g3*g4*g5; pe = ge(1:3,4);
gf = g1*g2*g3*g4*g5*g6; pf = gf(1:3,4);


xi_1 = [0 0 0 0 0 1]';
xi_2 = [-cross((R1*w2),(R1*q2 + pa)) ; (R1*w2)];
xi_3 = [-cross((R1*R2*w3),(R1*R2*q3 + pb)) ; (R1*R2*w3)];
xi_4 = [-cross((R1*R2*R3*w4),(R1*R2*R3*q4 + pc)) ; (R1*R2*R3*w4)];
xi_5 = [-cross((R1*R2*R3*R4*w5),(R1*R2*R3*R4*q5 + pd)) ; (R1*R2*R3*R4*w5)];
xi_6 = [-cross((R1*R2*R3*R4*R5*w6),(R1*R2*R3*R4*R5*q6 + pe)) ; (R1*R2*R3*R4*R5*w6)];

jacobian = [xi_1 xi_2 xi_3 xi_4 xi_5 xi_6];

output = jacobian;
end