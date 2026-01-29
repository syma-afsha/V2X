function[X_vec_fnd] = rootfindingmethod(Vect_Comp_A,Matx_Comp_B,Matx_Comp_C,...
    Num_prm_recvs,Sc_IRS_pwr_W,SBSNs_Fxd_Ref_Co123erer)

% Newton root finding function
inpt_X_vl = SBSNs_Fxd_Ref_Co123erer.*ones(1,Num_prm_recvs); %  10^25.*rand(1,Num_prm_recvs);%   
n_itr = 10^3;
tol_nded = 10^-3;

Counter_i = 1;

while Counter_i <= n_itr

    fnct_val = real(therootfunction(Vect_Comp_A,Matx_Comp_B,Matx_Comp_C,inpt_X_vl,Sc_IRS_pwr_W));
    fnct_dif_val = real(therootfunctiondiff(Vect_Comp_A,Matx_Comp_B,Matx_Comp_C,inpt_X_vl));

    Step_size = fnct_val./fnct_dif_val;
    prev_inpt_X_vl = inpt_X_vl;
    inpt_X_vl = inpt_X_vl + Step_size'; %  fnct_val'; % inpt_X_vl - 10^-3.*Step_size'; %   

    if abs(prev_inpt_X_vl(1) - inpt_X_vl(1)) < tol_nded % prev_inpt_X_vl == inpt_X_vl %  abs(Step_size) < tol_nded %
        
        %disp([prev_inpt_X_vl'  inpt_X_vl'])
        % i=1;
        break;
    else
        Counter_i = Counter_i + 1;
    end
end

X_vec_fnd = inpt_X_vl;

end


% main function used 
function[funct_value]= therootfunction(Vect_Comp_A,Matx_Comp_B,Matx_Comp_C,input_X_val,Sc_IRS_pwr_W)

% funct_value = Sc_IRS_pwr_W - ((input_X_val.^(1/2))*diag(Vect_Comp_A)*(input_X_val.^(1/2))') ...
%     + ((input_X_val.^(3/4))*Matx_Comp_B*(input_X_val.^(3/4))') ...
%     + ((input_X_val)*Matx_Comp_C*(input_X_val)');

funct_value = Sc_IRS_pwr_W - ((input_X_val)*diag(Vect_Comp_A)*(input_X_val)') ...
    + ((input_X_val.^(3/2))*Matx_Comp_B*(input_X_val.^(3/2))') ...
    + ((input_X_val.^2)*Matx_Comp_C*(input_X_val.^2)');

% funct_value = Sc_IRS_pwr_W./(Vect_Comp_A' + (Matx_Comp_B*(input_X_val.^(1/2))')...
%     + (Matx_Comp_C*(input_X_val)')); 

end


% Differential function used 
function[funct_diff_value]= therootfunctiondiff(Vect_Comp_A,Matx_Comp_B,Matx_Comp_C,input_X_val)

% funct_diff_value = (Vect_Comp_A)' ...
%     + (3/2).*(Matx_Comp_B*(input_X_val.^(1/2))') ...
%     + 2.*(Matx_Comp_C*(input_X_val)');

funct_diff_value = 2.*(Vect_Comp_A'*(input_X_val)') ...
    + 3.*((input_X_val)*Matx_Comp_B*(input_X_val)') ...
    + 4.*((input_X_val.^2)*Matx_Comp_C*(input_X_val.^2)');

end

