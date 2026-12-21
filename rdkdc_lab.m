ur5 = ur5_interface();
current_joints = ur5.get_current_joints();
ur5.activate_pos_control();


disp(ur5.get_current_joints())
disp("The current position is a singularity position, therefore we move to an optimal home position to implement RRC");
ur5.move_joints([0 -pi/2 -7*pi/8 -pi/2 pi/2 0]',40)
pause(40);
disp(det(manip_jacobian(ur5.get_current_joints)))
disp("The determinant of the Jacobian is greater than zero and not negligibly small. We can start RRC from here.")


ur5.activate_vel_control();
disp(RRC(0.1,[0 -pi/2 -pi -pi/2 pi/2 0]',ur5.get_current_joints()));
ur5.move_joints_vel(RRC(0.1,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
pause(2)
disp(RRC(0.1,[0 -pi/2 -pi -pi/2 pi/2 0]',ur5.get_current_joints()));
ur5.move_joints_vel(RRC(-0.4,[0 -pi/2 pi -pi/2 pi/2 0]',ur5.get_current_joints()));
pause(2)
disp(RRC(0.17,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
ur5.move_joints_vel(RRC(0.17,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
pause(2);
disp(RRC(0.23,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
ur5.move_joints_vel(RRC(0.23,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
pause(2);
disp(RRC(0.3,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
ur5.move_joints_vel(RRC(0.3,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
pause(2);
disp(RRC(0.39,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
ur5.move_joints_vel(RRC(0.39,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
pause(2);
disp(RRC(0.7,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
ur5.move_joints_vel(RRC(0.7,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
pause(2);
disp(RRC(2,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
ur5.move_joints_vel(RRC(2,[0 -pi/2 -3*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
pause(2)
disp(RRC(1.4,[0 -pi/2 -7*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
ur5.move_joints_vel(RRC(1.4,[0 -pi/2 -7*pi/8 -pi/2 pi/2 0]',ur5.get_current_joints()));
pause(2)
