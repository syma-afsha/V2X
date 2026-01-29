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
Prim_trans_ant1 = 40;%  round(linspace(40,200,5));%      % Number of primary transmitter antennas [5 10:10:50]
Prim_trans_powr_db1 = round(linspace(20,40,5));%  30;%   % Amount availiable power at the primary transmitter for transmission [-10:10:60]
Prim_trans_powr_W1 = 10.^((Prim_trans_powr_db1-30)./10);
Numb_prim_recievs1 = 8;%   round(linspace(5,30,5));%   % Number of primary receivers within the network  [20:20:100]
Sec_Tag_Numb1 = 6; %  round(linspace(5,30,5));%   % Number of IRS devices within the symbiotic network [4:4:20]
Sec_Tag_Ref_elem1 = 60; % Number of reflective elements on each IRS device [10:10:60]
Sec_Tag_pwr_dB1 = 30;%    round(linspace(-10,-2,5));% -8;%    % [-20:5:-10]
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

Biulding_height_UMa = 22.5;
BaseStation_Height_UMa = 2.5;
MobileDevice_Antenna_Height_UMa = 1.5;
MobileDevice_Height_UMa = 0;
vehicle_Antenna_Height_UMa = 1.5;
vehicle_Height_UMa = 0;
BS_to_TagReader_distance_UMa = 1;
%% -------------------------------------------------------------------
%% PRIMARY NETWORK TOPOLOGY DEFINITION
%% -------------------------------------------------------------------
Prim_trans_locat_x_axis_UMa = 0;        % The geographical location of the primary transmitter in meters
Prim_trans_locat_y_axis_UMa = 0;        % The geographical location of the primary transmitter in meters
Prim_trans_locat_z_axis_UMa = Biulding_height_UMa+BaseStation_Height_UMa;     % Maximum height of the primary transmitter
Prim_reciev_max_radius_UMa = 1.2*10^3;      % The maximum radial location of the primary receivers from the primary transmitter
Prim_reciev_min_radius_UMa = 35;      % The maximum radial location of the primary receivers from the primary transmitter
Prim_reciev_max_height_UMa = MobileDevice_Antenna_Height_UMa;      % The maximum height of the primary receivers
Prim_reciev_min_height_UMa = MobileDevice_Antenna_Height_UMa;  % The maximum height of the primary receivers
%% -------------------------------------------------------------------
%% SECONDARY NETWORK TOPOLOGY DEFINITION
%% -------------------------------------------------------------------
Sec_Tag_max_radius_UMa = 1.2*10^3;   % The maximum radial distance of the IRS device from the primary transmitter
Sec_Tag_min_radius_UMa = 35;   % The minimum distance of the IRS devices from the primary transmitter
Sec_Tag_max_height_UMa = Biulding_height_UMa;   % The maximum height of the IRS devices
Sec_Tag_min_height_UMa = Biulding_height_UMa;   % The minimum height of the IRS devices
Sec_reader_max_radius_UMa = BS_to_TagReader_distance_UMa;  % The maximim radial location of the secondary receiver from the primary transmitter
Sec_reader_min_radius_UMa = 0;     % The minimum radial location of the secodary reciever (0 is minimum for co-located case) from primary transmitter (BS, eNB, gNB, etc)
%% -------------------------------------------------------------------
%% CHANNEL CHARATERISTICS DEFINITION
%% -------------------------------------------------------------------
c_use = 3*10^8;
v_use_channel_value = 3;%  [3 5:5:20];% 
t_use_channel_value =  5;%  30;% 5;%
v_x_axis = v_use_channel_value;
%  𝑣 = 1𝑘𝑚/ℎ (𝜖 = 0.999), 𝑣 = 3 𝑘𝑚/ℎ (𝜖 = 0.988), 𝑣 = 7 𝑘𝑚/ℎ (𝜖 = 0.936), and 𝑣 = 10 𝑘𝑚/ℎ (𝜖 = 0.872)
% v = 3km/h (0.833333 m/s) 5km/h (1.38889 m/s) 10km/h (2.77778 m/s) 15km/h (4.16667 m/s) 20 km/h (5.55556 m/s)
freq_use = 2.5*10^9;
Gr_use = 10^(6./10);
Gt_use = 10^(6./10);

Covariance_val = 0.7;
Doppler_max_val = 5;

Reference_distance_used = 1;

%% PATHLOSS
Prim_Trans_Prim_Receiv_pathloss=3;
Prim_Trans_Sec_Tag_pathloss=2;
Prim_Trans_Sec_Reader_pathloss=3;
Sec_Tag_Prim_Receiv_pathloss=2.5;
Sec_Tag_Sec_Reader_pathloss=2.5;

%% SIGNAL ATTENUATION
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

%% RICIAN FACTOR
Prim_Trans_Prim_Receiv_rician_factor=4;
Prim_Trans_Sec_Reader_rician_factor=4;
Prim_Trans_Sec_Tag_rician_factor=3;
Sec_Tag_Prim_Receiv_rician_factor=3;
Sec_Tag_Sec_Reader_rician_factor=3;

%% CSI IMPERFECTION VARIANCE
Prim_Trans_Prim_Receiv_CSI_imperfection_variance=10.^(-4);% 
Prim_Trans_Sec_Reader_CSI_imperfection_variance=10.^(-4);% 
Prim_Trans_Sec_Tag_CSI_imperfection_variance=10.^(-4);% 
Sec_Tag_Prim_Receiv_CSI_imperfection_variance=10.^(-4);% 
Sec_Tag_Sec_Reader_CSI_imperfection_variance=10.^(-4);% 

