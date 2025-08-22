global key % calls for the usage of the keyboard

InitKeyboard(); % initialices the keyboard for use.

dis = 20; % A distance that starts off the continous distance reader for the robot
touch = 0; % Initialized to 0 because the touch sensor returns 0 or 1 based on touch or not.

checkColor = 0; % Initialized to 0 as the Color Code function returns color feedback as 0 - 7.
count = 0; % A counter just in case the robot gets stuck in the part of the code that handles
            %   the turns based on what the distance sensor sees.

guni.SetColorMode(2, 3); % Sets the color mode to get colors fromt he Color code function.

while 1 %infinite loop
    
    % makes sure that the loop used in the remote control part is always
    % set to 1 before getting to that part.
    loop = 1; 
    dis = guni.UltrasonicDist(1);
    touch = guni.TouchPressed(4);
    checkColor = guni.ColorCode(2);
    % The three variables above continously get data that powers the whole
    % code.
    
    % These two lines below move the motors at different speeds so that the
    % robot is always touching the left wall.
    guni.MoveMotor('D', -35);
    guni.MoveMotor('A', -36);
    
    if(dis > 40) % Turns only if the distance seen is greater than 40
        guni.StopAllMotors('Coast');
        
        % Allows the robot to advance a bit before turning.
        for inchForward = 150.0: -2.0: 0.0
            guni.MoveMotor('AD', -20);
         
        end 
        
        guni.StopAllMotors('Coast');
        
        guni.MoveMotorAngleRel('D', 25, 300, 'Coast');
        guni.WaitForMotor('D');
        
        % The for loop makes the bot speed up ahead so that the sensor
        % doesnt update in the same location as it beforehand.
        for moveForward = 500.0: -2.0: 0.0
            guni.MoveMotor('AD', -30);
         
        end 
        
        % This count keeps track of how many times the if loop has iterated
        % through to break it downbelow just in case the robot got stuck 
        count = count + 1;
        %disp(count);
        
        if(count > 5)
           guni.StopAllMotors('Brake');
            
            for test = 250.0: -2.0: 0.0 
                guni.MoveMotor('AD', 20);
            end
            
            guni.MoveMotorAngleRel('A', 25, 360);
            guni.WaitForMotor('A')
            
        end 
        
    end
    
    % Sets the count to 0 so the code beforehand does not break.
    
    count = 0;
    
    %aa = guni.UltrasonicDist(1);
    %touch = guni.TouchPressed(4);
    
    % Will make the robot turn right if the touch sensor returns a 1
    if(touch == 1)
        guni.StopAllMotors('Brake');
           
        % Tells to robot to back up a bit to leave some space to make a
        % turn
        for backUp = 250.0: -2.0: 0.0 
            guni.MoveMotor('AD', 15);
        end
        
        guni.StopAllMotors('Coast');
        guni.WaitForMotor('AD');
        
        guni.MoveMotorAngleRel('D', 30, -360);
        guni.WaitForMotor('D');
       
    end 
    
    % Tells the robot to stop if it senses the color red underneath
    if(checkColor == 5)
        
        guni.StopAllMotors('Coast');
        pause(1.5);

        for dis = 190.0: -2.0: 0.0
            
            guni.MoveMotor('AD', -25);
        
        end 
    end
    
    % The following if statement detects whether the color sensor has
    % dected the color green or blue. If blue ro green are detected the
    % robot will switch to manual from automatic. After the pick up/drop
    % off has been completed pressing the letter Q will make the robot go
    % back to automatic mode.
    if(checkColor == 3 || checkColor == 2)
      guni.StopAllMotors('Brake');
      
      % This while loop makes sure that the commands send by the keyboard
      % are constant.
      while (loop == 1)
          pause(0.1);

          switch key
                case 'uparrow' % moves fowards
                    guni.MoveMotor('AD', -50);
                    
                case 'downarrow' % moves backwards
                    guni.MoveMotor('AD', 50);
                    
                case 'leftarrow' % turns robot to the left
                    guni.MoveMotorAngleRel('A', 25, 360, 'Coast');
                    
                case 'rightarrow' % turns robot to the right
                    guni.MoveMotorAngleRel('A', 25, -360, 'Coast');
                    
                case 'w' % opens the claw
                    guni.MoveMotor('B', 25);
                    
                case 's' % closes the claw
                    guni.MoveMotor('B', -25);
                    
                case 0 % makes sure that the robot stops while nothing is being pressed
                    guni.StopAllMotors('Coast');
                    checkColor = guni.ColorCode(2);
                    
                case 'q' % stops the loop once the letter q is pressed
                    loop = 2;
                    
          end 
      end
   end
end  