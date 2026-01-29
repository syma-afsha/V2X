%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% MODEL-BASED SYMBIOTIC RADIO BACKSCATTER DEVICES DATA GENERATION %%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clear
clc
close all
% This is the main function for the SCRN with varying number of transmit
% powers, energy harvesting constraints, number of primary and secondary
% devices and antenna numbers.
% WIth this code several different plots can be made based on the above
% variations. Hence, depending on the plots wanted, some of the varying
% variables can be made constant.
%%
%% VARYING VARIABLES USED IN SIMULATION
%%
Corr_thresh1 =  0.7; %  [0.2:0.2:0.8 0.99]; %    % MSS PARAMETERS
Prim_trans_ant1 = round(linspace(10,50,5));%  20;%     % Number of primary transmitter antennas [5 10:10:50]
Prim_trans_powr_db1 = 20;% round(linspace(10,40,5));%    % Amount availiable power at the primary transmitter for transmission [-10:10:60]
Prim_trans_powr_W1 = 10.^((Prim_trans_powr_db1-30)./10);
Numb_prim_recievs1 = 20;  % round(linspace(4,20,5));%  % Number of primary receivers within the network  [20:20:100]
Sec_Tag_Numb1 = 40; %  round(linspace(4,20,5));%   % Number of IRS devices within the symbiotic network [4:4:20]
Sec_Tag_Ref_elem1 = 1; % Number of reflective elements on each IRS device [10:10:60]
Sec_Tag_pwr_dB1 = -8;% round(linspace(-10,-2,5));%    % [-20:5:-10]
Sec_Tag_pwr_W1 = 10.^((Sec_Tag_pwr_dB1-30)./10);
%% -------------------------------------------------------------------
%% PRIMARY NETWORK DEVICE ARCHITECTURE DEFINITION
%% -------------------------------------------------------------------
Uni_prim_reciev_ant = 1; % Number of each primary receiver's antennas
Prim_receiv_noise_pwr_dB = -130;
Prim_receiv_noise_pwr_W = 10.^((Prim_receiv_noise_pwr_dB-30)./10);
%% -------------------------------------------------------------------
%% SECONDARY NETWORK DEVICE ARCHITECTURE DEFINITION
%% -------------------------------------------------------------------
Numb_sec_receivs =  1;  % Number of secondary network receivers within the symbiotic network
Uni_sec_receiv_ant = 1; % Number of secodnary receivers antennas
Sec_receiv_noise_pwr_dB = -130;
Sec_receiv_noise_pwr_W = 10.^((Sec_receiv_noise_pwr_dB-30)./10);
%% ENERGy HARVESTING PARAMETERS
Match_Antenna_resistance = 50;
EH_Circuit_load = 10^5;
Idelaity_factor = 1.05;
diode_thermal_voltage = 25.86*(10^-3);
Multi_stage_number = 4;
%% -------------------------------------------------------------------
%% PRIMARY NETWORK TOPOLOGY DEFINITION
%% -------------------------------------------------------------------
Prim_trans_locat_x_axis = 0;        % The geographical location of the primary transmitter in meters
Prim_trans_locat_y_axis = 0;        % The geographical location of the primary transmitter in meters
Prim_trans_locat_z_axis = 10^2;     % Maximum height of the primary transmitter
Prim_reciev_max_radius = 10^2;      % The maximum radial location of the primary receivers from the primary transmitter
Prim_reciev_min_radius = 10^0;      % The maximum radial location of the primary receivers from the primary transmitter
Prim_reciev_max_height = 10^0.5;      % The maximum height of the primary receivers
Prim_reciev_min_height = 10^0;  % The maximum height of the primary receivers
Biulding_height = 22.5;
BaseStation_Height = 2.5;
vehicle_Antenna_Height = 1.5;
vehicle_Height = 0;
BS_to_TagReader_distance = 0.01;
%% -------------------------------------------------------------------
%% SECONDARY NETWORK TOPOLOGY DEFINITION
%% -------------------------------------------------------------------
Sec_Tag_max_radius = 10^2;   % The maximum radial distance of the IRS device from the primary transmitter
Sec_Tag_min_radius = 10^0;   % The minimum distance of the IRS devices from the primary transmitter
Sec_Tag_max_height = 10^1;   % The maximum height of the IRS devices
Sec_Tag_min_height = 10^0;   % The minimum height of the IRS devices
Sec_reader_max_radius = 0.01;  % The maximim radial location of the secondary receiver from the primary transmitter
Sec_reader_min_radius = 0;     % The minimum radial location of the secodary reciever (0 is minimum for co-located case) from primary transmitter (BS, eNB, gNB, etc)
%% -------------------------------------------------------------------
%% CHANNEL CHARATERISTICS DEFINITION
%% -------------------------------------------------------------------
c_use = 3*10^8;
freq_use = 6*10^9; % 2.4*10^9;
bndwidth = 20*10^6; 
Gr_use = 6;
Gt_use = 6;