%% ------------------------------------------------------------------------
%% Devices Imperfect SIC factors
kappa_S_l=10^-10;% 10.^(-);%  0;% 
kappa_k_l=10^-10;%  0;% 
kappa_l_R=10^-10;%  0;% 
kappa_k_R=10^-10;%  0;% 
%% ------------------------------------------------------------------------
%% Devices Distortion Noise factors
xi_D_S=0;% 10^-10;%
xi_D_l=0;% 10^-10;%
xi_T_k=0;% 10^-10;%
xi_T_R=0;% 10^-10;%
xi_S_l=sqrt((xi_D_S.^2)+(xi_D_l.^2));
xi_DS_Tk=sqrt((xi_D_S.^2)+(xi_T_k.^2));
xi_S_R=sqrt((xi_D_S.^2)+(xi_T_R.^2));
xi_S_k_l=sqrt((xi_D_S.^2)+(xi_T_k.^2)+(xi_D_l.^2));
xi_S_k_R=sqrt((xi_D_S.^2)+(xi_T_k.^2)+(xi_T_R.^2));


Expected_itr = 0.5*10^2;
Expected_Tol = 10^-2;

expected_channels = 10^2;
expected_channels_cntr = 0;
total_channels = 10^6;

%% STORAGE MATRICES
%% temporay storage
EE_tag_UMa_ZF_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
EE_tag_InF_ZF_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
EE_tag_UMa_ZF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
EE_tag_InF_ZF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
EE_tag_UMa_MRT_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
EE_tag_InF_MRT_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
EE_tag_UMa_MRT_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
EE_tag_InF_MRT_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
EE_tag_UMa_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
EE_tag_InF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));

Sum_Rate_tag_UMa_ZF_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_InF_ZF_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_UMa_ZF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_InF_ZF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_UMa_MRT_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_InF_MRT_Fxd_temp= zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_UMa_MRT_Opt_temp  = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_InF_MRT_Opt_temp= zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_UMa_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_InF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));

PL_Rate_tag_UMa_ZF_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_InF_ZF_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_UMa_ZF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_InF_ZF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_UMa_MRT_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_InF_MRT_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_UMa_MRT_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_InF_MRT_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_UMa_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_InF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));

SL_Rate_tag_UMa_ZF_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_InF_ZF_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_UMa_ZF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_InF_ZF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_UMa_MRT_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_InF_MRT_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_UMa_MRT_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_InF_MRT_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_UMa_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_InF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));

Beam_tag_UMa_ZF_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_InF_ZF_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_UMa_ZF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_InF_ZF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_UMa_MRT_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_InF_MRT_Fxd_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_UMa_MRT_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_InF_MRT_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_UMa_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_InF_Opt_temp = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));

%% Permanent storage
Sum_Rate_tag_UMa_ZF_Fxd_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_UMa_ZF_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_UMa_MRT_Fxd_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_UMa_MRT_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Sum_Rate_tag_UMa_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));

PL_Rate_tag_UMa_ZF_Fxd_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_UMa_ZF_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_UMa_MRT_Fxd_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_UMa_MRT_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
PL_Rate_tag_UMa_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));

SL_Rate_tag_UMa_ZF_Fxd_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_UMa_ZF_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_UMa_MRT_Fxd_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_UMa_MRT_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
SL_Rate_tag_UMa_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));

Beam_tag_UMa_ZF_Fxd_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_UMa_ZF_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_UMa_MRT_Fxd_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_UMa_MRT_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));
Beam_tag_UMa_Opt_perm = zeros(length(Prim_trans_ant1),length(Numb_prim_recievs1),length(Prim_trans_powr_db1),length(Sec_Tag_Numb1),length(Sec_Tag_pwr_dB1));


