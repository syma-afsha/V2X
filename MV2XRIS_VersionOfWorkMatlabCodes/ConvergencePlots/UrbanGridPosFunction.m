function [posv_x_MV,posv_y_MV,posv_z_MV,...
    posbs_x,posbs_y,posbs_z,postg_x,postg_y,postg_z]=UrbanGridPosFunction(...
    NumberVehicles,NumberTags,BS_height,buildn_height,vehicle_height,Vantenna_height)

%% ------------------------------------------------------------------------
%% ------------------------------------------------------------------------

%% Create storage variables for device locations 
% Vehicle co-ordinates
posv_x_MV=zeros(NumberVehicles,1);
posv_y_MV=zeros(NumberVehicles,1);
posv_z_MV=zeros(NumberVehicles,1);

% base station co-ordinates
posbs_x = zeros(1,1);
posbs_y = zeros(1,1);
posbs_z = zeros(1,1);

% backscatter tag positioning
postg_x = zeros(NumberTags,1);
postg_y = zeros(NumberTags,1);
postg_z = zeros(NumberTags,1);


%% --------------------------------------------------------------------
%% Grid generation parameters
% STANDARDIZED GRIND PARAMETERS
L_lane = 3.5;
L_sidewalk = 3;
L_grid_x = 250;
L_grid_y = 433;
L_blksw_x = L_grid_x - L_lane*4;        % With sidewalk
L_blksw_y = L_grid_y - L_lane*4;        % With sidewalk
L_blk_x = L_blksw_x - L_sidewalk*2;    % No sidewalk (only the green part)
L_blk_y = L_blksw_y - L_sidewalk*2;    % No sidewalk (only the green part)


%% Generating the nine blocks in the standard grid 
% THE NINE BLOCKS (BUILDINGS, STRUCTURES, ETC) SHOWN IN THE STANDARD DIAGRAM
% Obtain the positions of 9 blocks
for k=1:9
    posb_x(k,:) = [(L_lane*2+L_sidewalk)*(1+2*mod(k-1,3))+L_blk_x*mod(k-1,3) (L_lane*2+L_sidewalk)*(1+2*mod(k-1,3))+L_blk_x*(mod(k-1,3)+1)];
    posb_y(k,:) = [(L_lane*2+L_sidewalk)*(1+2*floor((k-1)/3))+L_blk_y*floor((k-1)/3) (L_lane*2+L_sidewalk)*(1+2*floor((k-1)/3))+L_blk_y*(floor((k-1)/3)+1)];
    x = posb_x(k,:);
    y = posb_y(k,:);
    blk_x(k,:) = x([1 1 2 2 1]);
    blk_y(k,:) = y([1 2 2 1 1]);
end

%% --------------------------------------------------------------------
% Positioning BS randomly on a building within the grid (the 9 blocks)
% 1) Choosing a grid based on the  y and x axis grid number in the 2D grid
% digram provided in the standardization
Grid_choice_y = randi([1,3]);
Grid_choice_x = randi([1,3]);

% 2) Position BS in randomly on top of the building for its x and y axis.
% The z-axis is the buidling pls antenna height
mimimum_pos_x = Grid_choice_x*(2*L_lane +  L_sidewalk) ...
    + (Grid_choice_x-1)*(4*L_lane +  2*L_sidewalk + L_blk_x);

mimimum_pos_y = Grid_choice_y*(2*L_lane +  L_sidewalk) ...
    + (Grid_choice_y-1)*(4*L_lane +  2*L_sidewalk + L_blk_y);

