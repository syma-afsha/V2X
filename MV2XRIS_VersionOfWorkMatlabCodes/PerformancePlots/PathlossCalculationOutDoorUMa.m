function[Pathloss_value,NLOS_or_LOS]=PathlossCalculationOutDoorUMa(Height_BS,Height_ut,carrier_frreq,...
    twoD_distance,threeD_distance)


%% Line of sight pathloss
if twoD_distance <= 1

    Pathloss_value = 22*log10(threeD_distance) + 20*log10(carrier_frreq/(10^9));% - db(lognrnd(1,db2mag(4)));% 0;% 
    NLOS_or_LOS = 1;

elseif twoD_distance < 10 && twoD_distance > 1

   Pathloss_value = 32.4 + 30*log10(threeD_distance) + 20*log10(carrier_frreq/(10^9)) - db(lognrnd(1,db2mag(7.8)));
   NLOS_or_LOS = 1;

elseif twoD_distance >= 10 && twoD_distance <=  (5*10^3)

    c_speed = 3*10^8;
    height_bar_bs = Height_BS - 1;
    height_bar_ut = Height_ut - 1;

    Distance_BP = (4*height_bar_bs*height_bar_ut*carrier_frreq)/c_speed;

    if twoD_distance >= 10 && twoD_distance <= Distance_BP
        PL_LOS = 28 + 22*log10(threeD_distance) + 20*log10(carrier_frreq/(10^9)) - db(lognrnd(1,db2mag(4)));
    elseif twoD_distance > Distance_BP && twoD_distance <= (5*10^3)
        PL_LOS = 28 + 40*log10(threeD_distance) + 20*log10(carrier_frreq/(10^9))...
            -9*log10((Distance_BP^2)+((Height_BS - Height_ut)^2)) - db(lognrnd(1,db2mag(4)));
    end
    %% Non-line of sight pathloss

    PL_NLOS = 13.54 + 39.08*log10(threeD_distance) + 20*log10(carrier_frreq/(10^9))...
            -(0.6*(Height_ut - 1.5)) - db(lognrnd(1,db2mag(6)));

    [Pathloss_value,index_acquired]= max([PL_LOS PL_NLOS]);

    if index_acquired == 1
        NLOS_or_LOS = 1; % line-of-sight
    else
        NLOS_or_LOS = 0; % none line-of-sight
    end
end






