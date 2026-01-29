function [Alpha_value_AF] = PrimBeamformerDesign(lambda_opt_AF1,...
    delta_P_L_set_AF,delta_S_k_set_AF,Weigth_P_l_set_AF,...
    Weigth_S_k_set_AF,fi_Refl_Co_tag_AF,DS_Chls_PR_AF,...
    DS_Chls_SR_AF,DS_Chls_Tag_AF,Tag_Dl_Chls_AF,Tag_SR_Chls_AF,...
    xi_DS_Dl_In_AF,xi_DS_Tk_TR_In_AF,kap_S_l_AF,kap_k_l_AF,...
    kap_l_R_AF,kap_k_R_AF,xi_DS_Tk_Dl_In_AF,xi_DS_TR_In_AF,...
    Number_PR_AF,Number_Tags_RIS_AF)

%% ------------------------------------------------------------------------
%% CHANNEL ABSOLUTES
Not_abs_h_sl_AF=abs(DS_Chls_PR_AF);
Not_abs_h_sr_AF=abs(DS_Chls_SR_AF);
Not_abs_g_sk_AF=abs(DS_Chls_Tag_AF);
Not_abs_g_kl_AF=abs(Tag_Dl_Chls_AF);
Not_abs_g_kr_AF=abs(Tag_SR_Chls_AF);
Not_abs_delta_P_L_set_AF=abs(delta_P_L_set_AF);
Not_abs_delta_S_k_set_AF=abs(delta_S_k_set_AF);

%% ------------------------------------------------------------------------
%% Precalculation needed for components of Alpha

%% l component
[row1,col1]=size(Not_abs_h_sl_AF);
direct_link_set_PR_notabs = zeros(Number_PR_AF,col1);
direct_link_set_PR_abs = zeros(Number_PR_AF,col1,col1);
backscatter_link_set_PR_notabs = zeros(Number_PR_AF,col1);
backscatter_link_set_PR_abs = zeros(Number_PR_AF,col1,col1);