posbs_x = mimimum_pos_x + L_blk_x*rand(1,1);
posbs_y = mimimum_pos_y + L_blk_y*rand(1,1);
posbs_z = buildn_height + BS_height;
%% --------------------------------------------------------------------
% Now we focus on devloping the tag positions. The tags are located on the
% sides of the building adjacent to or on the BS allocated building 
% (note building is the same as grid)
for countertg = 1:NumberTags

    if Grid_choice_x == 1 && Grid_choice_y == 1

        Grid_choice_tag_x = randi([1,2]); % choose either the same building or the nearest building on the x-axis
        Grid_choice_tag_y = randi([1,2]); % choose either the same building or the nearest building on the x-axis

        mimimum_pos_tag_x = Grid_choice_tag_x*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_x-1)*(4*L_lane +  2*L_sidewalk + L_blk_x);

        mimimum_pos_tag_y = Grid_choice_tag_y*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_y-1)*(4*L_lane +  2*L_sidewalk + L_blk_y);

        postg_x(countertg,1) = mimimum_pos_tag_x + L_blk_x*rand(1,1);
        postg_y(countertg,1) = mimimum_pos_tag_y + L_blk_y*rand(1,1);

    elseif Grid_choice_x == 1 && Grid_choice_y == 2

        Grid_choice_tag_x = randi([1,2]); % choose either the same building or the nearest building on the x-axis
        Grid_choice_tag_y = randi([1,3]); % choose either the same building or the nearest building on the x-axis

        mimimum_pos_tag_x = Grid_choice_tag_x*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_x-1)*(4*L_lane +  2*L_sidewalk + L_blk_x);

        mimimum_pos_tag_y = Grid_choice_tag_y*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_y-1)*(4*L_lane +  2*L_sidewalk + L_blk_y);

        postg_x(countertg,1) = mimimum_pos_tag_x + L_blk_x*rand(1,1);
        postg_y(countertg,1) = mimimum_pos_tag_y + L_blk_y*rand(1,1);  

    elseif Grid_choice_x == 1 && Grid_choice_y == 3

        Grid_choice_tag_x = randi([1,2]); % choose either the same building or the nearest building on the x-axis
        Grid_choice_tag_y = randi([2,3]); % choose either the same building or the nearest building on the x-axis

        mimimum_pos_tag_x = Grid_choice_tag_x*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_x-1)*(4*L_lane +  2*L_sidewalk + L_blk_x);

        mimimum_pos_tag_y = Grid_choice_tag_y*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_y-1)*(4*L_lane +  2*L_sidewalk + L_blk_y);

        postg_x(countertg,1) = mimimum_pos_tag_x + L_blk_x*rand(1,1);
        postg_y(countertg,1) = mimimum_pos_tag_y + L_blk_y*rand(1,1); 

    elseif Grid_choice_x == 2 && Grid_choice_y == 1

        Grid_choice_tag_x = randi([1,3]); % choose either the same building or the nearest building on the x-axis
        Grid_choice_tag_y = randi([1,2]); % choose either the same building or the nearest building on the x-axis

        mimimum_pos_tag_x = Grid_choice_tag_x*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_x-1)*(4*L_lane +  2*L_sidewalk + L_blk_x);

        mimimum_pos_tag_y = Grid_choice_tag_y*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_y-1)*(4*L_lane +  2*L_sidewalk + L_blk_y);

        postg_x(countertg,1) = mimimum_pos_tag_x + L_blk_x*rand(1,1);
        postg_y(countertg,1) = mimimum_pos_tag_y + L_blk_y*rand(1,1);

    elseif Grid_choice_x == 2 && Grid_choice_y == 2

        Grid_choice_tag_x = randi([1,3]); % choose either the same building or the nearest building on the x-axis
        Grid_choice_tag_y = randi([1,3]); % choose either the same building or the nearest building on the x-axis

        mimimum_pos_tag_x = Grid_choice_tag_x*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_x-1)*(4*L_lane +  2*L_sidewalk + L_blk_x);

        mimimum_pos_tag_y = Grid_choice_tag_y*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_y-1)*(4*L_lane +  2*L_sidewalk + L_blk_y);

        postg_x(countertg,1) = mimimum_pos_tag_x + L_blk_x*rand(1,1);
        postg_y(countertg,1) = mimimum_pos_tag_y + L_blk_y*rand(1,1); 

    elseif Grid_choice_x == 2 && Grid_choice_y == 3

        Grid_choice_tag_x = randi([1,3]); % choose either the same building or the nearest building on the x-axis
        Grid_choice_tag_y = randi([2,3]); % choose either the same building or the nearest building on the x-axis

        mimimum_pos_tag_x = Grid_choice_tag_x*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_x-1)*(4*L_lane +  2*L_sidewalk + L_blk_x);

        mimimum_pos_tag_y = Grid_choice_tag_y*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_y-1)*(4*L_lane +  2*L_sidewalk + L_blk_y);

        postg_x(countertg,1) = mimimum_pos_tag_x + L_blk_x*rand(1,1);
        postg_y(countertg,1) = mimimum_pos_tag_y + L_blk_y*rand(1,1);

    elseif Grid_choice_x == 3 && Grid_choice_y == 1

        Grid_choice_tag_x = randi([2,3]); % choose either the same building or the nearest building on the x-axis
        Grid_choice_tag_y = randi([1,2]); % choose either the same building or the nearest building on the x-axis

        mimimum_pos_tag_x = Grid_choice_tag_x*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_x-1)*(4*L_lane +  2*L_sidewalk + L_blk_x);

        mimimum_pos_tag_y = Grid_choice_tag_y*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_y-1)*(4*L_lane +  2*L_sidewalk + L_blk_y);

        postg_x(countertg,1) = mimimum_pos_tag_x + L_blk_x*rand(1,1);
        postg_y(countertg,1) = mimimum_pos_tag_y + L_blk_y*rand(1,1);

    elseif Grid_choice_x == 3 && Grid_choice_y == 2

        Grid_choice_tag_x = randi([2,3]); % choose either the same building or the nearest building on the x-axis
        Grid_choice_tag_y = randi([1,3]); % choose either the same building or the nearest building on the x-axis

        mimimum_pos_tag_x = Grid_choice_tag_x*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_x-1)*(4*L_lane +  2*L_sidewalk + L_blk_x);

        mimimum_pos_tag_y = Grid_choice_tag_y*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_y-1)*(4*L_lane +  2*L_sidewalk + L_blk_y);

        postg_x(countertg,1) = mimimum_pos_tag_x + L_blk_x*rand(1,1);
        postg_y(countertg,1) = mimimum_pos_tag_y + L_blk_y*rand(1,1);

    elseif Grid_choice_x == 3 && Grid_choice_y == 3

        Grid_choice_tag_x = randi([2,3]); % choose either the same building or the nearest building on the x-axis
        Grid_choice_tag_y = randi([2,3]); % choose either the same building or the nearest building on the x-axis

        mimimum_pos_tag_x = Grid_choice_tag_x*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_x-1)*(4*L_lane +  2*L_sidewalk + L_blk_x);

        mimimum_pos_tag_y = Grid_choice_tag_y*(2*L_lane +  L_sidewalk) ...
            + (Grid_choice_tag_y-1)*(4*L_lane +  2*L_sidewalk + L_blk_y);

        postg_x(countertg,1) = mimimum_pos_tag_x + L_blk_x*rand(1,1);
        postg_y(countertg,1) = mimimum_pos_tag_y + L_blk_y*rand(1,1);

    end

    postg_z(countertg,1) = buildn_height;
