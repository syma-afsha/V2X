function[funct_value]= RefCotherootfunction(Matx_Comp_A,Matx_Comp_B,Matx_Comp_C,input_X_val,Sc_IRS_pwr_W)

funct_value = ((input_X_val.^(1/2))*Matx_Comp_A*(input_X_val.^(1/2))') ...
    + ((input_X_val.^(3/4))*Matx_Comp_B*(input_X_val.^(3/4))') ...
    + ((input_X_val)*Matx_Comp_C*(input_X_val)') - Sc_IRS_pwr_W;

end