for cntr_channels = 1:total_channels
    try
        disp(cntr_channels)
        %% -------------------------------------------------------------------
        %% RANDOM GENERATION OF DEVICES AROUND PRIMARY TRANSMITTER
        %% -------------------------------------------------------------------
        [PNSN_Node_X_axis_UMa,PNSN_Node_Y_axis_UMa,PNSN_Node_Z_axis_UMa,...
            BS_Node_X_axis_UMa,BS_Node_Y_axis_UMa,BS_Node_Z_axis_UMa,...
            SBSN_Node_X_axis_UMa,SBSN_Node_Y_axis_UMa,SBSN_Node_Z_axis_UMa]=UrbanGridPosFunction(...
            Numb_prim_recievs1(end),Sec_Tag_Numb1(end),...
            BaseStation_Height_UMa,Biulding_height_UMa,...
            vehicle_Height_UMa,vehicle_Antenna_Height_UMa);
        %% -------------------------------------------------------------------
        %% RANDOM CHANNEL GENERATION OF DEVICES AROUND PRIMARY TRANSMITTER
        %% -------------------------------------------------------------------
        %% INTERNODE DISTANCES REQUIRED
        [ST_SR_distances_m_UMa,PT_ST_distances_m_UMa,PT_PR_distances_m_UMa,...
            ST_PR_distances_m_UMa,PT_SR_distances_m_UMa,PT_PR_angle_UMa,...
            ST_SR_2Ddistances_m_UMa,PT_ST_2Ddistances_m_UMa,PT_PR_2Ddistances_m_UMa,...
            ST_PR_2Ddistances_m_UMa,PT_SR_2Ddistances_m_UMa]...
            = InternodesDistances(Sec_Tag_Numb1(end),BS_Node_X_axis_UMa,...
            BS_Node_Y_axis_UMa,BS_Node_Z_axis_UMa,...
            SBSN_Node_X_axis_UMa,SBSN_Node_Y_axis_UMa,SBSN_Node_Z_axis_UMa,...
            PNSN_Node_X_axis_UMa,PNSN_Node_Y_axis_UMa,PNSN_Node_Z_axis_UMa,...
            BS_Node_X_axis_UMa,BS_Node_Y_axis_UMa,...
            BS_Node_Z_axis_UMa+BS_to_TagReader_distance_UMa);

        %% INTERDEVICE PATHLOSS CREATION
        [PT_PR_Pathloss_UMa,PT_ST_Pathloss_UMa,PT_SR_Pathloss_UMa,...
            ST_PR_Pathloss_UMa,ST_SR_Pathloss_UMa,PT_PR_NLOS_or_LOS_UMa,...
            PT_ST_NLOS_or_LOS_UMa,PT_SR_NLOS_or_LOS_UMa,ST_PR_NLOS_or_LOS_UMa,...
            ST_SR_NLOS_or_LOS_UMa]=AllPathlossCalculation(BS_Node_Z_axis_UMa,Biulding_height_UMa, ...
            vehicle_Antenna_Height_UMa,freq_use,...
            ST_SR_distances_m_UMa,PT_ST_distances_m_UMa,PT_PR_distances_m_UMa,...
            ST_PR_distances_m_UMa,PT_SR_distances_m_UMa,...
            ST_SR_2Ddistances_m_UMa,PT_ST_2Ddistances_m_UMa,PT_PR_2Ddistances_m_UMa,...
            ST_PR_2Ddistances_m_UMa,PT_SR_2Ddistances_m_UMa,Gr_use,Gt_use);

        %% INTERDEVICE CHANNEL CREATION
        [Sec_Tag_Sec_Reader_Channel1_UMa,Prim_Trans_Sec_Tag_Channel1_UMa,...
            Prim_Trans_Prim_Receiv_Channel1_UMa,Prim_Trans_Sec_Reader_Channel1_UMa,...
            Sec_Tag_Prim_Reader_Channel1_UMa] = ChannelGenerations(...
            PT_PR_Pathloss_UMa,PT_ST_Pathloss_UMa,PT_SR_Pathloss_UMa,...
            ST_PR_Pathloss_UMa,ST_SR_Pathloss_UMa,Prim_Trans_Prim_Receiv_rician_factor,...
            Prim_Trans_Sec_Reader_rician_factor,Prim_Trans_Sec_Tag_rician_factor,...
            Sec_Tag_Prim_Receiv_rician_factor,Sec_Tag_Sec_Reader_rician_factor,...
            Prim_Trans_Prim_Receiv_CSI_imperfection_variance,...
            Prim_Trans_Sec_Reader_CSI_imperfection_variance,...
            Prim_Trans_Sec_Tag_CSI_imperfection_variance,...
            Sec_Tag_Prim_Receiv_CSI_imperfection_variance,...
            Sec_Tag_Sec_Reader_CSI_imperfection_variance,...
            Sec_Tag_Numb1(end),Numb_prim_recievs1(end),Prim_trans_ant1(end),...
            Covariance_val,Doppler_max_val,...
            Sec_Tag_Sec_Reader_attenuation_W,Prim_Trans_Sec_Tag_attenuation_W,...
            Prim_Trans_Prim_Receiv_attenuation_W,Prim_Trans_Sec_Reeader_attenuation_W,...
            Sec_Tag_Prim_Receiv_attenuation_W,freq_use,Gr_use,Gt_use,c_use,Sec_Tag_Ref_elem1(end),...
            v_use_channel_value,t_use_channel_value);

        new_counter = 0;

            for Cnt_prm_trns_ant = 1: length(Prim_trans_ant1)
                for Cnt_prm_rciv_num = 1: length(Numb_prim_recievs1)

                    %% Specifications assignment determination
                    Prim_trans_ant = Prim_trans_ant1(Cnt_prm_trns_ant);   % Number of primary transmitter antennas [5 10:10:50]
                    Numb_prim_recievs = Numb_prim_recievs1(Cnt_prm_rciv_num);   % Number of primary receivers within the network  [20:20:100]

                    %% Channel assignment determination
                    Prim_Trans_Prim_Receiv_Channel_UMa = Prim_Trans_Prim_Receiv_Channel1_UMa(1:Numb_prim_recievs,1:Prim_trans_ant);

                    %% ------------------------------------------------------------
                    %% MEAN SHIFT METHOD SECTION
                    %% ------------------------------------------------------------
                    %% MEAN SHIFT CLUSTERING USER GROUPING
                    for Cnt_prm_trns_pwr = 1: length(Prim_trans_powr_db1)
                        for Cnt_sc_irs_rf_num = 1: length(Sec_Tag_Numb1)
                            for Cnt_sc_irs_pwr = 1: length(Sec_Tag_pwr_dB1)

                                %% Specifications assignment determination
                                Prim_trans_powr_W = Prim_trans_powr_W1(Cnt_prm_trns_pwr);  % Amount availiable power at the primary transmitter for transmission [-10:10:60]
                                Sec_IRS_Numb = Sec_Tag_Numb1(Cnt_sc_irs_rf_num);          % Number of IRS devices within the symbiotic network [4:4:20]
                                Sec_IRS_Ref_elem = Sec_Tag_Ref_elem1;     % Number of reflective elements on each IRS device [10:10:60]
                                Sec_IRS_pwr_W = Sec_Tag_pwr_W1(Cnt_sc_irs_pwr);     % [-20:5:-10]

                                %% Channel assignment determination
                                Prim_Trans_Sec_IRS_Channel_UMa = Prim_Trans_Sec_Tag_Channel1_UMa(1:Sec_IRS_Numb,1:Prim_trans_ant,1:Sec_IRS_Ref_elem);
                                Prim_Trans_Sec_Receiv_Channel_UMa = Prim_Trans_Sec_Reader_Channel1_UMa(1:Prim_trans_ant);
                                Sec_IRS_Prim_Receiv_Channel_UMa = Sec_Tag_Prim_Reader_Channel1_UMa(1:Sec_IRS_Numb,1:Numb_prim_recievs,1:Sec_IRS_Ref_elem);
                                Sec_IRS_Sec_Receiv_Channel_UMa = Sec_Tag_Sec_Reader_Channel1_UMa(1:Sec_IRS_Numb,1:Sec_IRS_Ref_elem);

                                %% ------------------------------------------------------------
                                %% SCHEMES PERFORMANCE --> MEAN SHIFT CLUSTERING USER GROUPING
                                %% ------------------------------------------------------------
                                %% ZF BEAMFORMING WITH FIXED REFLIECTION CO-EFFICIENT
                                Sec_IRS_Ref_Co_eff = (0.5.*ones(Sec_IRS_Numb,Sec_IRS_Ref_elem));  
                                ZF_or_MRC_Choice  = 1; %ZF(1) MRC(2)
                                %% UMa Scenario
                                [Sum_Rate_tag_UMa_ZF_Fxd,PL_Rate_tag_UMa_ZF_Fxd,...
                                    SL_Rate_tag_UMa_ZF_Fxd,Beam_tag_UMa_ZF_Fxd] = ....
                                    FixedRefCoScheme(...
                                    Numb_prim_recievs,Sec_IRS_Numb,...
                                    Prim_Trans_Prim_Receiv_Channel_UMa,...
                                    Prim_Trans_Sec_Receiv_Channel_UMa,...
                                    Prim_Trans_Sec_IRS_Channel_UMa,...
                                    Sec_IRS_Prim_Receiv_Channel_UMa,...
                                    Sec_IRS_Sec_Receiv_Channel_UMa,...
                                    Sec_IRS_Ref_Co_eff,kappa_S_l,...
                                    kappa_k_l,kappa_l_R,kappa_k_R,...
                                    xi_S_l,xi_S_R,xi_S_k_l,xi_S_k_R,...
                                    Prim_receiv_noise_pwr_W,...
                                    Sec_receiv_noise_pwr_W,...
                                    Expected_itr,Expected_Tol,...
                                    Prim_trans_powr_W,ZF_or_MRC_Choice);

                                %% ZF BEAMFORMING WITH OPTIMAL REFLIECTION CO-EFFICIENT
                                Sec_IRS_Ref_Co_eff = (ones(Sec_IRS_Numb,Sec_IRS_Ref_elem));  
                                ZF_or_MRC_Choice  = 1; %ZF(1) MRC(2)
                                %% UMa Scenario
                                [Sum_Rate_tag_UMa_ZF_Opt,PL_Rate_tag_UMa_ZF_Opt,...
                                    SL_Rate_tag_UMa_ZF_Opt,Beam_tag_UMa_ZF_Opt] = ...
                                    OptRefCoScheme(...
                                    Numb_prim_recievs,Sec_IRS_Numb,...
                                    Prim_Trans_Prim_Receiv_Channel_UMa,...
                                    Prim_Trans_Sec_Receiv_Channel_UMa,...
                                    Prim_Trans_Sec_IRS_Channel_UMa,...
                                    Sec_IRS_Prim_Receiv_Channel_UMa,...
                                    Sec_IRS_Sec_Receiv_Channel_UMa,...
                                    Sec_IRS_Ref_Co_eff,kappa_S_l,...
                                    kappa_k_l,kappa_l_R,kappa_k_R,...
                                    xi_S_l,xi_S_R,xi_S_k_l,xi_S_k_R,...
                                    Prim_receiv_noise_pwr_W,...
                                    Sec_receiv_noise_pwr_W,...
                                    Expected_itr,Expected_Tol,...
                                    Prim_trans_powr_W,ZF_or_MRC_Choice);

                                %% MRT BEAMFORMING WITH FIXED REFLIECTION CO-EFFICIENT
                                Sec_IRS_Ref_Co_eff = (0.5.*ones(Sec_IRS_Numb,Sec_IRS_Ref_elem));  
                                ZF_or_MRC_Choice  = 2; %ZF(1) MRC(2)
                                %% UMa Scenario
                                [Sum_Rate_tag_UMa_MRT_Fxd,PL_Rate_tag_UMa_MRT_Fxd,...
                                    SL_Rate_tag_UMa_MRT_Fxd,Beam_tag_UMa_MRT_Fxd] = ...
                                    FixedRefCoScheme(...
                                    Numb_prim_recievs,Sec_IRS_Numb,...
                                    Prim_Trans_Prim_Receiv_Channel_UMa,...
                                    Prim_Trans_Sec_Receiv_Channel_UMa,...
                                    Prim_Trans_Sec_IRS_Channel_UMa,...
                                    Sec_IRS_Prim_Receiv_Channel_UMa,...
                                    Sec_IRS_Sec_Receiv_Channel_UMa,...
                                    Sec_IRS_Ref_Co_eff,kappa_S_l,...
                                    kappa_k_l,kappa_l_R,kappa_k_R,...
                                    xi_S_l,xi_S_R,xi_S_k_l,xi_S_k_R,...
                                    Prim_receiv_noise_pwr_W,...
                                    Sec_receiv_noise_pwr_W,...
                                    Expected_itr,Expected_Tol,...
                                    Prim_trans_powr_W,ZF_or_MRC_Choice);

                                %% MRT BEAMFORMING WITH OPTIMAL REFLIECTION CO-EFFICIENT
                                Sec_IRS_Ref_Co_eff = (ones(Sec_IRS_Numb,Sec_IRS_Ref_elem));  
                                ZF_or_MRC_Choice  = 2; %ZF(1) MRC(2)
                                %% UMa Scenario
                                [Sum_Rate_tag_UMa_MRT_Opt,PL_Rate_tag_UMa_MRT_Opt,...
                                    SL_Rate_tag_UMa_MRT_Opt,Beam_tag_UMa_MRT_Opt] = ....
                                    OptRefCoScheme(...
                                    Numb_prim_recievs,Sec_IRS_Numb,...
                                    Prim_Trans_Prim_Receiv_Channel_UMa,...
                                    Prim_Trans_Sec_Receiv_Channel_UMa,...
                                    Prim_Trans_Sec_IRS_Channel_UMa,...
                                    Sec_IRS_Prim_Receiv_Channel_UMa,...
                                    Sec_IRS_Sec_Receiv_Channel_UMa,...
                                    Sec_IRS_Ref_Co_eff,kappa_S_l,...
                                    kappa_k_l,kappa_l_R,kappa_k_R,...
                                    xi_S_l,xi_S_R,xi_S_k_l,xi_S_k_R,...
                                    Prim_receiv_noise_pwr_W,...
                                    Sec_receiv_noise_pwr_W,...
                                    Expected_itr,Expected_Tol,...
                                    Prim_trans_powr_W,ZF_or_MRC_Choice);

                                %% OPTIMAL PROPOSED SCHEME
                                Sec_IRS_Ref_Co_eff = (ones(Sec_IRS_Numb,Sec_IRS_Ref_elem));  
                                ZF_or_MRC_Choice  = 1; %ZF(1) MRC(2)
                                %% UMa Scenario
                                [Sum_Rate_tag_UMa_Opt,PL_Rate_tag_UMa_Opt,...
                                    SL_Rate_tag_UMa_Opt,Beam_tag_UMa_Opt] = ....
                                    ProposedScheme(...
                                    Numb_prim_recievs,Sec_IRS_Numb,...
                                    Prim_Trans_Prim_Receiv_Channel_UMa,...
                                    Prim_Trans_Sec_Receiv_Channel_UMa,...
                                    Prim_Trans_Sec_IRS_Channel_UMa,...
                                    Sec_IRS_Prim_Receiv_Channel_UMa,...
                                    Sec_IRS_Sec_Receiv_Channel_UMa,...
                                    Sec_IRS_Ref_Co_eff,kappa_S_l,...
                                    kappa_k_l,kappa_l_R,kappa_k_R,...
                                    xi_S_l,xi_S_R,xi_S_k_l,xi_S_k_R,...
                                    Prim_receiv_noise_pwr_W,...
                                    Sec_receiv_noise_pwr_W,...
                                    Expected_itr,Expected_Tol,...
                                    Prim_trans_powr_W,ZF_or_MRC_Choice);

                                Sum_Rate_tag_UMa_ZF_Fxd_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = Sum_Rate_tag_UMa_ZF_Fxd;
                                Sum_Rate_tag_UMa_ZF_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = Sum_Rate_tag_UMa_ZF_Opt;
                                Sum_Rate_tag_UMa_MRT_Fxd_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = Sum_Rate_tag_UMa_MRT_Fxd;
                                Sum_Rate_tag_UMa_MRT_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = Sum_Rate_tag_UMa_MRT_Opt;
                                Sum_Rate_tag_UMa_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = Sum_Rate_tag_UMa_Opt;

                                PL_Rate_tag_UMa_ZF_Fxd_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = PL_Rate_tag_UMa_ZF_Fxd;
                                PL_Rate_tag_UMa_ZF_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = PL_Rate_tag_UMa_ZF_Opt;
                                PL_Rate_tag_UMa_MRT_Fxd_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = PL_Rate_tag_UMa_MRT_Fxd;
                                PL_Rate_tag_UMa_MRT_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = PL_Rate_tag_UMa_MRT_Opt;
                                PL_Rate_tag_UMa_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = PL_Rate_tag_UMa_Opt;

                                SL_Rate_tag_UMa_ZF_Fxd_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = SL_Rate_tag_UMa_ZF_Fxd;
                                SL_Rate_tag_UMa_ZF_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = SL_Rate_tag_UMa_ZF_Opt;
                                SL_Rate_tag_UMa_MRT_Fxd_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = SL_Rate_tag_UMa_MRT_Fxd;
                                SL_Rate_tag_UMa_MRT_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = SL_Rate_tag_UMa_MRT_Opt;
                                SL_Rate_tag_UMa_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = SL_Rate_tag_UMa_Opt;

                                Beam_tag_UMa_ZF_Fxd_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = Beam_tag_UMa_ZF_Fxd;
                                Beam_tag_UMa_ZF_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = Beam_tag_UMa_ZF_Opt;
                                Beam_tag_UMa_MRT_Fxd_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = Beam_tag_UMa_MRT_Fxd;
                                Beam_tag_UMa_MRT_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = Beam_tag_UMa_MRT_Opt;
                                Beam_tag_UMa_Opt_temp(Cnt_prm_trns_ant,Cnt_prm_rciv_num,Cnt_prm_trns_pwr,Cnt_sc_irs_rf_num,Cnt_sc_irs_pwr) = Beam_tag_UMa_Opt;

                                new_counter = new_counter + 1;
                                disp('| PT Ant Cnt| PT Pwr Cnt| PR Num Cnt| ST Num Cnt| ST Pwr Cnt|')
                                AAAA = [Cnt_prm_trns_ant Cnt_prm_trns_pwr Cnt_prm_rciv_num Cnt_sc_irs_rf_num Cnt_sc_irs_pwr];
                                disp(AAAA)
                            end
                        end
                    end
                end
            end

        new_counter_val = length(Prim_trans_ant1)*length(Prim_trans_powr_db1)*...
            length(Numb_prim_recievs1)*length(Sec_Tag_Numb1)*length(Sec_Tag_pwr_dB1);

        %% STORING DATA PERMANENTLY
        if new_counter_val == new_counter

            % counter
            expected_channels_cntr = expected_channels_cntr +1;

            Sum_Rate_tag_UMa_ZF_Fxd_perm = Sum_Rate_tag_UMa_ZF_Fxd_perm + Sum_Rate_tag_UMa_ZF_Fxd_temp;
            Sum_Rate_tag_UMa_ZF_Opt_perm = Sum_Rate_tag_UMa_ZF_Opt_perm + Sum_Rate_tag_UMa_ZF_Opt_temp;
            Sum_Rate_tag_UMa_MRT_Fxd_perm = Sum_Rate_tag_UMa_MRT_Fxd_perm + Sum_Rate_tag_UMa_MRT_Fxd_temp;
            Sum_Rate_tag_UMa_MRT_Opt_perm = Sum_Rate_tag_UMa_MRT_Opt_perm + Sum_Rate_tag_UMa_MRT_Opt_temp;
            Sum_Rate_tag_UMa_Opt_perm = Sum_Rate_tag_UMa_Opt_perm + Sum_Rate_tag_UMa_Opt_temp;

            PL_Rate_tag_UMa_ZF_Fxd_perm = PL_Rate_tag_UMa_ZF_Fxd_perm + PL_Rate_tag_UMa_ZF_Fxd_temp;
            PL_Rate_tag_UMa_ZF_Opt_perm = PL_Rate_tag_UMa_ZF_Opt_perm + PL_Rate_tag_UMa_ZF_Opt_temp;
            PL_Rate_tag_UMa_MRT_Fxd_perm = PL_Rate_tag_UMa_MRT_Fxd_perm + PL_Rate_tag_UMa_MRT_Fxd_temp;
            PL_Rate_tag_UMa_MRT_Opt_perm = PL_Rate_tag_UMa_MRT_Opt_perm + PL_Rate_tag_UMa_MRT_Opt_temp;
            PL_Rate_tag_UMa_Opt_perm = PL_Rate_tag_UMa_Opt_perm + PL_Rate_tag_UMa_Opt_temp;

            SL_Rate_tag_UMa_ZF_Fxd_perm = SL_Rate_tag_UMa_ZF_Fxd_perm + SL_Rate_tag_UMa_ZF_Fxd_temp;
            SL_Rate_tag_UMa_ZF_Opt_perm = SL_Rate_tag_UMa_ZF_Opt_perm + SL_Rate_tag_UMa_ZF_Opt_temp;
            SL_Rate_tag_UMa_MRT_Fxd_perm = SL_Rate_tag_UMa_MRT_Fxd_perm + SL_Rate_tag_UMa_MRT_Fxd_temp;
            SL_Rate_tag_UMa_MRT_Opt_perm = SL_Rate_tag_UMa_MRT_Opt_perm + SL_Rate_tag_UMa_MRT_Opt_temp;
            SL_Rate_tag_UMa_Opt_perm = SL_Rate_tag_UMa_Opt_perm + SL_Rate_tag_UMa_Opt_temp;

            Beam_tag_UMa_ZF_Fxd_perm = Beam_tag_UMa_ZF_Fxd_perm + Beam_tag_UMa_ZF_Fxd_temp;
            Beam_tag_UMa_ZF_Opt_perm = Beam_tag_UMa_ZF_Opt_perm + Beam_tag_UMa_ZF_Opt_temp;
            Beam_tag_UMa_MRT_Fxd_perm = Beam_tag_UMa_MRT_Fxd_perm + Beam_tag_UMa_MRT_Fxd_temp;
            Beam_tag_UMa_MRT_Opt_perm = Beam_tag_UMa_MRT_Opt_perm + Beam_tag_UMa_MRT_Opt_temp;
            Beam_tag_UMa_Opt_perm = Beam_tag_UMa_Opt_perm + Beam_tag_UMa_Opt_temp;

            X = sprintf('Total Channels Count: %d, Channels Used Count: %d',cntr_channels,expected_channels_cntr);
            disp(X)
            ABAB = [cntr_channels expected_channels_cntr];
            disp(ABAB)

            % Termination check
            if expected_channels_cntr >= expected_channels
                break
            end
        end

    catch ME
        continue;
    end

