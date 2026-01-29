function [Weight_P_L_Set_found,Weight_S_K_Set_found] = WMMSEWeigthDesign(...
    P_S_l_WLF,delta_P_L_set_WLF,delta_S_k_set_WLF,fi_Refl_Co_tag_WLF,...
    DS_Chls_PR_WLF,DS_Chls_Tag_WLF,Tag_Dl_Chls_WLF,Tag_SR_Chls_WLF,...
    Number_PR_WLF,Number_Tags_RIS_WLF)
  
Not_abs_h_sl_WLF=(DS_Chls_PR_WLF);
Not_abs_g_sk_WLF=(DS_Chls_Tag_WLF);
Not_abs_g_kl_WLF=(Tag_Dl_Chls_WLF);
Not_abs_g_kr_WLF=(Tag_SR_Chls_WLF);

%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% %%
%%                              DELTA P L SET                            %%
%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% %%
direct_link_set_PR = zeros(1,Number_PR_WLF);
backscatter_link_set_PR = zeros(Number_Tags_RIS_WLF,Number_PR_WLF);

for count_PR = 1:Number_PR_WLF
    direct_link_set_PR(count_PR) = (abs(Not_abs_h_sl_WLF(count_PR,:))*abs(P_S_l_WLF(count_PR,:))');

    for count_ST = 1: Number_Tags_RIS_WLF
        fi_Refl_Co_tag_WLF1 = diag(sqrt(fi_Refl_Co_tag_WLF(count_ST,:)));
        Not_abs_g_kl_WLF1(1,:) = Not_abs_g_kl_WLF(count_ST,count_PR,:);
        Not_abs_g_sk_WLF1(:,:) = Not_abs_g_sk_WLF(count_ST,:,:);
        P_S_l_WLF1 = abs(P_S_l_WLF(count_PR,:));

        backscatter_link_set_PR(count_ST,count_PR) = Not_abs_g_kl_WLF1*fi_Refl_Co_tag_WLF1*Not_abs_g_sk_WLF1'*P_S_l_WLF1';%   sqrt(fi_Refl_Co_tag_WLF(count_ST)).*abs(Not_abs_g_kl_WLF(count_ST,count_PR))*((abs(Not_abs_g_sk_WLF(count_ST,:))*abs(P_S_l_WLF(count_PR,:))'));
    end

end

for DL_L_counter=1:Number_PR_WLF  
   E_P_L_WLF(DL_L_counter,1)=(delta_P_L_set_WLF(DL_L_counter)).*(direct_link_set_PR(DL_L_counter)+sum(backscatter_link_set_PR(:,DL_L_counter)));% (delta_P_L_set_WLF(DL_L_counter)).*sqrt(P_S_l_WLF(DL_L_counter,1)).*(Not_abs_h_sl_WLF(DL_L_counter,1)+sum(sqrt(fi_Refl_Co_tag_WLF).*Not_abs_g_sk_WLF.*Not_abs_g_kl_WLF(DL_L_counter,:)'));    
end

Error_P_L_set=1-E_P_L_WLF;

Weight_P_L_Set_found=1./abs(Error_P_L_set);
%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% %%
%%                              DELTA S K SET                            %%
%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% %%
backscatter_link_set_ST = zeros(Number_Tags_RIS_WLF,Number_PR_WLF);

for count_PR = 1:Number_PR_WLF
    for count_ST = 1: Number_Tags_RIS_WLF
        fi_Refl_Co_tag_WLF1 = diag(sqrt(fi_Refl_Co_tag_WLF(count_ST,:)));
        Not_abs_g_kr_WLF1 = Not_abs_g_kr_WLF(count_ST,:);
        Not_abs_g_sk_WLF1(:,:) = Not_abs_g_sk_WLF(count_ST,:,:);
        P_S_l_WLF1 = P_S_l_WLF(count_PR,:);

        backscatter_link_set_ST(count_ST,count_PR) = Not_abs_g_kr_WLF1*fi_Refl_Co_tag_WLF1*Not_abs_g_sk_WLF1'*P_S_l_WLF1';% sqrt(fi_Refl_Co_tag_WLF(count_ST)).*abs(Not_abs_g_kr_WLF(count_ST))*(abs(Not_abs_g_sk_WLF(count_ST,:))*abs(P_S_l_WLF(count_PR,:))');
    end
end

E_S_K_WLF= (delta_S_k_set_WLF).*sum(backscatter_link_set_ST,2);% ((delta_S_k_set_WLF).*sqrt(fi_Refl_Co_tag_WLF).*Not_abs_g_sk_WLF.*Not_abs_g_kr_WLF).*sum(sqrt(P_S_l_WLF));

Error_S_K_set=1-E_S_K_WLF;

Weight_S_K_Set_found=1./abs(Error_S_K_set);