Covariance_val = 0.95;
Doppler_max_val = 5;

Reference_distance_used = 1;

% PATHLOSS
Prim_Trans_Prim_Receiv_pathloss=3;
Prim_Trans_Sec_Tag_pathloss=2;
Prim_Trans_Sec_Reader_pathloss=3;
Sec_Tag_Prim_Receiv_pathloss=2.5;
Sec_Tag_Sec_Reader_pathloss=2.5;

% SIGNAL ATTENUATION
Prim_Trans_Prim_Receiv_attenuation_dB= -30;
Prim_Trans_Prim_Receiv_attenuation_W=10.^((Prim_Trans_Prim_Receiv_attenuation_dB)./10);
Prim_Trans_Sec_Tag_attenuation_dB= -30;
Prim_Trans_Sec_Tag_attenuation_W=10.^((Prim_Trans_Sec_Tag_attenuation_dB)./10);
Prim_Trans_Sec_Reeader_attenuation_dB= -30;
Prim_Trans_Sec_Reeader_attenuation_W=10.^((Prim_Trans_Sec_Reeader_attenuation_dB)./10);
Sec_Tag_Prim_Receiv_attenuation_dB= -30;
Sec_Tag_Prim_Receiv_attenuation_W=10.^((Sec_Tag_Prim_Receiv_attenuation_dB)./10);
Sec_Tag_Sec_Reader_attenuation_dB= -30;
Sec_Tag_Sec_Reader_attenuation_W=10.^((Sec_Tag_Sec_Reader_attenuation_dB)./10);

% RICIAN FACTOR
Prim_Trans_Prim_Receiv_rician_factor=4;
Prim_Trans_Sec_Reader_rician_factor=3;
Prim_Trans_Sec_Tag_rician_factor=3;
Sec_Tag_Prim_Receiv_rician_factor=3;
Sec_Tag_Sec_Reader_rician_factor=3;

% CSI IMPERFECTION VARIANCE
Prim_Trans_Prim_Receiv_CSI_imperfection_variance=0.01;
Prim_Trans_Sec_Reader_CSI_imperfection_variance=0;
Prim_Trans_Sec_Tag_CSI_imperfection_variance=0;
Sec_Tag_Prim_Receiv_CSI_imperfection_variance=0;
Sec_Tag_Sec_Reader_CSI_imperfection_variance=0;


%% STORAGE MATRICES
PT_PR_distances_m_assgn_temp = zeros(1,17); 
PT_ST_distances_m_assgn_temp = zeros(1,17); 
PT_SR_distances_m_assgn_temp = zeros(1,17); 
ST_PR_distances_m_assgn_temp = zeros(1,17); 
ST_SR_distances_m_assgn_temp = zeros(1,17); 