for count_PR = 1:Number_PR_AF
    direct_link_set_PR_notabs(count_PR,:) = (Not_abs_h_sl_AF(count_PR,:)');
    direct_link_set_PR_abs(count_PR,:,:) = (Not_abs_h_sl_AF(count_PR,:)'*Not_abs_h_sl_AF(count_PR,:));

    for count_ST = 1: Number_Tags_RIS_AF

        fi_Refl_Co_tag_AF1 = fi_Refl_Co_tag_AF(count_ST,:); 
        Not_abs_g_kl_AF1(1,:) = Not_abs_g_kl_AF(count_ST,count_PR,:); 
        Not_abs_g_sk_AF1(:,:) = Not_abs_g_sk_AF(count_ST,:,:);

        backscatter_link_set_PR_notabs(count_PR,:) = backscatter_link_set_PR_notabs(count_PR,:) + Not_abs_g_kl_AF1*diag(sqrt(fi_Refl_Co_tag_AF1))*Not_abs_g_sk_AF1';% sqrt(fi_Refl_Co_tag_AF(count_ST)).*Not_abs_g_kl_AF(count_ST,count_PR)*((Not_abs_g_sk_AF(count_ST,:)));
        backscatter_link_set_PR_absa(1,:,:) = ((Not_abs_g_kl_AF1*diag(fi_Refl_Co_tag_AF1))*(Not_abs_g_kl_AF1*diag(fi_Refl_Co_tag_AF1))')*Not_abs_g_sk_AF1*Not_abs_g_sk_AF1';% fi_Refl_Co_tag_AF(count_ST).*(Not_abs_g_kl_AF(count_ST,count_PR)^2).*((Not_abs_g_sk_AF(count_ST,:)'*Not_abs_g_sk_AF(count_ST,:)));
        backscatter_link_set_PR_abs(count_PR,:,:) = backscatter_link_set_PR_abs(count_PR,:,:) + backscatter_link_set_PR_absa;
    end

end




for l_counter_AF=1:Number_PR_AF
    A_P_1l_AF(l_counter_AF,:)= Not_abs_delta_P_L_set_AF(l_counter_AF,1).*Weigth_P_l_set_AF(l_counter_AF,1).*((Not_abs_h_sl_AF(l_counter_AF,:)')+backscatter_link_set_PR_notabs(l_counter_AF,:)');%

    B_P_1l_AF_sub(l_counter_AF,:,:)=(Not_abs_delta_P_L_set_AF(l_counter_AF,1)^2).*Weigth_P_l_set_AF(l_counter_AF,1).*direct_link_set_PR_abs(l_counter_AF,:,:).*xi_DS_Dl_In_AF;

    B_P_2l_AF_sub112 = zeros(1,col1,col1);

    for sub_l_counter_AF=1:Number_PR_AF
        direct_link_set_PR_abs1(:,:) = direct_link_set_PR_abs(l_counter_AF,:,:);
        backscatter_link_set_PR_abs1(:,:) = backscatter_link_set_PR_abs(l_counter_AF,:,:);

        direct_link_set_PR_abs2(:,:) = direct_link_set_PR_abs(sub_l_counter_AF,:,:);
        backscatter_link_set_PR_abs2(:,:) = backscatter_link_set_PR_abs(sub_l_counter_AF,:,:);

        if norm(direct_link_set_PR_abs2+backscatter_link_set_PR_abs2) > norm(direct_link_set_PR_abs1+backscatter_link_set_PR_abs1)
            B_P_2l_AF_sub1(sub_l_counter_AF,:,:)=((Not_abs_delta_P_L_set_AF(sub_l_counter_AF,1)^2).*Weigth_P_l_set_AF(sub_l_counter_AF,1).*1).*(direct_link_set_PR_abs2+backscatter_link_set_PR_abs2);
        else
            B_P_2l_AF_sub1(sub_l_counter_AF,:,:)=((Not_abs_delta_P_L_set_AF(sub_l_counter_AF,1)^2).*Weigth_P_l_set_AF(sub_l_counter_AF,1).*kap_S_l_AF).*(direct_link_set_PR_abs2+backscatter_link_set_PR_abs2);
        end

        B_P_2l_AF_sub112a(1,:,:) = B_P_2l_AF_sub1(sub_l_counter_AF,:,:);
        B_P_2l_AF_sub112 = B_P_2l_AF_sub112 +  B_P_2l_AF_sub112a;
    end

    B_P_2l_AF_sub1abc(1,:,:) = B_P_2l_AF_sub1(l_counter_AF,:,:);
    B_P_2l_AF(l_counter_AF,:,:)=(B_P_2l_AF_sub112-B_P_2l_AF_sub1abc); 

    B_P_2l_AF_sub11(l_counter_AF,:,:)=((Not_abs_delta_P_L_set_AF(l_counter_AF,1)^2).*Weigth_P_l_set_AF(l_counter_AF,1).*1).*(direct_link_set_PR_abs1+backscatter_link_set_PR_abs1);%

    B_P_3l_AF_sub1(l_counter_AF,:,:)= ((Not_abs_delta_P_L_set_AF(l_counter_AF,1)^2).*Weigth_P_l_set_AF(l_counter_AF,1).*1).*(direct_link_set_PR_abs1+backscatter_link_set_PR_abs1).*kap_k_l_AF;

    B_P_3l_AF_sub2(l_counter_AF,:,:)= ((Not_abs_delta_P_L_set_AF(l_counter_AF,1)^2).*Weigth_P_l_set_AF(l_counter_AF,1).*1).*(direct_link_set_PR_abs1+backscatter_link_set_PR_abs1).*xi_DS_Tk_Dl_In_AF;
end


B_P_3l_AF1 = zeros(col1,col1);
B_P_3l_AF2 = zeros(col1,col1);
B_P_1l_AF = zeros(col1,col1);

for l_counter_AF=1:Number_PR_AF
    B_P_3l_AF_sub1aaa(:,:) = B_P_3l_AF_sub1(l_counter_AF,:,:);
    B_P_3l_AF_sub2aaa(:,:) = B_P_3l_AF_sub2(l_counter_AF,:,:);
    B_P_1l_AF_subaaa(:,:) = B_P_1l_AF_sub(l_counter_AF,:,:);

    B_P_3l_AF1 = B_P_3l_AF1 + B_P_3l_AF_sub1aaa;
    B_P_3l_AF2 = B_P_3l_AF2 + B_P_3l_AF_sub2aaa;
    B_P_1l_AF = B_P_1l_AF + B_P_1l_AF_subaaa;
end
B_P_4l_AF=B_P_2l_AF_sub11;

%% k component
[row1,col1] = size(Not_abs_h_sr_AF);
direct_link_set_ST_notabs = zeros(1,col1);
direct_link_set_ST_abs = zeros(col1,col1);
backscatter_link_set_ST_notabs = zeros(Number_Tags_RIS_AF,col1);
backscatter_link_set_ST_abs = zeros(Number_Tags_RIS_AF,col1,col1);


direct_link_set_ST_notabs = (Not_abs_h_sr_AF);
direct_link_set_ST_abs = (Not_abs_h_sr_AF'*Not_abs_h_sr_AF);

for count_ST = 1: Number_Tags_RIS_AF

    fi_Refl_Co_tag_AF1 = (fi_Refl_Co_tag_AF(count_ST,:));  
    Not_abs_g_kr_AF1 = Not_abs_g_kr_AF(count_ST,:);   
    Not_abs_g_sk_AF1(:,:) = (Not_abs_g_sk_AF(count_ST,:,:));

    backscatter_link_set_ST_notabs(count_ST,:) = Not_abs_g_kr_AF1*diag(sqrt(fi_Refl_Co_tag_AF1))*Not_abs_g_sk_AF1';% sqrt(fi_Refl_Co_tag_AF(count_ST)).*Not_abs_g_kr_AF(count_ST)*(Not_abs_g_sk_AF(count_ST,:));
    backscatter_link_set_ST_abs(count_ST,:,:) = (Not_abs_g_kr_AF1*diag(fi_Refl_Co_tag_AF1))*(Not_abs_g_kr_AF1*diag(fi_Refl_Co_tag_AF1))'*Not_abs_g_sk_AF1*Not_abs_g_sk_AF1';% fi_Refl_Co_tag_AF(count_ST).*(Not_abs_g_kr_AF(count_ST)^2)*(Not_abs_g_sk_AF(count_ST,:)'*Not_abs_g_sk_AF(count_ST,:));
end

A_P_2l_AF = zeros(1,col1);
B_P_5l_AF = zeros(1,col1,col1);

for count_ST = 1: Number_Tags_RIS_AF
    A_P_2l_AF(1,:) = A_P_2l_AF(1,:) + Not_abs_delta_S_k_set_AF(count_ST).*Weigth_S_k_set_AF(count_ST).*backscatter_link_set_ST_notabs(count_ST,:);

    backscatter_link_set_ST_absdddd(1,:,:) = backscatter_link_set_ST_abs(count_ST,:,:);
    B_P_5l_AF(1,:,:) = B_P_5l_AF(1,:,:) + (Not_abs_delta_S_k_set_AF(count_ST)^2).*Weigth_S_k_set_AF(count_ST).*backscatter_link_set_ST_absdddd;
end


B_P_2l_AF_sub112 = zeros(1,col1,col1);

for k_counter=1:Number_Tags_RIS_AF
    for sub_DL_k_counter=1:Number_Tags_RIS_AF
        backscatter_link_set_ST_abs1(:,:) = backscatter_link_set_ST_abs(k_counter,:,:);
        backscatter_link_set_ST_abs2(:,:) = backscatter_link_set_ST_abs(sub_DL_k_counter,:,:);

        if norm(backscatter_link_set_ST_abs2) > norm(backscatter_link_set_ST_abs1)
            SuIC_comp_tag_AF(sub_DL_k_counter,:,:)=(backscatter_link_set_ST_abs2.*1);
        else
            SuIC_comp_tag_AF(sub_DL_k_counter,:,:)=(backscatter_link_set_ST_abs2.*kap_k_R_AF);
        end

        B_P_2l_AF_sub112a(1,:,:) = SuIC_comp_tag_AF(sub_DL_k_counter,:,:);
        B_P_2l_AF_sub112 = B_P_2l_AF_sub112 +  B_P_2l_AF_sub112a;

    end


    B_P_6l_AF_sub(k_counter,:,:) = B_P_2l_AF_sub112 - SuIC_comp_tag_AF(k_counter,:,:);
end


B_P_6l_AF = zeros(col1,col1);
B_P_7l_AF_sub = zeros(col1,col1);
B_P_7l_AF = zeros(col1,col1);
B_P_8l_AF = zeros(col1,col1);
B_P_9l_AF = zeros(col1,col1);
sumsum = zeros(col1,col1);


for k_counter=1:Number_Tags_RIS_AF
    B_P_6l_AF_subaaaa(:,:) = B_P_6l_AF_sub(k_counter,:,:);
    backscatter_link_set_ST_absadadada(:,:) = backscatter_link_set_ST_abs(k_counter,:,:);

    B_P_6l_AF = B_P_6l_AF + (Not_abs_delta_S_k_set_AF(k_counter)^2).*Weigth_S_k_set_AF(k_counter).*B_P_6l_AF_subaaaa;
    B_P_7l_AF_sub = B_P_7l_AF_sub + backscatter_link_set_ST_absadadada.*xi_DS_Tk_TR_In_AF;
    B_P_8l_AF = B_P_8l_AF + (Not_abs_delta_S_k_set_AF(k_counter)^2).*Weigth_S_k_set_AF(k_counter).*direct_link_set_ST_abs.*xi_DS_TR_In_AF;
    sumsum = sumsum + backscatter_link_set_ST_absadadada;
end

for k_counter=1:Number_Tags_RIS_AF
    B_P_9l_AF = B_P_9l_AF + kap_l_R_AF.*(Not_abs_delta_S_k_set_AF(k_counter)^2).*Weigth_S_k_set_AF(k_counter).*(direct_link_set_ST_abs+sumsum);
    B_P_7l_AF = B_P_7l_AF + (Not_abs_delta_S_k_set_AF(k_counter)^2).*Weigth_S_k_set_AF(k_counter).*B_P_7l_AF_sub;
end


%% ------------------------------------------------------------------------
%% Alpha Calculation Final Step

for l_counter_AF=1:Number_PR_AF

    B_P_2l_AFqq(:,:) = B_P_2l_AF(l_counter_AF,:,:);
    B_P_4l_AFqq(:,:) = B_P_4l_AF(l_counter_AF,:,:);
    B_P_5l_AFqq(:,:) = B_P_5l_AF(1,:,:);

    denum_All_21 = B_P_1l_AF + B_P_2l_AFqq + B_P_3l_AF1 + B_P_3l_AF2 + B_P_4l_AFqq + ...
        B_P_5l_AFqq + B_P_6l_AF + B_P_7l_AF + B_P_8l_AF + B_P_9l_AF;

    Alpha_value_AF(l_counter_AF,:)=(abs((A_P_1l_AF(l_counter_AF)+A_P_2l_AF)*pinv(denum_All_21+(lambda_opt_AF1).*(eye(size(denum_All_21))))));
end










