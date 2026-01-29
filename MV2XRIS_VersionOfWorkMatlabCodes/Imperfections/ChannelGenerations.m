function[ST_SR_Channel_generated,PT_ST_Channel_generated,...
    PT_PR_Channel_generated,PT_SR_Channel_generated,...
    ST_PR_Channel_generated]=ChannelGenerations(PT_PR_Pathloss_db,...
    PT_ST_Pathloss_db,PT_SR_Pathloss_db,ST_PR_Pathloss_db,ST_SR_Pathloss_db,...
    PT_PR_racian_factor,PT_SR_racian_factor,...
    PT_ST_racian_factor,ST_PR_racian_factor,ST_SR_racian_factor,...
    CSI_PT_PR_imperfection_variance,CSI_PT_SR_imperfection_variance,...
    CSI_PT_ST_imperfection_variance,CSI_ST_PR_imperfection_variance,...
    CSI_ST_SR_imperfection_variance,Number_SBSN123,Number_PNSN123,...
    Number_PT_Antennas,covar_val,Doppl,...
    device_ST_SR_attenuation_W,device_PT_ST_attenuation_W,...
    device_PT_PR_attenuation_W,device_PT_SR_attenuation_W,...
    device_ST_PR_attenuation_W,freq_use,Gr_use,Gt_use,c_use,irs_ele,v_use,t_use)

fd = (((v_use*10^3)./(3.6*10^3))*(freq_use))./c_use;
bj_use = fd*(t_use*(10^-3))*2*pi;
v_fnd_fcto = besselj(0,bj_use);

% v_fnd_fcto = v_use;

%% LARGE-SCALE FADING GENERATION
% Reference_distance_used=1; % 1 metre reference distance
lambl = c_use./(4.*pi.*freq_use);

ST_SR_large_Scale_fad_var=sqrt((10.^(-ST_SR_Pathloss_db./10))./2); 
PT_ST_large_Scale_fad_var=sqrt((10.^(-PT_ST_Pathloss_db./10))./2);   
PT_PR_large_Scale_fad_var=sqrt((10.^(-PT_PR_Pathloss_db./10))./2);  
PT_SR_large_Scale_fad_var=sqrt((10.^(-PT_SR_Pathloss_db./10))./2);  
ST_PR_large_Scale_fad_var=sqrt((10.^(-ST_PR_Pathloss_db./10))./2);  


% ST_SR_large_Scale_fad_var=sqrt(device_ST_SR_attenuation_W.*(lambl.*Gr_use.*Gt_use)).*sqrt((10.^(-ST_SR_Pathloss_db./10))./2); 
% PT_ST_large_Scale_fad_var=sqrt(device_PT_ST_attenuation_W.*(lambl.*Gr_use.*Gt_use)).*sqrt((10.^(-PT_ST_Pathloss_db./10))./2);   
% PT_PR_large_Scale_fad_var=sqrt(device_PT_PR_attenuation_W.*(lambl.*Gr_use.*Gt_use)).*sqrt((10.^(-PT_PR_Pathloss_db./10))./2);  
% PT_SR_large_Scale_fad_var=sqrt(device_PT_SR_attenuation_W.*(lambl.*Gr_use.*Gt_use)).*sqrt((10.^(-PT_SR_Pathloss_db./10))./2);  
% ST_PR_large_Scale_fad_var=sqrt(device_ST_PR_attenuation_W.*(lambl.*Gr_use.*Gt_use)).*sqrt((10.^(-ST_PR_Pathloss_db./10))./2);  


%% SMALL-SCALE FADING GENERATION
% ST_SR_small_scale_fad=(sqrt(ST_SR_racian_factor./(1+ST_SR_racian_factor)).*(ones(Number_SBSN123,1)))+(sqrt(1./(1+ST_SR_racian_factor)).*sqrt(1-CSI_ST_SR_imperfection_variance).*((rand(Number_SBSN123,1)) + 1j*(rand(Number_SBSN123,1))));
% PT_ST_small_scale_fad=(sqrt(PT_ST_racian_factor./(1+PT_ST_racian_factor)).*(ones(Number_SBSN123,Number_PT_Antennas)))+(sqrt(1./(1+PT_ST_racian_factor)).*sqrt(1-CSI_PT_ST_imperfection_variance).*((rand(Number_SBSN123,Number_PT_Antennas)) + 1j*(rand(Number_SBSN123,Number_PT_Antennas))));
% PT_PR_small_scale_fad=(sqrt(PT_PR_racian_factor./(1+PT_PR_racian_factor)).*(ones(Number_PNSN123,Number_PT_Antennas)))+(sqrt(1./(1+PT_PR_racian_factor)).*sqrt(1-CSI_PT_PR_imperfection_variance).*((rand(Number_PNSN123,Number_PT_Antennas)) + 1j*(rand(Number_PNSN123,Number_PT_Antennas))));
% PT_SR_small_scale_fad=(sqrt(PT_SR_racian_factor./(1+PT_SR_racian_factor)).*(ones(1,Number_PT_Antennas)))+(sqrt(1./(1+PT_SR_racian_factor)).*sqrt(1-CSI_PT_SR_imperfection_variance).*((rand(1,Number_PT_Antennas)) + 1j*(rand(1,Number_PT_Antennas))));
% ST_PR_small_scale_fad=(sqrt(ST_PR_racian_factor./(1+ST_PR_racian_factor)).*(ones(Number_SBSN123,Number_PNSN123)))+(sqrt(1./(1+ST_PR_racian_factor)).*sqrt(1-CSI_ST_PR_imperfection_variance).*((rand(Number_SBSN123,Number_PNSN123)) + 1j*(rand(Number_SBSN123,Number_PNSN123))));
% .*sqrt(1/2)