PT_PR_distances_m_lngth_temp = zeros(1,17); 
PT_ST_distances_m_lngth_temp = zeros(1,17); 
PT_SR_distances_m_lngth_temp = zeros(1,17); 
ST_PR_distances_m_lngth_temp = zeros(1,17); 
ST_SR_distances_m_lngth_temp = zeros(1,17); 

Pathloss_temp_los = zeros(1,17);
Pathloss_temp_nlos = zeros(1,17);

number_drops = 10^0;

for cntr_drops = 1:number_drops
    disp(cntr_drops)
        %% -------------------------------------------------------------------
        %% RANDOM GENERATION OF DEVICES AROUND PRIMARY TRANSMITTER
        %% -------------------------------------------------------------------
        [PNSN_Node_X_axis,PNSN_Node_Y_axis,PNSN_Node_Z_axis,...
            BS_Node_X_axis,BS_Node_Y_axis,BS_Node_Z_axis,...
            SBSN_Node_X_axis,SBSN_Node_Y_axis,SBSN_Node_Z_axis]=UrbanGridPosFunction(...
            Numb_prim_recievs1(end),Sec_Tag_Numb1(end),...
            BaseStation_Height,Biulding_height,...
            vehicle_Height,vehicle_Antenna_Height);

        %% -------------------------------------------------------------------
        %% RANDOM CHANNEL GENERATION OF DEVICES AROUND PRIMARY TRANSMITTER
        %% -------------------------------------------------------------------
        %% INTERNODE DISTANCES REQUIRED
        [ST_SR_distances_m,PT_ST_distances_m,PT_PR_distances_m,...
            ST_PR_distances_m,PT_SR_distances_m,PT_PR_angle,...
            ST_SR_2D_distances_m,PT_ST_2D_distances_m,PT_PR_2D_distances_m,...
            ST_PR_2D_distances_m,PT_SR_2D_distances_m]...
            = InternodesDistances(Sec_Tag_Numb1(end),BS_Node_X_axis,...
            BS_Node_Y_axis,BS_Node_Z_axis,...
            SBSN_Node_X_axis,SBSN_Node_Y_axis,SBSN_Node_Z_axis,...
            PNSN_Node_X_axis,PNSN_Node_Y_axis,PNSN_Node_Z_axis,...
            BS_Node_X_axis,BS_Node_Y_axis,...
            BS_Node_Z_axis+BS_to_TagReader_distance);

        [PT_PR_Pathloss,PT_ST_Pathloss,PT_SR_Pathloss,...
            ST_PR_Pathloss,ST_SR_Pathloss,PT_PR_NLOS_or_LOS,...
            PT_ST_NLOS_or_LOS,PT_SR_NLOS_or_LOS,ST_PR_NLOS_or_LOS,...
            ST_SR_NLOS_or_LOS]=AllPathlossCalculation(BS_Node_Z_axis,Biulding_height, ...
            vehicle_Antenna_Height,freq_use,...
            ST_SR_distances_m,PT_ST_distances_m,PT_PR_distances_m,...
            ST_PR_distances_m,PT_SR_distances_m,...
            ST_SR_2D_distances_m,PT_ST_2D_distances_m,PT_PR_2D_distances_m,...
            ST_PR_2D_distances_m,PT_SR_2D_distances_m,Gr_use,Gt_use);

        [ST_SR_distances_m_assgn,PT_ST_distances_m_assgn,...
            PT_PR_distances_m_assgn,ST_PR_distances_m_assgn,...
            PT_SR_distances_m_assgn,ST_SR_distances_m_lngth,...
            PT_ST_distances_m_lngth,PT_PR_distances_m_lngth,...
            ST_PR_distances_m_lngth,PT_SR_distances_m_lngth,...
            LOS_distances_m_assgn,NLOS_distances_m_assgn] = DistanceIndexDetermine(...
            ST_SR_distances_m,PT_ST_distances_m,PT_PR_distances_m,...
            ST_PR_distances_m,PT_SR_distances_m,PT_PR_NLOS_or_LOS,...
            PT_ST_NLOS_or_LOS,PT_SR_NLOS_or_LOS,ST_PR_NLOS_or_LOS,...
            ST_SR_NLOS_or_LOS);


        PT_PR_distances_m_assgn_temp = PT_PR_distances_m_assgn_temp + PT_PR_distances_m_assgn;
        PT_ST_distances_m_assgn_temp = PT_ST_distances_m_assgn_temp + PT_ST_distances_m_assgn;
        PT_SR_distances_m_assgn_temp = PT_SR_distances_m_assgn_temp + PT_SR_distances_m_assgn;
        ST_PR_distances_m_assgn_temp = ST_PR_distances_m_assgn_temp + ST_PR_distances_m_assgn;
        ST_SR_distances_m_assgn_temp = ST_SR_distances_m_assgn_temp + ST_SR_distances_m_assgn;

        PT_PR_distances_m_lngth_temp = PT_PR_distances_m_lngth_temp + PT_PR_distances_m_lngth;
        PT_ST_distances_m_lngth_temp = PT_ST_distances_m_lngth_temp + PT_ST_distances_m_lngth;
        PT_SR_distances_m_lngth_temp = PT_SR_distances_m_lngth_temp + PT_SR_distances_m_lngth;
        ST_PR_distances_m_lngth_temp = ST_PR_distances_m_lngth_temp + ST_PR_distances_m_lngth;
        ST_SR_distances_m_lngth_temp = ST_SR_distances_m_lngth_temp + ST_SR_distances_m_lngth;

        Pathloss_temp_los = Pathloss_temp_los + LOS_distances_m_assgn;
        Pathloss_temp_nlos = Pathloss_temp_nlos + NLOS_distances_m_assgn;

