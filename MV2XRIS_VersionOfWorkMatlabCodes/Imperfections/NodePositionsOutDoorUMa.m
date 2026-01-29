function[PNSN_Node_X_axis,PNSN_Node_Y_axis,PNSN_Node_Z_axis,...
    SBSN_Node_X_axis,SBSN_Node_Y_axis,SBSN_Node_Z_axis]=NodePositionsOutDoorUMa(...
    PT_SR_min_central_radius_m,PT_SR_max_central_radius_m,...
    PT_SR_centre_point_x_axis_m,PT_SR_centre_point_y_axis_m,...
    PT_SR_centre_point_z_axis_m,Number_PNSN,Number_SBSN,...
    Maximum_height_SN,Minimum_height_SN,Maximum_height_PN,...
    Minimum_height_PN,Sec_reader_max_radius,Sec_reader_min_radius)


%% GEOGRAPHICAL LOCATION OF THE SNs AND THE PT/SR GENERATION
radius_All_PNSNs=PT_SR_min_central_radius_m+(PT_SR_max_central_radius_m-PT_SR_min_central_radius_m).*(rand(Number_PNSN,1));
radius_All_SBSNs=PT_SR_min_central_radius_m+(PT_SR_max_central_radius_m-PT_SR_min_central_radius_m).*(rand(Number_SBSN,1));

Angle_PNSNs=0+((2*pi)-0).*rand(Number_PNSN,1);
Angle_SBSNs=0+((2*pi)-0).*rand(Number_SBSN,1);

x_axis_All_PNSNs=PT_SR_centre_point_x_axis_m+(radius_All_PNSNs.*cos(Angle_PNSNs));
x_axis_All_SBSNs=PT_SR_centre_point_x_axis_m+(radius_All_SBSNs.*cos(Angle_SBSNs));

y_axis_All_PNSNs=PT_SR_centre_point_y_axis_m+(radius_All_PNSNs.*sin(Angle_PNSNs));
y_axis_All_SBSNs=PT_SR_centre_point_y_axis_m+(radius_All_SBSNs.*sin(Angle_SBSNs));

z_axis_All_PNSNs=Minimum_height_PN+(Maximum_height_PN-Minimum_height_PN).*rand(Number_PNSN,1);
z_axis_All_SBSNs=Minimum_height_SN+(Maximum_height_SN-Minimum_height_SN).*rand(Number_SBSN,1);

PNSN_Node_X_axis=x_axis_All_PNSNs(1:Number_PNSN,1);
PNSN_Node_Y_axis=y_axis_All_PNSNs(1:Number_PNSN,1);
PNSN_Node_Z_axis=z_axis_All_PNSNs(1:Number_PNSN,1);

SBSN_Node_X_axis=x_axis_All_SBSNs(1:Number_SBSN,1);
SBSN_Node_Y_axis=y_axis_All_SBSNs(1:Number_SBSN,1);
SBSN_Node_Z_axis=z_axis_All_SBSNs(1:Number_SBSN,1);


% % DISPLAYING POSITIONS OF ALL DEVICES
% figure(1)
% plot3(PT_SR_centre_point_x_axis_m,PT_SR_centre_point_y_axis_m,PT_SR_centre_point_z_axis_m,'bs')
% hold on
% grid on
% plot3(SBSN_Node_X_axis,SBSN_Node_Y_axis,SBSN_Node_Z_axis,'ko')
% plot3(PNSN_Node_X_axis,PNSN_Node_Y_axis,PNSN_Node_Z_axis,'r<')
% xlabel('Distance (x-axis) [m]','Interpreter','LaTex')
% ylabel('Distance (y-axis) [m]','Interpreter','LaTex')
% zlabel('Distance (z-axis) [m]','Interpreter','LaTex')
% legend('PT/SR: $$D_{s}$$/$$T_{r}$$','PR: $$D_{m,g}$$','ST: $$T_{l}$$','Interpreter','LaTex')





