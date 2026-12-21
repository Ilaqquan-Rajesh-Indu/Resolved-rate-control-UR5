ur5 = ur5_interface();

ur5.get_current_joints();
pause(20)

%Step 1: Get the tip in position for the strike
ur5.move_joints([0 -pi/2 0 -pi 0 0]',20);
pause(20)

%Step 2: Bring the arm to the plane position to strike
ur5.move_joints([0 -pi 0 -pi 0 0]',20);
pause(20);

%Step 3: Make the tip swivel a full circle to push the object
ur5.move_joints([0 -pi 0 pi 0 0]',40);
pause(20);