end

%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% PLOTTING
%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% %% PT ANTENNA NUMBER THRESHOLD NUMBER AS X-AXIS
% %% ------------------------------------------------------------------------
% Sum_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = Sum_Rate_tag_UMa_ZF_Fxd_perm(:,1,1,1,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_ZF_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = Sum_Rate_tag_UMa_MRT_Fxd_perm(:,1,1,1,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_MRT_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% 
% PL_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = PL_Rate_tag_UMa_ZF_Fxd_perm(:,1,1,1,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_ZF_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = PL_Rate_tag_UMa_MRT_Fxd_perm(:,1,1,1,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_MRT_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% 
% SL_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = SL_Rate_tag_UMa_ZF_Fxd_perm(:,1,1,1,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_ZF_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = SL_Rate_tag_UMa_MRT_Fxd_perm(:,1,1,1,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_MRT_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% 
% Beam_tag_UMa_ZF_Fxd_perm_v1(1,:) = Beam_tag_UMa_ZF_Fxd_perm(:,1,1,1,1)./expected_channels_cntr;
% Beam_tag_UMa_ZF_Opt_perm_v1(1,:) = Beam_tag_UMa_ZF_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% Beam_tag_UMa_MRT_Fxd_perm_v1(1,:) = Beam_tag_UMa_MRT_Fxd_perm(:,1,1,1,1)./expected_channels_cntr;
% Beam_tag_UMa_MRT_Opt_perm_v1(1,:) = Beam_tag_UMa_MRT_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% Beam_tag_UMa_Opt_perm_v1(1,:) = Beam_tag_UMa_Opt_perm(:,1,1,1,1)./expected_channels_cntr;
% 
% figure(17)
% plot(Prim_trans_ant1,Sum_Rate_tag_UMa_ZF_Fxd_perm_v1,'r-s')
% hold on 
% grid on
% plot(Prim_trans_ant1,Sum_Rate_tag_UMa_ZF_Opt_perm_v1,'r-<')
% plot(Prim_trans_ant1,Sum_Rate_tag_UMa_MRT_Fxd_perm_v1,'b-h')
% plot(Prim_trans_ant1,Sum_Rate_tag_UMa_MRT_Opt_perm_v1,'b-o')
% plot(Prim_trans_ant1,Sum_Rate_tag_UMa_Opt_perm_v1,'k-x')
% ylabel('Average sum-rate [bps/Hz]','Interpreter','latex')
% xlabel('$$N$$','Interpreter','latex')
% legend('Bch1a UMa','Bch1b UMa','Bch2a UMa','Bch2b UMa','Opt UMa','Interpreter','latex')




% %% PR NUMBER AS X-AXIS
% %% ------------------------------------------------------------------------
% Sum_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = Sum_Rate_tag_UMa_ZF_Fxd_perm(1,:,1,1,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_ZF_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = Sum_Rate_tag_UMa_MRT_Fxd_perm(1,:,1,1,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_MRT_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% 
% PL_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = PL_Rate_tag_UMa_ZF_Fxd_perm(1,:,1,1,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_ZF_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = PL_Rate_tag_UMa_MRT_Fxd_perm(1,:,1,1,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_MRT_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% 
% SL_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = SL_Rate_tag_UMa_ZF_Fxd_perm(1,:,1,1,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_ZF_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = SL_Rate_tag_UMa_MRT_Fxd_perm(1,:,1,1,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_MRT_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% 
% Beam_tag_UMa_ZF_Fxd_perm_v1(1,:) = Beam_tag_UMa_ZF_Fxd_perm(1,:,1,1,1)./expected_channels_cntr;
% Beam_tag_UMa_ZF_Opt_perm_v1(1,:) = Beam_tag_UMa_ZF_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% Beam_tag_UMa_MRT_Fxd_perm_v1(1,:) = Beam_tag_UMa_MRT_Fxd_perm(1,:,1,1,1)./expected_channels_cntr;
% Beam_tag_UMa_MRT_Opt_perm_v1(1,:) = Beam_tag_UMa_MRT_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% Beam_tag_UMa_Opt_perm_v1(1,:) = Beam_tag_UMa_Opt_perm(1,:,1,1,1)./expected_channels_cntr;
% 
% figure(17)
% plot(Numb_prim_recievs1,Sum_Rate_tag_UMa_ZF_Fxd_perm_v1,'r-s')
% hold on 
% grid on
% plot(Numb_prim_recievs1,Sum_Rate_tag_UMa_ZF_Opt_perm_v1,'r-<')
% plot(Numb_prim_recievs1,Sum_Rate_tag_UMa_MRT_Fxd_perm_v1,'b-h')
% plot(Numb_prim_recievs1,Sum_Rate_tag_UMa_MRT_Opt_perm_v1,'b-o')
% plot(Numb_prim_recievs1,Sum_Rate_tag_UMa_Opt_perm_v1,'k-x')
% ylabel('Average sum-rate [bps/Hz]','Interpreter','latex')
% xlabel('$$K$$','Interpreter','latex')
% legend('Bch1a UMa','Bch1b UMa','Bch2a UMa','Bch2b UMa','Opt UMa','Interpreter','latex')




%% PT POWER AS X-AXIS
%% ------------------------------------------------------------------------
Sum_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = Sum_Rate_tag_UMa_ZF_Fxd_perm(1,1,:,1,1)./expected_channels_cntr;
Sum_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_ZF_Opt_perm(1,1,:,1,1)./expected_channels_cntr;
Sum_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = Sum_Rate_tag_UMa_MRT_Fxd_perm(1,1,:,1,1)./expected_channels_cntr;
Sum_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_MRT_Opt_perm(1,1,:,1,1)./expected_channels_cntr;
Sum_Rate_tag_UMa_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_Opt_perm(1,1,:,1,1)./expected_channels_cntr;

PL_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = PL_Rate_tag_UMa_ZF_Fxd_perm(1,1,:,1,1)./expected_channels_cntr;
PL_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_ZF_Opt_perm(1,1,:,1,1)./expected_channels_cntr;
PL_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = PL_Rate_tag_UMa_MRT_Fxd_perm(1,1,:,1,1)./expected_channels_cntr;
PL_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_MRT_Opt_perm(1,1,:,1,1)./expected_channels_cntr;
PL_Rate_tag_UMa_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_Opt_perm(1,1,:,1,1)./expected_channels_cntr;

SL_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = SL_Rate_tag_UMa_ZF_Fxd_perm(1,1,:,1,1)./expected_channels_cntr;
SL_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_ZF_Opt_perm(1,1,:,1,1)./expected_channels_cntr;
SL_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = SL_Rate_tag_UMa_MRT_Fxd_perm(1,1,:,1,1)./expected_channels_cntr;
SL_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_MRT_Opt_perm(1,1,:,1,1)./expected_channels_cntr;
SL_Rate_tag_UMa_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_Opt_perm(1,1,:,1,1)./expected_channels_cntr;

Beam_tag_UMa_ZF_Fxd_perm_v1(1,:) = Beam_tag_UMa_ZF_Fxd_perm(1,1,:,1,1)./expected_channels_cntr;
Beam_tag_UMa_ZF_Opt_perm_v1(1,:) = Beam_tag_UMa_ZF_Opt_perm(1,1,:,1,1)./expected_channels_cntr;
Beam_tag_UMa_MRT_Fxd_perm_v1(1,:) = Beam_tag_UMa_MRT_Fxd_perm(1,1,:,1,1)./expected_channels_cntr;
Beam_tag_UMa_MRT_Opt_perm_v1(1,:) = Beam_tag_UMa_MRT_Opt_perm(1,1,:,1,1)./expected_channels_cntr;
Beam_tag_UMa_Opt_perm_v1(1,:) = Beam_tag_UMa_Opt_perm(1,1,:,1,1)./expected_channels_cntr;

figure(17)
plot(Prim_trans_powr_db1,Sum_Rate_tag_UMa_ZF_Fxd_perm_v1,'r-s')
hold on 
grid on
plot(Prim_trans_powr_db1,Sum_Rate_tag_UMa_ZF_Opt_perm_v1,'r-<')
plot(Prim_trans_powr_db1,Sum_Rate_tag_UMa_MRT_Fxd_perm_v1,'b-h')
plot(Prim_trans_powr_db1,Sum_Rate_tag_UMa_MRT_Opt_perm_v1,'b-o')
plot(Prim_trans_powr_db1,Sum_Rate_tag_UMa_Opt_perm_v1,'k-x')
ylabel('Average sum-rate [bps/Hz]','Interpreter','latex')
xlabel('$$P_{S}$$ [dBm]','Interpreter','latex')
legend('Bch1a UMa','Bch1b UMa','Bch2a UMa','Bch2b UMa','Opt UMa','Interpreter','latex')




% %% ST NUMBER AS X-AXIS
% %% ------------------------------------------------------------------------
% Sum_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = Sum_Rate_tag_UMa_ZF_Fxd_perm(1,1,1,:,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_ZF_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = Sum_Rate_tag_UMa_MRT_Fxd_perm(1,1,1,:,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_MRT_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% Sum_Rate_tag_UMa_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% 
% PL_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = PL_Rate_tag_UMa_ZF_Fxd_perm(1,1,1,:,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_ZF_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = PL_Rate_tag_UMa_MRT_Fxd_perm(1,1,1,:,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_MRT_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% PL_Rate_tag_UMa_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% 
% SL_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = SL_Rate_tag_UMa_ZF_Fxd_perm(1,1,1,:,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_ZF_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = SL_Rate_tag_UMa_MRT_Fxd_perm(1,1,1,:,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_MRT_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% SL_Rate_tag_UMa_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% 
% Beam_tag_UMa_ZF_Fxd_perm_v1(1,:) = Beam_tag_UMa_ZF_Fxd_perm(1,1,1,:,1)./expected_channels_cntr;
% Beam_tag_UMa_ZF_Opt_perm_v1(1,:) = Beam_tag_UMa_ZF_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% Beam_tag_UMa_MRT_Fxd_perm_v1(1,:) = Beam_tag_UMa_MRT_Fxd_perm(1,1,1,:,1)./expected_channels_cntr;
% Beam_tag_UMa_MRT_Opt_perm_v1(1,:) = Beam_tag_UMa_MRT_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% Beam_tag_UMa_Opt_perm_v1(1,:) = Beam_tag_UMa_Opt_perm(1,1,1,:,1)./expected_channels_cntr;
% 
% figure(17)
% plot(Sec_Tag_Numb1,Sum_Rate_tag_UMa_ZF_Fxd_perm_v1,'r-s')
% hold on 
% grid on
% plot(Sec_Tag_Numb1,Sum_Rate_tag_UMa_ZF_Opt_perm_v1,'r-<')
% plot(Sec_Tag_Numb1,Sum_Rate_tag_UMa_MRT_Fxd_perm_v1,'b-h')
% plot(Sec_Tag_Numb1,Sum_Rate_tag_UMa_MRT_Opt_perm_v1,'b-o')
% plot(Sec_Tag_Numb1,Sum_Rate_tag_UMa_Opt_perm_v1,'k-x')
% ylabel('Average sum-rate [bps/Hz]','Interpreter','latex')
% xlabel('$$L$$','Interpreter','latex')
% legend('Bch1a UMa','Bch1b UMa','Bch2a UMa','Bch2b UMa','Opt UMa','Interpreter','latex')
% 


% %% ST POWER AS X-AXIS
% %% ------------------------------------------------------------------------
% Sum_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = Sum_Rate_tag_UMa_ZF_Fxd_perm(1,1,1,1,:)./expected_channels_cntr;
% Sum_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_ZF_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% Sum_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = Sum_Rate_tag_UMa_MRT_Fxd_perm(1,1,1,1,:)./expected_channels_cntr;
% Sum_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_MRT_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% Sum_Rate_tag_UMa_Opt_perm_v1(1,:) = Sum_Rate_tag_UMa_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% 
% PL_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = PL_Rate_tag_UMa_ZF_Fxd_perm(1,1,1,1,:)./expected_channels_cntr;
% PL_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_ZF_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% PL_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = PL_Rate_tag_UMa_MRT_Fxd_perm(1,1,1,1,:)./expected_channels_cntr;
% PL_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_MRT_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% PL_Rate_tag_UMa_Opt_perm_v1(1,:) = PL_Rate_tag_UMa_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% 
% SL_Rate_tag_UMa_ZF_Fxd_perm_v1(1,:) = SL_Rate_tag_UMa_ZF_Fxd_perm(1,1,1,1,:)./expected_channels_cntr;
% SL_Rate_tag_UMa_ZF_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_ZF_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% SL_Rate_tag_UMa_MRT_Fxd_perm_v1(1,:) = SL_Rate_tag_UMa_MRT_Fxd_perm(1,1,1,1,:)./expected_channels_cntr;
% SL_Rate_tag_UMa_MRT_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_MRT_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% SL_Rate_tag_UMa_Opt_perm_v1(1,:) = SL_Rate_tag_UMa_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% 
% Beam_tag_UMa_ZF_Fxd_perm_v1(1,:) = Beam_tag_UMa_ZF_Fxd_perm(1,1,1,1,:)./expected_channels_cntr;
% Beam_tag_UMa_ZF_Opt_perm_v1(1,:) = Beam_tag_UMa_ZF_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% Beam_tag_UMa_MRT_Fxd_perm_v1(1,:) = Beam_tag_UMa_MRT_Fxd_perm(1,1,1,1,:)./expected_channels_cntr;
% Beam_tag_UMa_MRT_Opt_perm_v1(1,:) = Beam_tag_UMa_MRT_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% Beam_tag_UMa_Opt_perm_v1(1,:) = Beam_tag_UMa_Opt_perm(1,1,1,1,:)./expected_channels_cntr;
% 
% figure(17)
% plot(Sec_Tag_pwr_dB1,Sum_Rate_tag_UMa_ZF_Fxd_perm_v1,'r-s')
% hold on 
% grid on
% plot(Sec_Tag_pwr_dB1,Sum_Rate_tag_UMa_ZF_Opt_perm_v1,'r-<')
% plot(Sec_Tag_pwr_dB1,Sum_Rate_tag_UMa_MRT_Fxd_perm_v1,'b-h')
% plot(Sec_Tag_pwr_dB1,Sum_Rate_tag_UMa_MRT_Opt_perm_v1,'b-o')
% plot(Sec_Tag_pwr_dB1,Sum_Rate_tag_UMa_Opt_perm_v1,'k-x')
% ylabel('Average sum-rate [bps/Hz]','Interpreter','latex')
% xlabel('$$P_{l}$$ [dBm]','Interpreter','latex')
% legend('Bch1a UMa','Bch1b UMa','Bch2a UMa','Bch2b UMa','Opt UMa','Interpreter','latex')









