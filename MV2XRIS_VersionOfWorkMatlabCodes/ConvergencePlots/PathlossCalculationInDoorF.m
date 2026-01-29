function[Pathloss_value,NLOS_or_LOS]=PathlossCalculationInDoorF(Height_BS,Height_ut,carrier_frreq,...
    twoD_distance,threeD_distance)


%% Line of sight pathloss
if twoD_distance <= 1

    Pathloss_value = 31.84 + 21.50*log10(threeD_distance) + 19*log10(carrier_frreq/(10^9));% - db(lognrnd(1,db2mag(4)));% 0;%
    NLOS_or_LOS = 1;

elseif twoD_distance >= 10 && twoD_distance <=  (5*10^3)

    PL_LOS = 31.84 + 21.50*log10(threeD_distance) + 19*log10(carrier_frreq/(10^9)) - db(lognrnd(1,db2mag(4)));
    %% Non-line of sight pathloss

    PL_NLOS = 33.63 + 21.9*log10(threeD_distance) + 20*log10(carrier_frreq/(10^9)) - db(lognrnd(1,db2mag(4)));

    [Pathloss_value,index_acquired]= max([PL_LOS PL_NLOS]);

    if index_acquired == 1
        NLOS_or_LOS = 1; % line-of-sight
    else
        NLOS_or_LOS = 0; % none line-of-sight
    end
end