ST_SR_small_scale_fad=(sqrt(ST_SR_racian_factor./(1+ST_SR_racian_factor)).*(ones(Number_SBSN123,irs_ele)))+(sqrt(1./(1+ST_SR_racian_factor)).*sqrt(1-CSI_ST_SR_imperfection_variance).*sqrt(1/2).*((rand(Number_SBSN123,irs_ele)) + 1j*(rand(Number_SBSN123,irs_ele))));
%sqrt(v_use.^2).*
PT_ST_small_scale_fad=(sqrt(PT_ST_racian_factor./(1+PT_ST_racian_factor)).*(ones(Number_SBSN123,Number_PT_Antennas,irs_ele)))+(sqrt(1./(1+PT_ST_racian_factor)).*sqrt(1-CSI_PT_ST_imperfection_variance).*sqrt(1/2).*((rand(Number_SBSN123,Number_PT_Antennas,irs_ele)) + 1j*(rand(Number_SBSN123,Number_PT_Antennas,irs_ele))));
%sqrt(v_use.^2).*
PT_PR_small_scale_fad=(sqrt(PT_PR_racian_factor./(1+PT_PR_racian_factor)).*(ones(Number_PNSN123,Number_PT_Antennas)))+(sqrt(1./(1+PT_PR_racian_factor)).*sqrt(1-CSI_PT_PR_imperfection_variance).*sqrt(1/2).*sqrt(v_fnd_fcto.^2).*((rand(Number_PNSN123,Number_PT_Antennas)) + 1j*(rand(Number_PNSN123,Number_PT_Antennas))));
PT_SR_small_scale_fad=(sqrt(PT_SR_racian_factor./(1+PT_SR_racian_factor)).*(ones(1,Number_PT_Antennas)))+(sqrt(1./(1+PT_SR_racian_factor)).*sqrt(1-CSI_PT_SR_imperfection_variance).*sqrt(1/2).*((rand(1,Number_PT_Antennas)) + 1j*(rand(1,Number_PT_Antennas))));
% sqrt(v_use.^2).*
ST_PR_small_scale_fad=(sqrt(ST_PR_racian_factor./(1+ST_PR_racian_factor)).*(ones(Number_SBSN123,Number_PNSN123,irs_ele)))+(sqrt(1./(1+ST_PR_racian_factor)).*sqrt(1-CSI_ST_PR_imperfection_variance).*sqrt(1/2).*sqrt(v_fnd_fcto.^2).*((rand(Number_SBSN123,Number_PNSN123,irs_ele)) + 1j*(rand(Number_SBSN123,Number_PNSN123,irs_ele))));



% %correlated channels
% rho_times_Tx=covar_val*ones(Number_PNSN123,Number_PNSN123);
% rho_times_Tx=rho_times_Tx-diag(diag(rho_times_Tx))+diag(ones(1,Number_PNSN123));
% 
% rho_times_Rx=covar_val*ones(Number_PT_Antennas,Number_PT_Antennas);
% rho_times_Rx=rho_times_Rx-diag(diag(rho_times_Rx))+diag(ones(1,Number_PT_Antennas));
% 
% mimochannel = comm.MIMOChannel('SampleRate',50,'MaximumDopplerShift',...
%     Doppl,'SpatialCorrelationSpecification','Separate Tx Rx', ...
%     'TransmitCorrelationMatrix',rho_times_Tx,'ReceiveCorrelationMatrix',...
%     rho_times_Rx,'PathGainsOutputPort',1);
% 
% [y_rec,pathGains] = mimochannel(ones(1,Number_PNSN123));
% save_them(1:Number_PNSN123,1:Number_PT_Antennas)=pathGains;
% PT_PR_small_scale_fad=(sqrt(PT_PR_racian_factor./(1+PT_PR_racian_factor)).*(ones(Number_PNSN123,Number_PT_Antennas)))+(sqrt(1./(1+PT_PR_racian_factor)).*sqrt(1-CSI_PT_PR_imperfection_variance).*sqrt(1/2).*save_them);

%% TOTAL CHANNEL CREATED

ST_SR_Channel_generated = [];
PT_ST_Channel_generated = [];
ST_PR_Channel_generated = [];
PT_PR_Channel_generated = [];

for ST_cnt = 1:Number_SBSN123

    ST_SR_Channel_generated(ST_cnt,:) = ST_SR_large_Scale_fad_var(ST_cnt).*ST_SR_small_scale_fad(ST_cnt,:);
    PT_ST_Channel_generated(ST_cnt,:,:) = PT_ST_large_Scale_fad_var(ST_cnt).*PT_ST_small_scale_fad(ST_cnt,:,:);

    for PR_cnt = 1:Number_PNSN123
        ST_PR_Channel_generated(ST_cnt,PR_cnt,:) = ST_PR_large_Scale_fad_var(ST_cnt,PR_cnt).*ST_PR_small_scale_fad(ST_cnt,PR_cnt,:);
    end
end

for PR_cnt = 1:Number_PNSN123
    PT_PR_Channel_generated(PR_cnt,:) = PT_PR_large_Scale_fad_var(PR_cnt).*PT_PR_small_scale_fad(PR_cnt,:);
end

PT_SR_Channel_generated = PT_SR_large_Scale_fad_var.*PT_SR_small_scale_fad;






