function [Delta_P_L_Set_found,Delta_S_K_Set_found] = ReceiveFilterDesign(...
    P_S_l_DLF,fi_Refl_Co_tag_DLF,DS_Chls_PR_DLF,DS_Chls_SR_DLF,...
    DS_Chls_Tag_DLF,Tag_Dl_Chls_DLF,Tag_SR_Chls_DLF,xi_DS_Dl_In_DLF,...
    xi_DS_Tk_TR_In_DLF,kap_S_l_DLF,kap_k_l_DLF,kap_l_R_DLF,kap_k_R_DLF,...
    xi_DS_Tk_Dl_In_DLF,xi_DS_TR_In_DLF,Number_PR_DLF,...
    Number_Tags_RIS_DLF,var_PR_In_DLF,var_SR_In_DLF)

Not_abs_h_sl_DLF=abs(DS_Chls_PR_DLF);
Not_abs_g_sk_DLF=abs(DS_Chls_Tag_DLF);
Not_abs_g_kl_DLF=abs(Tag_Dl_Chls_DLF);
Not_abs_g_kr_DLF=abs(Tag_SR_Chls_DLF);
Not_abs_h_sr_DLF=abs(DS_Chls_SR_DLF);

%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% %%
%%                              DELTA P L SET                            %%
%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% %%
direct_link_set_PR_notabs = zeros(1,Number_PR_DLF);
direct_link_set_PR_abs = zeros(1,Number_PR_DLF);
backscatter_link_set_PR_notabs = zeros(Number_PR_DLF,Number_Tags_RIS_DLF);
backscatter_link_set_PR_abs = zeros(Number_PR_DLF,Number_Tags_RIS_DLF);

