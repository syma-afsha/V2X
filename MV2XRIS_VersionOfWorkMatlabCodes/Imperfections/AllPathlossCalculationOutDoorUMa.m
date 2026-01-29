function [PT_PR_Pathloss,PT_ST_Pathloss,PT_SR_Pathloss,...
    ST_PR_Pathloss,ST_SR_Pathloss,PT_PR_NLOS_or_LOS,...
    PT_ST_NLOS_or_LOS,PT_SR_NLOS_or_LOS,ST_PR_NLOS_or_LOS,...
    ST_SR_NLOS_or_LOS]=AllPathlossCalculationOutDoorUMa(Height_BS,Height_st,...
    Height_ut,carrier_frreq,ST_SR_distances_m,PT_ST_distances_m,PT_PR_distances_m,...
    ST_PR_distances_m,PT_SR_distances_m,ST_SR_2D_distances_m,...
    PT_ST_2D_distances_m,PT_PR_2D_distances_m,ST_PR_2D_distances_m,...
    PT_SR_2D_distances_m,Gr_use,Gt_use)

antenna_gain_cal = Gr_use + Gt_use;
thermal_noise = 91;
%% PT to PR Pathloss caculation 
[a_num,b_num]=size(PT_PR_distances_m);

for count_A = 1:a_num
    for count_B = 1:b_num
        [PT_PR_Pathloss1,PT_PR_NLOS_or_LOS1] = PathlossCalculationOutDoorUMa(Height_BS,Height_ut,carrier_frreq,...
            PT_PR_2D_distances_m(count_A,count_B),PT_PR_distances_m(count_A,count_B));

        PT_PR_Pathloss(count_A,count_B) = PT_PR_Pathloss1 - antenna_gain_cal;
        PT_PR_NLOS_or_LOS(count_A,count_B) = PT_PR_NLOS_or_LOS1;
    end
end

%% PT to ST Pathloss caculation 
[a_num,b_num]=size(PT_ST_distances_m);

for count_A = 1:a_num
    for count_B = 1:b_num
        [PT_ST_Pathloss1,PT_ST_NLOS_or_LOS1] = PathlossCalculationOutDoorUMa(Height_BS,Height_st,carrier_frreq,...
            PT_ST_2D_distances_m(count_A,count_B),PT_ST_distances_m(count_A,count_B));

        PT_ST_Pathloss(count_A,count_B) = PT_ST_Pathloss1 - antenna_gain_cal;
        PT_ST_NLOS_or_LOS(count_A,count_B) = PT_ST_NLOS_or_LOS1;
    end
end

%% PT to SR Pathloss caculation 
[a_num,b_num]=size(PT_SR_distances_m);

for count_A = 1:a_num
    for count_B = 1:b_num
        [PT_SR_Pathloss1,PT_SR_NLOS_or_LOS1] = PathlossCalculationOutDoorUMa(Height_BS+0.01,Height_BS,carrier_frreq,...
            PT_SR_2D_distances_m(count_A,count_B),PT_SR_distances_m(count_A,count_B));

        PT_SR_Pathloss(count_A,count_B) = PT_SR_Pathloss1 - antenna_gain_cal + thermal_noise;
        PT_SR_NLOS_or_LOS(count_A,count_B) = PT_SR_NLOS_or_LOS1;
    end
end

%% ST to PR Pathloss caculation 
[a_num,b_num]=size(ST_PR_distances_m);

for count_A = 1:a_num
    for count_B = 1:b_num
        [ST_PR_Pathloss1,ST_PR_NLOS_or_LOS1] = PathlossCalculationOutDoorUMa(Height_st,Height_ut,carrier_frreq,...
            ST_PR_2D_distances_m(count_A,count_B),ST_PR_distances_m(count_A,count_B));

        ST_PR_Pathloss(count_A,count_B) = ST_PR_Pathloss1 - antenna_gain_cal;
        ST_PR_NLOS_or_LOS(count_A,count_B) = ST_PR_NLOS_or_LOS1;
    end
end

%% ST to SR Pathloss caculation 
[a_num,b_num]=size(ST_SR_distances_m);

for count_A = 1:a_num
    for count_B = 1:b_num
        [ST_SR_Pathloss1,ST_SR_NLOS_or_LOS1] = PathlossCalculationOutDoorUMa(Height_BS+0.01,Height_st,carrier_frreq,...
            ST_SR_2D_distances_m(count_A,count_B),ST_SR_distances_m(count_A,count_B));

        ST_SR_Pathloss(count_A,count_B) = ST_SR_Pathloss1 - antenna_gain_cal;
        ST_SR_NLOS_or_LOS(count_A,count_B) = ST_SR_NLOS_or_LOS1;
    end
end