end

%% --------------------------------------------------------------------
% The development of the vehicle positions is presented here. The vehciles
% are positioned on the ground level within the car lanes around the BS.
% The height of the vehicle antenna is the vehicle hieght plus the antenna
% height

for counterV = 1:NumberVehicles

        side_sel = randi([1,4]);

        Grid_choice_V_x = randi([1,3]); % choose either the same building or the nearest building on the x-axis
        Grid_choice_V_y = randi([1,3]); % choose either the same building or the nearest building on the x-axis

    if Grid_choice_V_x == 1 && Grid_choice_V_y == 1

        if side_sel == 1 % left side

            posv_x_MV(counterV,1) = (2*L_lane)*rand(1,1);
            posv_y_MV(counterV,1) = ((6*L_lane)+(2*L_sidewalk)+L_blk_y)*rand(1,1);

        elseif side_sel == 2 % right side

            min_x = ((2*L_lane)+L_blk_x+(2*L_sidewalk));
            max_x = ((6*L_lane)+L_blk_x+(2*L_sidewalk));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = ((6*L_lane)+(2*L_sidewalk)+L_blk_y)*rand(1,1);

        elseif side_sel == 3 % top side

            min_y = ((2*L_lane)+L_blk_y+ (2*L_sidewalk));
            max_y = ((6*L_lane)+L_blk_y+(2*L_sidewalk));

            posv_x_MV(counterV,1) = ((6*L_lane)+(2*L_sidewalk)+L_blk_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        else % bottom side

            posv_x_MV(counterV,1) = ((6*L_lane)+(2*L_sidewalk)+L_blk_x)*rand(1,1);
            posv_y_MV(counterV,1) = (2*L_lane)*rand(1,1);

        end

    elseif Grid_choice_V_x == 1 && Grid_choice_V_y == 2

        if side_sel == 1 % left side

            min_y = ((2*L_lane)+(2*L_sidewalk)+L_blk_y);
            max_y = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_y));

            posv_x_MV(counterV,1) = (2*L_lane)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 2 % right side

            min_y = ((2*L_lane)+(2*L_sidewalk)+L_blk_y);
            max_y = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_y));

            min_x = ((2*L_lane)+L_blk_x+(2*L_sidewalk));
            max_x = ((6*L_lane)+L_blk_x+(2*L_sidewalk));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 3 % top side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = min_y + (4*L_lane);            

            posv_x_MV(counterV,1) = ((6*L_lane)+(2*L_sidewalk)+L_blk_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        else % bottom side

            min_y = ((2*L_lane)+(2*L_sidewalk)+(L_blk_y));
            max_y = min_y + (4*L_lane);

            posv_x_MV(counterV,1) = ((6*L_lane)+(2*L_sidewalk)+L_blk_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        end

    elseif Grid_choice_V_x == 1 && Grid_choice_V_y == 3

        if side_sel == 1 % left side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_y));

            posv_x_MV(counterV,1) = (2*L_lane)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 2 % right side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_y));

            min_x = ((2*L_lane)+L_blk_x+(2*L_sidewalk));
            max_x = ((6*L_lane)+L_blk_x+(2*L_sidewalk));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 3 % top side

            min_y = ((10*L_lane)+(6*L_sidewalk)+(3*L_blk_y));
            max_y = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_y));           

            posv_x_MV(counterV,1) = ((6*L_lane)+(2*L_sidewalk)+L_blk_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        else % bottom side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_y));

            posv_x_MV(counterV,1) = ((6*L_lane)+(2*L_sidewalk)+L_blk_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        end

    elseif Grid_choice_V_x == 2 && Grid_choice_V_y == 1

        if side_sel == 1 % left side

            min_y = ((2*L_lane)+L_blk_y+ (2*L_sidewalk));
            max_y = ((10*L_lane)+(2*L_blk_y)+(4*L_sidewalk));

            min_x = ((2*L_lane)+(1*L_blk_y)+ (2*L_sidewalk));
            max_x = ((6*L_lane)+(1*L_blk_y)+(2*L_sidewalk));

            posv_x_MV(counterV,1) = min_x + (min_x - max_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        elseif side_sel == 2 % right side

            min_y = ((2*L_lane)+L_blk_y+ (2*L_sidewalk));
            max_y = ((10*L_lane)+(2*L_blk_y)+(4*L_sidewalk));

            min_x = ((6*L_lane)+(2*L_blk_y)+ (4*L_sidewalk));
            max_x = ((10*L_lane)+(2*L_blk_y)+(4*L_sidewalk));

            posv_x_MV(counterV,1) = min_x + (min_x - max_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        elseif side_sel == 3 % top side

            min_y = ((2*L_lane)+L_blk_y+ (2*L_sidewalk));
            max_y = ((6*L_lane)+L_blk_y+(2*L_sidewalk));

            min_x = ((2*L_lane)+L_blk_y+ (L_sidewalk));
            max_x = ((10*L_lane)+(2*L_blk_y)+(4*L_sidewalk));

            posv_x_MV(counterV,1) = min_x + (min_x - max_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        else % bottom side

            min_x = ((2*L_lane)+L_blk_y+ (L_sidewalk));
            max_x = ((10*L_lane)+(2*L_blk_y)+(4*L_sidewalk));

            posv_x_MV(counterV,1) = min_x + (min_x - max_x)*rand(1,1);
            posv_y_MV(counterV,1) = (2*L_lane)*rand(1,1);

        end

    elseif Grid_choice_V_x == 2 && Grid_choice_V_y == 2

        if side_sel == 1 % left side

            min_y = ((2*L_lane)+(2*L_sidewalk)+L_blk_y);
            max_y = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_y));

            min_x = ((2*L_lane)+(1*L_blk_x)+(2*L_sidewalk));
            max_x = ((6*L_lane)+(1*L_blk_x)+(2*L_sidewalk));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 2 % right side

            min_y = ((2*L_lane)+(2*L_sidewalk)+L_blk_y);
            max_y = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_y));

            min_x = ((6*L_lane)+(2*L_blk_x)+(4*L_sidewalk));
            max_x = ((10*L_lane)+(2*L_blk_x)+(4*L_sidewalk));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 3 % top side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = min_y + (4*L_lane);            

            min_x = ((2*L_lane)+(2*L_sidewalk)+(1*L_blk_x));
            max_x = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_x));

            posv_x_MV(counterV,1) = min_x + (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        else % bottom side

            min_y = ((2*L_lane)+(2*L_sidewalk)+(L_blk_y));
            max_y = min_y + (4*L_lane);

            min_x = ((2*L_lane)+(2*L_sidewalk)+(1*L_blk_x));
            max_x = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_x));

            posv_x_MV(counterV,1) = min_x + (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        end

    elseif Grid_choice_V_x == 2 && Grid_choice_V_y == 3

        if side_sel == 1 % left side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_y));

            min_x = ((2*L_lane)+(1*L_sidewalk)+(1*L_blk_x));
            max_x = ((6*L_lane)+(1*L_sidewalk)+(1*L_blk_x));

            posv_x_MV(counterV,1) = min_x + (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 2 % right side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_y));

            min_x = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_x));
            max_x = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_x));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 3 % top side

            min_y = ((10*L_lane)+(6*L_sidewalk)+(3*L_blk_y));
            max_y = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_y));
            
            min_x = ((2*L_lane)+(2*L_sidewalk)+(L_blk_x));
            max_x = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_x));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        else % bottom side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            
            min_x = ((2*L_lane)+(2*L_sidewalk)+(L_blk_x));
            max_x = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_x));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        end
         
    elseif Grid_choice_V_x == 3 && Grid_choice_V_y == 1
        
        if side_sel == 1 % left side

            min_x = ((6*L_lane)+(2*L_blk_x)+(4*L_sidewalk));
            max_x = ((10*L_lane)+(2*L_blk_x)+(4*L_sidewalk));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = ((6*L_lane)+(2*L_sidewalk)+L_blk_y)*rand(1,1);

        elseif side_sel == 2 % right side

            min_x = ((10*L_lane)+(3*L_blk_x)+(6*L_sidewalk));
            max_x = ((12*L_lane)+(3*L_blk_x)+(6*L_sidewalk));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = ((6*L_lane)+(2*L_sidewalk)+L_blk_y)*rand(1,1);

        elseif side_sel == 3 % top side

            min_y = ((2*L_lane)+L_blk_y+ (2*L_sidewalk));
            max_y = ((6*L_lane)+L_blk_y+(2*L_sidewalk));

            min_x = ((6*L_lane)+(2*L_blk_x)+(4*L_sidewalk));
            max_x = ((12*L_lane)+(3*L_blk_x)+(6*L_sidewalk));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        else % bottom side

            min_x = ((6*L_lane)+(2*L_blk_x)+(4*L_sidewalk));
            max_x = ((12*L_lane)+(3*L_blk_x)+(6*L_sidewalk));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = (2*L_lane)*rand(1,1);

        end

    elseif Grid_choice_V_x == 3 && Grid_choice_V_y == 2

        if side_sel == 1 % left side

            min_y = ((2*L_lane)+(2*L_sidewalk)+L_blk_y);
            max_y = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_y));

            min_x = ((6*L_lane)+(2*L_blk_x)+(2*L_sidewalk));
            max_x = ((10*L_lane)+(2*L_blk_x)+(2*L_sidewalk));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 2 % right side

            min_y = ((2*L_lane)+(2*L_sidewalk)+L_blk_y);
            max_y = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_y));

            min_x = ((10*L_lane)+(3*L_blk_x)+(6*L_sidewalk));
            max_x = ((12*L_lane)+(3*L_blk_x)+(6*L_sidewalk));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 3 % top side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = min_y + (4*L_lane);            

            min_x = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_x));
            max_x = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_x));

            posv_x_MV(counterV,1) = min_x + (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        else % bottom side

            min_y = ((2*L_lane)+(2*L_sidewalk)+(L_blk_y));
            max_y = min_y + (4*L_lane);

            min_x = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_x));
            max_x = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_x));

            posv_x_MV(counterV,1) = min_x + (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        end

    elseif Grid_choice_V_x == 3 && Grid_choice_V_y == 3

        if side_sel == 1 % left side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_y));

            min_x = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_x));
            max_x = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_x));

            posv_x_MV(counterV,1) = min_x + (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 2 % right side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_y));

            min_x = ((10*L_lane)+(6*L_sidewalk)+(3*L_blk_x));
            max_x = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_x));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y + (max_y - min_y)*rand(1,1);

        elseif side_sel == 3 % top side

            min_y = ((10*L_lane)+(6*L_sidewalk)+(3*L_blk_y));
            max_y = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_y));
            
            min_x = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_x));
            max_x = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_x));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        else % bottom side

            min_y = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            max_y = ((10*L_lane)+(4*L_sidewalk)+(2*L_blk_y));
            
            min_x = ((6*L_lane)+(4*L_sidewalk)+(2*L_blk_x));
            max_x = ((12*L_lane)+(6*L_sidewalk)+(3*L_blk_x));

            posv_x_MV(counterV,1) = min_x +  (max_x - min_x)*rand(1,1);
            posv_y_MV(counterV,1) = min_y +  (max_y - min_y)*rand(1,1);

        end
        
    end

    posv_z_MV(counterV,1) = vehicle_height+Vantenna_height;

end
%% ------------------------------------------------------------------------
%% ------------------------------------------------------------------------
%% ------------------------------------------------------------------------

% figure;
% hold on;
% plot(posv_x_MV,posv_y_MV,'b^','MarkerSize', 5)
% plot(postg_x,postg_y,'ko','MarkerSize', 5)
% plot(posbs_x,posbs_y,'rs','MarkerSize', 5)
% axis([0 L_grid_x*3 0 L_grid_y*3]);
% pbaspect([L_grid_x*3 L_grid_y*3 1]);
% 
% for k=1:9
%     mapshow(blk_x(k,:),blk_y(k,:),'DisplayType','polygon','LineStyle','-','FaceColor','g');
% end
% 
% 
% plot(posv_x_MV,posv_y_MV,'b^','MarkerSize', 5)
% plot(postg_x,postg_y,'ko','MarkerSize', 5)
% plot(posbs_x,posbs_y,'rs','MarkerSize', 5)
% 
% % line([posv_x(1);posv_x(2)],[posv_y(1);posv_y(2)],'linestyle','-');
% box on;
% % legend('1','2','3','4','5','6','7','8','9',...
% %     'Vehicles','Tags','Base station')
% legend('Vehicles','Tags','Base station')