for count_PR = 1:Number_PR_DLF
    direct_link_set_PR_notabs(count_PR) = (Not_abs_h_sl_DLF(count_PR,:)*abs(P_S_l_DLF(count_PR,:))');
    direct_link_set_PR_abs(count_PR) = (Not_abs_h_sl_DLF(count_PR,:)*abs(P_S_l_DLF(count_PR,:))')^2;

    for count_ST = 1: Number_Tags_RIS_DLF
        Not_abs_g_kl_DLF1(1,:) = Not_abs_g_kl_DLF(count_ST,count_PR,:);
        Not_abs_g_sk_DLF1(:,:) = Not_abs_g_sk_DLF(count_ST,:,:);
        ref_daig = diag(sqrt(fi_Refl_Co_tag_DLF(count_ST,:)));
        P_S_l_DLF1(1,:) = abs(P_S_l_DLF(count_PR,:));

        backscatter_link_set_PR_notabs(count_PR,count_ST) = Not_abs_g_kl_DLF1*ref_daig*Not_abs_g_sk_DLF1'*P_S_l_DLF1';% 
        backscatter_link_set_PR_abs(count_PR,count_ST) = abs(Not_abs_g_kl_DLF1*ref_daig*Not_abs_g_sk_DLF1'*P_S_l_DLF1')^2;% fi_Refl_Co_tag_DLF(count_ST).*(Not_abs_g_kl_DLF(count_ST,count_PR)^2)*((Not_abs_g_sk_DLF(count_ST,:)*abs(P_S_l_DLF(count_PR,:))'))^2;
    end

end


for DL_L_counter=1:Number_PR_DLF
    Num_P_L_DLF(DL_L_counter,1) = direct_link_set_PR_notabs(DL_L_counter) + sum(backscatter_link_set_PR_notabs(DL_L_counter,:));
    
     for sub_l_counter=1:Number_PR_DLF
        if (direct_link_set_PR_abs(sub_l_counter) + sum(backscatter_link_set_PR_abs(sub_l_counter,:))) > (direct_link_set_PR_abs(DL_L_counter) + sum(backscatter_link_set_PR_abs(DL_L_counter,:)))
            SuIC_comp(sub_l_counter)=((direct_link_set_PR_abs(sub_l_counter) + sum(backscatter_link_set_PR_abs(sub_l_counter,:))).*1);
        else
            SuIC_comp(sub_l_counter)=((direct_link_set_PR_abs(sub_l_counter) + sum(backscatter_link_set_PR_abs(sub_l_counter,:))).*kap_S_l_DLF);
        end
     end   
    
    A_P_L_DLF(DL_L_counter,1)=(sum(SuIC_comp)-SuIC_comp(DL_L_counter));

    B_P_L_DLF1(DL_L_counter,1)=sum(backscatter_link_set_PR_abs(DL_L_counter,:)).*kap_k_l_DLF;
    B_P_L_DLF2(DL_L_counter,1)=sum(backscatter_link_set_PR_abs(DL_L_counter,:)).*xi_DS_Tk_Dl_In_DLF;
    C_P_L_DLF(DL_L_counter,1)=(direct_link_set_PR_abs(DL_L_counter) + sum(backscatter_link_set_PR_abs(DL_L_counter,:)));
end

D_P_L_DLF=direct_link_set_PR_abs.*xi_DS_Dl_In_DLF; 

Delta_P_L_Set_found=abs(Num_P_L_DLF./(A_P_L_DLF+B_P_L_DLF1+B_P_L_DLF2+C_P_L_DLF+D_P_L_DLF'+var_PR_In_DLF));

%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% %%
%%                              DELTA S K SET                            %%
%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% %%
direct_link_set_ST_notabs = 0;
direct_link_set_ST_abs = 0;
backscatter_link_set_ST_notabs = zeros(Number_Tags_RIS_DLF,Number_PR_DLF);
backscatter_link_set_ST_abs = zeros(Number_Tags_RIS_DLF,Number_PR_DLF);

for count_PR = 1:Number_PR_DLF
    direct_link_set_ST_notabs = direct_link_set_ST_notabs + (Not_abs_h_sr_DLF*abs(P_S_l_DLF(count_PR,:))');
    direct_link_set_ST_abs = direct_link_set_ST_abs + (Not_abs_h_sr_DLF*abs(P_S_l_DLF(count_PR,:))')^2;

    for count_ST = 1: Number_Tags_RIS_DLF

        fi_Refl_Co_tag_DLF1 = diag(sqrt(fi_Refl_Co_tag_DLF(count_ST)));
        Not_abs_g_kr_DLF1 = Not_abs_g_kr_DLF(count_ST,:);
        Not_abs_g_sk_DLF1(:,:) = Not_abs_g_sk_DLF(count_ST,:,:);
        P_S_l_DLF1 = abs(P_S_l_DLF(count_PR,:));

        backscatter_link_set_ST_notabs(count_ST,count_PR) = Not_abs_g_kr_DLF1*fi_Refl_Co_tag_DLF1*Not_abs_g_sk_DLF1'*P_S_l_DLF1';% sqrt(fi_Refl_Co_tag_DLF(count_ST)).*Not_abs_g_kr_DLF(count_ST)*(Not_abs_g_sk_DLF(count_ST,:)*abs(P_S_l_DLF(count_PR,:))')^2;
        backscatter_link_set_ST_abs(count_ST,count_PR) = abs(Not_abs_g_kr_DLF1*fi_Refl_Co_tag_DLF1*Not_abs_g_sk_DLF1'*P_S_l_DLF1')^(2);%fi_Refl_Co_tag_DLF(count_ST).*(Not_abs_g_kr_DLF(count_ST)^2)*(Not_abs_g_sk_DLF(count_ST,:)*abs(P_S_l_DLF(count_PR,:))')^2;
    end

end


num_S_K_DLF=sum(backscatter_link_set_ST_notabs,2);

A_S_K_DLF=(direct_link_set_ST_abs+sum(backscatter_link_set_ST_abs,2)).*kap_l_R_DLF;
B_S_K_DLF=sum(backscatter_link_set_ST_abs,2);
C_S_K_DLF=direct_link_set_ST_abs.*xi_DS_TR_In_DLF;


for DL_k_counter=1:Number_Tags_RIS_DLF
    for sub_DL_k_counter=1:Number_Tags_RIS_DLF
        if (sum(backscatter_link_set_ST_abs(sub_DL_k_counter,:))) > (sum(backscatter_link_set_ST_abs(DL_k_counter,:)))
            SuIC_comp_tag_DLF(sub_DL_k_counter,1)=(sum(backscatter_link_set_ST_abs(sub_DL_k_counter,:))).*1;
        else
            SuIC_comp_tag_DLF(sub_DL_k_counter,1)=(sum(backscatter_link_set_ST_abs(sub_DL_k_counter,:))).*kap_k_R_DLF;
        end
    end
    D_S_K_DLF(DL_k_counter,1)=sum(SuIC_comp_tag_DLF)-SuIC_comp_tag_DLF(DL_k_counter,1);
end

E_S_K_DLF=sum(backscatter_link_set_ST_abs,2).*xi_DS_Tk_TR_In_DLF;%sum(P_S_l_DLF).*sum(fi_Refl_Co_tag_DLF.*abs_g_sk_DLF.*abs_g_kr_DLF.*xi_DS_Tk_TR_In_DLF);

Delta_S_K_Set_found=abs(num_S_K_DLF./(A_S_K_DLF+B_S_K_DLF+C_S_K_DLF+D_S_K_DLF+E_S_K_DLF+var_SR_In_DLF));