end


PT_PR_distances_m_assgn_perm = PT_PR_distances_m_assgn_temp./cntr_drops;
PT_ST_distances_m_assgn_perm = PT_ST_distances_m_assgn_temp./cntr_drops;
PT_SR_distances_m_assgn_perm = PT_SR_distances_m_assgn_temp./cntr_drops;
ST_PR_distances_m_assgn_perm = ST_PR_distances_m_assgn_temp./cntr_drops;
ST_SR_distances_m_assgn_perm = ST_SR_distances_m_assgn_temp./cntr_drops;

PT_PR_distances_m_lngth_perm = PT_PR_distances_m_lngth_temp./cntr_drops;
PT_ST_distances_m_lngth_perm = PT_ST_distances_m_lngth_temp./cntr_drops;
PT_SR_distances_m_lngth_perm = PT_SR_distances_m_lngth_temp./cntr_drops;
ST_PR_distances_m_lngth_perm = ST_PR_distances_m_lngth_temp./cntr_drops;
ST_SR_distances_m_lngth_perm = ST_SR_distances_m_lngth_temp./cntr_drops;

Pathloss_perm_los = Pathloss_temp_los./cntr_drops;
Pathloss_perm_nlos = Pathloss_temp_nlos./cntr_drops;

Total_nodes_number = PT_PR_distances_m_lngth_perm + ...
    PT_ST_distances_m_lngth_perm + PT_SR_distances_m_lngth_perm + ...
    ST_PR_distances_m_lngth_perm + ST_SR_distances_m_lngth_perm;

PT_PR_distances_m_assgn_sep = (PT_PR_distances_m_assgn_perm./PT_PR_distances_m_lngth_perm).*100;
PT_ST_distances_m_assgn_sep = (PT_ST_distances_m_assgn_perm./PT_ST_distances_m_lngth_perm).*100;
PT_SR_distances_m_assgn_sep = (PT_SR_distances_m_assgn_perm./PT_SR_distances_m_lngth_perm).*100;
ST_PR_distances_m_assgn_sep = (ST_PR_distances_m_assgn_perm./ST_PR_distances_m_lngth_perm).*100;
ST_SR_distances_m_assgn_sep = (ST_SR_distances_m_assgn_perm./ST_SR_distances_m_lngth_perm).*100;

