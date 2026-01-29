function [SSN_RefCo123,SSN_pwr123] = RefCoandPwrCalculation(Prm_Trns_Sec_IRS_Chnl,...
    Prm_trns_bemfomr_pi,Mach_Ant_resist,EH_Crcut_lod,Idelty_fact,diode_therm_volt,...
    mult_stag,Sc_IRS_pwr_W,Sec_IRS_Num,Num_prm_recvs,ST_ant,PR_ant)

Comp_A_sub1 = ((mult_stag^2)*(Mach_Ant_resist^2))./(4*EH_Crcut_lod*((Idelty_fact*diode_therm_volt)^2));
Comp_B_sub1 = ((mult_stag^2)*(Mach_Ant_resist^3))./(32*EH_Crcut_lod*((Idelty_fact*diode_therm_volt)^4));
Comp_C_sub1 = ((mult_stag^2)*(Mach_Ant_resist^4))./(1024*EH_Crcut_lod*((Idelty_fact*diode_therm_volt)^6));

Mat_A_sub1 = diag(Comp_A_sub1*ones(1,Num_prm_recvs));
Mat_B_sub1 = diag(Comp_B_sub1*ones(1,Num_prm_recvs));
Mat_C_sub1 = diag(Comp_C_sub1*ones(1,Num_prm_recvs));

X_vec_fnd = ALGOHatRefCorootfindingmethod(Mat_A_sub1,Mat_B_sub1,Mat_C_sub1,...
    Sc_IRS_pwr_W,Num_prm_recvs);

X_vec_fnd(isnan(X_vec_fnd)) = 0;
X_vec_fnd(isinf(X_vec_fnd)) = 0;


X_vec_fnd = X_vec_fnd.^(1/4);

cnt_cnt = 0;

for Count_IRS = 1:Sec_IRS_Num

    Prm_Trns_Sec_IRS_Chnl1(:,:) = Prm_Trns_Sec_IRS_Chnl(Count_IRS,:,:);

    Comp_A_sub2 =[];
    Comp_B_sub2 =[];

    

    for count_pt_bem = 1:Num_prm_recvs

        cnt_cnt = cnt_cnt + 1;
        
        Prm_trns_bemfomr_pi1(1,:) = abs(Prm_trns_bemfomr_pi(count_pt_bem,:));

        % if count_pt_bem == 1
        %     a = 1; b = ST_ant * count_pt_bem; c = 1; d = PR_ant*count_pt_bem;
        % else
        %     a=b+1; b = ST_ant*count_pt_bem; c=d+1; d = PR_ant * count_pt_bem;
        % end

        Comp_A_sub2(count_pt_bem,:) = (Prm_trns_bemfomr_pi1*Prm_Trns_Sec_IRS_Chnl1);
        % Comp_B_sub2(c:d,1) = X_vec_fnd(count_pt_bem)*ones(PR_ant,1);

    end

    set_fnd = pinv(Comp_A_sub2)*X_vec_fnd';%*Comp_B_sub2;%     Comp_B_sub2'*pinv(Comp_A_sub2);%  
    big_set_fnd = set_fnd*set_fnd';%    set_fnd'*set_fnd;%        

    Theta_found = diag(eye(size(big_set_fnd)) - big_set_fnd);

    Theta_found1 = min(Theta_found,ones(size(Theta_found)));

    Theta_found2 = max(Theta_found1,zeros(size(Theta_found1)));


    if max(Theta_found2) <= 0 || max(Theta_found2) >= 1
        SSN_RefCo123(Count_IRS,:) = zeros(size(Theta_found2))';
        SSN_pwr123(Count_IRS) = 0;
    else
        SSN_RefCo123(Count_IRS,:) = Theta_found2';
        SSN_pwr123(Count_IRS) = Sc_IRS_pwr_W;
    end

end

