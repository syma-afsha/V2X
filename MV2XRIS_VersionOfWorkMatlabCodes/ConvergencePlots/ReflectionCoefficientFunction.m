function[Opt_Ref_Co_function]=ReflectionCoefficientFunction(ST_SR_Chnl_gen,...
    PT_ST_Chnl_gen,ST_PR_Chnl_gen,SBSNs_Fxd_Ref_Co123,Num_PNSN,Num_SBSN,...
    Rc_Flt_l_Set,Rc_Flt_m_g_Set,wgth_m_g,wgth_l,Match_Antenna_resistance,...
    EH_Circuit_load,Idelaity_factor,diode_thermal_voltage,L_index_use,...
    W_Bemfmer123,P_l_W_use)

mult_stag =4;
Num_PNSN_fnd=length(wgth_m_g);


%%%%%% --------------------------------------------------------------------

% Components for the root finding methond
% Comp_A_sub1 = ((mult_stag^2)*(Mach_Ant_resist^2))./(32*EH_Crcut_lod*((Idelty_fact*diode_therm_volt)^2));
% Comp_B_sub1 = ((mult_stag^2)*(Mach_Ant_resist^3))./(512*EH_Crcut_lod*((Idelty_fact*diode_therm_volt)^4));
% Comp_C_sub1 = ((mult_stag^2)*(Mach_Ant_resist^4))./(8388608*EH_Crcut_lod*((Idelty_fact*diode_therm_volt)^6));

Comp_A_sub1 = ((mult_stag^2)*(Match_Antenna_resistance^2))./(4*EH_Circuit_load*((Idelaity_factor*diode_thermal_voltage)^2));
Comp_B_sub1 = ((mult_stag^2)*(Match_Antenna_resistance^3))./(32*EH_Circuit_load*((Idelaity_factor*diode_thermal_voltage)^4));
Comp_C_sub1 = ((mult_stag^2)*(Match_Antenna_resistance^4))./(1024*EH_Circuit_load*((Idelaity_factor*diode_thermal_voltage)^6));

count_pt_bem = 0;

for users_counterj = 1:Num_PNSN
    count_pt_bem=count_pt_bem+1;
    New_A_set(count_pt_bem,:) = Comp_A_sub1*(abs(PT_ST_Chnl_gen(L_index_use,:)*W_Bemfmer123(users_counterj,:)')^4);
    New_B_set(count_pt_bem,:) = Comp_B_sub1*(abs(PT_ST_Chnl_gen(L_index_use,:)*W_Bemfmer123(users_counterj,:)')^6);
    New_C_set(count_pt_bem,:) = Comp_C_sub1*(abs(PT_ST_Chnl_gen(L_index_use,:)*W_Bemfmer123(users_counterj,:)')^8);
end




% Vect_Comp_A = Comp_A_sub1.*ones(1,Num_PNSN_fnd);
% Matx_Comp_B = diag(Comp_B_sub1.*ones(1,Num_PNSN_fnd));
% Matx_Comp_C = diag(Comp_C_sub1.*ones(1,Num_PNSN_fnd));

Vect_Comp_A = New_A_set;
Matx_Comp_B = diag(New_B_set);
Matx_Comp_C = diag(New_C_set);


X_vec_fnd = rootfindingmethod(Vect_Comp_A,Matx_Comp_B,Matx_Comp_C,...
    Num_PNSN_fnd,P_l_W_use,SBSNs_Fxd_Ref_Co123);


% count_pt_bem = 0;
% for group_counterj = 1:Num_of_grps_fxd
%     for users_counterj = 1:size(Grp_Us_Idx_fxd,2)
%         if Grp_Us_Idx_fxd(group_counterj,users_counterj) ~= 0
%             count_pt_bem=count_pt_bem+1;
%                 New_A_set(count_pt_bem,:) = (abs(PT_ST_Chnl_gen(L_index_use,:)*W_Bemfmer123(Grp_Us_Idx_fxd(group_counterj,users_counterj),:)'));
%         end
%     end
% end

found_Sec_IRS_Co_ef = 1-real((X_vec_fnd));% 1-real((X_vec_fnd)/(diag(New_A_set))*(X_vec_fnd')); % 1-(New_A_set'*(X_vec_fnd.^(1/4))').^(1/2); % 1-abs(New_A_set/(X_vec_fnd.^(1/4))); % (X_vec_fnd*pinv(New_A_set)); % 1-real(diag(New_A_set)/(X_vec_fnd.^(1/4))).^(2); % 



Opt_Ref_Co_function = found_Sec_IRS_Co_ef(1);