PT_PR_distances_m_assgn_tgr = (PT_PR_distances_m_assgn_perm./Total_nodes_number).*100;
PT_ST_distances_m_assgn_tgr = (PT_ST_distances_m_assgn_perm./Total_nodes_number).*100;
PT_SR_distances_m_assgn_tgr = (PT_SR_distances_m_assgn_perm./Total_nodes_number).*100;
ST_PR_distances_m_assgn_tgr = (ST_PR_distances_m_assgn_perm./Total_nodes_number).*100;
ST_SR_distances_m_assgn_tgr = (ST_SR_distances_m_assgn_perm./Total_nodes_number).*100;

Pathloss_perm_los_tgr = (Pathloss_perm_los./Total_nodes_number).*100;
Pathloss_perm_nlos_tgr = (Pathloss_perm_nlos./Total_nodes_number).*100;



hist_matrix_sep = [PT_PR_distances_m_assgn_sep' PT_ST_distances_m_assgn_sep' PT_SR_distances_m_assgn_sep' ST_PR_distances_m_assgn_sep' ST_SR_distances_m_assgn_sep'];
hist_matrix_tgr = [PT_PR_distances_m_assgn_tgr' PT_ST_distances_m_assgn_tgr' PT_SR_distances_m_assgn_tgr' ST_PR_distances_m_assgn_tgr' ST_SR_distances_m_assgn_tgr'];
hist_matrix_pathloss_tgr = [Pathloss_perm_los_tgr' Pathloss_perm_nlos_tgr'];
hist_vector = 1:1:17;

figure(1)
subplot(2,1,1)
bar(hist_vector,hist_matrix_sep,'grouped')
grid on
xlabel('Distance index [100m]','Interpreter','Latex')
ylabel('Index percentage [$$\%$$]','Interpreter','Latex')
legend('PT-PR distance','PT-ST distance','PT-SR distance',...
    'ST-PR distance','ST-SR distance','Interpreter','Latex')
subplot(2,1,2)
bar(hist_vector,hist_matrix_sep,'stacked')
grid on
xlabel('Distance index [100m]','Interpreter','Latex')
ylabel('Index percentage [$$\%$$]','Interpreter','Latex')
legend('PT-PR distance','PT-ST distance','PT-SR distance',...
    'ST-PR distance','ST-SR distance','Interpreter','Latex')


figure(2)
subplot(2,1,1)
bar(hist_vector,hist_matrix_tgr,'grouped')
grid on
xlabel('Distance index [100m]','Interpreter','Latex')
ylabel('Index percentage [$$\%$$]','Interpreter','Latex')
legend('PT-PR distance','PT-ST distance','PT-SR distance',...
    'ST-PR distance','ST-SR distance','Interpreter','Latex')
subplot(2,1,2)
bar(hist_vector,hist_matrix_tgr,'stacked')
grid on
xlabel('Distance index [100m]','Interpreter','Latex')
ylabel('Index percentage [$$\%$$]','Interpreter','Latex')
legend('PT-PR distance','PT-ST distance','PT-SR distance',...
    'ST-PR distance','ST-SR distance','Interpreter','Latex')

figure(3)
subplot(2,1,1)
bar(hist_vector,hist_matrix_pathloss_tgr,'grouped')
grid on
xlabel('Distance index [100m]','Interpreter','Latex')
ylabel('Percentage [$$\%$$]','Interpreter','Latex')
legend('LOS','NLOS','Interpreter','Latex')
subplot(2,1,2)
bar(hist_vector,hist_matrix_pathloss_tgr,'stacked')
grid on
xlabel('Distance index [100m]','Interpreter','Latex')
ylabel('Percentage [$$\%$$]','Interpreter','Latex')
legend('LOS','NLOS','Interpreter','Latex')
            









