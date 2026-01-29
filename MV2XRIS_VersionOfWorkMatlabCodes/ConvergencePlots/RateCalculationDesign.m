function [Rate_l_tag_TR,Rate_k_tag_TR] = RateCalculationDesign(...
    fi_Refl_Co_tag_TR,abs_h_sl_TR,abs_h_sr_TR,abs_g_sk_TR,abs_g_kl_TR,...
    abs_g_kr_TR,kap_S_l_TR,kap_k_l_TR,kap_l_TR,kap_k_TR,...
    xi_DS_Tk_Dl_In_TR,xi_DS_Tk_TR_In_TR,xi_DS_Dl_In_TR,...
    xi_DS_TR_In_TR,P_SL_l_TR,Number_Tags_RIS_TR,...
    Number_PR_TR,var_PR_In_TR,var_SR_In_TR)
%% ------------------------------------------------------------------------
%% PRIMARY RECEIVER SNR AND RATE
direct_link_set_PR = zeros(1,Number_PR_TR);
backscatter_link_set_PR = zeros(Number_Tags_RIS_TR,Number_PR_TR);

for count_PR = 1:Number_PR_TR
    direct_link_set_PR(count_PR) = (abs_h_sl_TR(count_PR,:)*abs(P_SL_l_TR(count_PR,:))')^2;

    for count_ST = 1: Number_Tags_RIS_TR
        fi_Refl_Co_tag_TR1 = diag(fi_Refl_Co_tag_TR(count_ST,:));
        abs_g_kl_TR1(1,:) = abs_g_kl_TR(count_ST,count_PR,:);
        abs_g_sk_TR1(:,:) = abs_g_sk_TR(count_ST,:,:);
        P_SL_l_TR1 = abs(P_SL_l_TR(count_PR,:));

        backscatter_link_set_PR(count_ST,count_PR) = abs(abs_g_kl_TR1*fi_Refl_Co_tag_TR1*abs_g_sk_TR1'*P_SL_l_TR1')^2;% fi_Refl_Co_tag_TR(count_ST).*(abs_g_kl_TR(count_ST,count_PR)^2)*((abs_g_sk_TR(count_ST,:)*abs(P_SL_l_TR(count_PR,:))'))^2;
    end

end


SuIC_comp = zeros(1,Number_PR_TR);

for l_counter=1:Number_PR_TR
    % SuIC for l signals
    for sub_l_counter=1:Number_PR_TR
        if (direct_link_set_PR(sub_l_counter) + sum(backscatter_link_set_PR(:,sub_l_counter))) > (direct_link_set_PR(l_counter) +sum(backscatter_link_set_PR(:,l_counter))) 
            SuIC_comp(sub_l_counter)=((direct_link_set_PR(sub_l_counter) +sum(backscatter_link_set_PR(:,sub_l_counter))).*1);
        else
            SuIC_comp(sub_l_counter)=((direct_link_set_PR(sub_l_counter) +sum(backscatter_link_set_PR(:,sub_l_counter))).*kap_S_l_TR);
        end
    end

    sub_B_2(l_counter,1)=(sum(SuIC_comp)-SuIC_comp(l_counter));
    % sum for main component for numerator l
    sum_bc_tag1(l_counter,1)=direct_link_set_PR(l_counter)+sum(backscatter_link_set_PR(:,l_counter));
    % Distortion noise s to k to l
    sum_bc_tag2(l_counter,1)=sum(backscatter_link_set_PR(:,l_counter).*xi_DS_Tk_Dl_In_TR);
    % SuIC for k signals
    sum_bc_tag3(l_counter,1)=sum(backscatter_link_set_PR(:,l_counter).*kap_k_l_TR);
end

% desired signal
num_l=sum_bc_tag1;
% direct link distortion noise
A_l=direct_link_set_PR.*xi_DS_Dl_In_TR;

B_l=sub_B_2;
C_l=sum_bc_tag2;
D_l=sum_bc_tag3;

% SNR of each l signal
FTPARandRefCo_SNR_l_tag=num_l./(A_l'+B_l+C_l+D_l+var_PR_In_TR);

Rate_l_tag_TR=log2(1+FTPARandRefCo_SNR_l_tag);

%% ------------------------------------------------------------------------
%% SECONDARY RECEIVER SNR AND RATE
direct_link_set_ST = 0;
backscatter_link_set_ST = zeros(Number_Tags_RIS_TR,Number_PR_TR);

for count_PR = 1:Number_PR_TR
    direct_link_set_ST = direct_link_set_ST + (abs_h_sr_TR*abs(P_SL_l_TR(count_PR,:))')^2;

    for count_ST = 1: Number_Tags_RIS_TR
        fi_Refl_Co_tag_TR1 = diag(fi_Refl_Co_tag_TR(count_ST,:));
        abs_g_kr_TR1 = abs_g_kr_TR(count_ST,:); 
        abs_g_sk_TR1(:,:) = abs_g_sk_TR(count_ST,:,:); 
        P_SL_l_TR1 = abs(P_SL_l_TR(count_PR,:));

        backscatter_link_set_ST(count_ST,count_PR) = abs(abs_g_kr_TR1*fi_Refl_Co_tag_TR1*abs_g_sk_TR1'*P_SL_l_TR1')^2;% fi_Refl_Co_tag_TR(count_ST).*(abs_g_kr_TR(count_ST)^2)*(abs_g_sk_TR(count_ST,:)*abs(P_SL_l_TR(count_PR,:))')^2;
    end

end

% desired signal
num_k=sum(backscatter_link_set_ST,2);
% direct link distortion noise
C_k= direct_link_set_ST.*xi_DS_TR_In_TR;
% BC distortion noise
D_k=sum(sum(backscatter_link_set_ST.*xi_DS_Tk_TR_In_TR,2)); 



% SuIC for tag signals 
SuIC_comp_tag = zeros(1,Number_Tags_RIS_TR);

for k_counter=1:Number_Tags_RIS_TR
    for sub_k_counter=1:Number_Tags_RIS_TR
        if (sum(backscatter_link_set_ST(sub_k_counter,:))) > (sum(backscatter_link_set_ST(k_counter,:)))
            SuIC_comp_tag(sub_k_counter)=(sum(backscatter_link_set_ST(sub_k_counter,:).*1));
        else
            SuIC_comp_tag(sub_k_counter)=(sum(backscatter_link_set_ST(sub_k_counter,:).*kap_k_TR));
        end
    end
    A_k(k_counter) = sum(SuIC_comp_tag) - SuIC_comp_tag(k_counter);
end

% SuIC of l signals 
B_k=(direct_link_set_ST+sum(backscatter_link_set_ST,2)).*kap_l_TR;

% SNR of each tag signal
FTPARandRefCo_SNR_k_tag=num_k./(A_k'+B_k+C_k+D_k+var_SR_In_TR);

Rate_k_tag_TR=log2(1+FTPARandRefCo_SNR_k_tag);







