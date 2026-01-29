function[funct_diff_value]= RefCotherootfunctiondiff(Matx_Comp_A,Matx_Comp_B,...
    Matx_Comp_C,input_X_val)

funct_diff_value = diag(Matx_Comp_A) ...
    + (6/4).*(Matx_Comp_B*(input_X_val.^(1/2))') ...
    + 2.*(Matx_Comp_C*(input_X_val)');

end

%*(input_X_val.^(-1/2))