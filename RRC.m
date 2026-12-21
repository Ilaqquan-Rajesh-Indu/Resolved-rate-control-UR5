function angle_speed  = RRC(k,target_angles,current_angles)
%UNTITLED8 Summary of this function goes here
%   Detailed explanation goes here
arguments (Input)
    k 
    target_angles (6,1)
    current_angles (6,1)
end

arguments (Output)
    angle_speed (6,1)
end

jacobian = manip_jacobian(current_angles);
target_pose = pose_to_angle(target_angles);
current_pose = pose_to_angle(current_angles);


error = logm(current_pose*(target_pose)^-1);
w_cap = error(1:3,1:3);
w = [w_cap(3,2) w_cap(1,3) w_cap(2,1)]';
v = error(1:3,4);

error_xi = [v;w];

angle_speed = -k*inv(jacobian)*(error_xi);

end