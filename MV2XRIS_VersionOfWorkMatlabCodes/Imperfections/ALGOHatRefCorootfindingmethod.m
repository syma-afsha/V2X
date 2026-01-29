function [X_vec_fnd] = ALGOHatRefCorootfindingmethod(Matx_Comp_A,Matx_Comp_B,...
    Matx_Comp_C,Sc_IRS_pwr_W,num_pr)

% Newton root finding function -10
inpt_X_vl = 10^-24.*rand(1,num_pr);  %The size of the matrix needs to specified
n_itr = 10^4;
%tol_nded = 10^-3;

Counter_i = 1;

while Counter_i <= n_itr

    fnct_val = real(RefCotherootfunction(Matx_Comp_A,Matx_Comp_B,Matx_Comp_C,...
        inpt_X_vl,Sc_IRS_pwr_W));
    fnct_dif_val = real(RefCotherootfunctiondiff(Matx_Comp_A,Matx_Comp_B,Matx_Comp_C,inpt_X_vl));

    Step_size = fnct_val./(fnct_dif_val);
    prev_inpt_X_vl = inpt_X_vl;
    inpt_X_vl = inpt_X_vl - 10^-3.*Step_size'; % fnct_val'; % 

    if norm(prev_inpt_X_vl) == norm(inpt_X_vl) % abs(prev_inpt_X_vl - inpt_X_vl) < tol_nded % abs(Step_size) < tol_nded %
        
        %disp([prev_inpt_X_vl'  inpt_X_vl'])
        % i=1;
        break;
    else
        Counter_i = Counter_i + 1;
    end
end

X_vec_fnd = inpt_X_vl;

end



