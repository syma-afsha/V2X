function[ST_SR_distances_m,PT_ST_distances_m,PT_PR_distances_m,...
    ST_PR_distances_m,PT_SR_distances_m,PT_PR_angle,...
    ST_SR_2Ddistances_m,PT_ST_2Ddistances_m,PT_PR_2Ddistances_m,...
    ST_PR_2Ddistances_m,PT_SR_2Ddistances_m]=...
    InternodesDistancesOutDoorUMa(Number_SBSN,...
    PT_SR_centre_point_x_axis_m,PT_SR_centre_point_y_axis_m,...
    PT_SR_centre_point_z_axis_m,SBSN_Node_X_axis,...
    SBSN_Node_Y_axis,SBSN_Node_Z_axis,PNSN_Node_X_axis,...
    PNSN_Node_Y_axis,PNSN_Node_Z_axis,...
    PT_SR_interAntenna_distance_x_axis,...
    PT_SR_interAntenna_distance_y_axis,...
    PT_SR_interAntenna_distance_z_axis)

%% INTERNODE DISTANCES REQUIRED
ST_SR_distances_m=sqrt(((SBSN_Node_X_axis-(PT_SR_centre_point_x_axis_m+PT_SR_interAntenna_distance_x_axis)).^2)+((SBSN_Node_Y_axis-(PT_SR_centre_point_y_axis_m+PT_SR_interAntenna_distance_y_axis)).^2)+((SBSN_Node_Z_axis-(PT_SR_centre_point_z_axis_m+PT_SR_interAntenna_distance_z_axis)).^2));
PT_ST_distances_m=sqrt(((SBSN_Node_X_axis-PT_SR_centre_point_x_axis_m).^2)+((SBSN_Node_Y_axis-PT_SR_centre_point_y_axis_m).^2)+((SBSN_Node_Z_axis-PT_SR_centre_point_z_axis_m).^2));
PT_PR_distances_m=sqrt(((PNSN_Node_X_axis-PT_SR_centre_point_x_axis_m).^2)+((PNSN_Node_Y_axis-PT_SR_centre_point_y_axis_m).^2)+((PNSN_Node_Z_axis-PT_SR_centre_point_z_axis_m).^2));
PT_SR_distances_m=sqrt(((PT_SR_centre_point_x_axis_m-PT_SR_interAntenna_distance_x_axis)^2)+((PT_SR_centre_point_y_axis_m-PT_SR_interAntenna_distance_y_axis)^2)+((PT_SR_centre_point_z_axis_m-PT_SR_interAntenna_distance_z_axis)^2));

ST_SR_2Ddistances_m=sqrt(((SBSN_Node_X_axis-(PT_SR_centre_point_x_axis_m+PT_SR_interAntenna_distance_x_axis)).^2)+((SBSN_Node_Y_axis-(PT_SR_centre_point_y_axis_m+PT_SR_interAntenna_distance_y_axis)).^2));
PT_ST_2Ddistances_m=sqrt(((SBSN_Node_X_axis-PT_SR_centre_point_x_axis_m).^2)+((SBSN_Node_Y_axis-PT_SR_centre_point_y_axis_m).^2));
PT_PR_2Ddistances_m=sqrt(((PNSN_Node_X_axis-PT_SR_centre_point_x_axis_m).^2)+((PNSN_Node_Y_axis-PT_SR_centre_point_y_axis_m).^2));
PT_SR_2Ddistances_m=sqrt(((PT_SR_centre_point_x_axis_m-PT_SR_interAntenna_distance_x_axis)^2)+((PT_SR_centre_point_y_axis_m-PT_SR_interAntenna_distance_y_axis)^2));


for ST_counters=1:Number_SBSN
    ST_PR_distances_m(ST_counters,:)=sqrt(((PNSN_Node_X_axis-SBSN_Node_X_axis(ST_counters)).^2)+((PNSN_Node_Y_axis-SBSN_Node_Y_axis(ST_counters)).^2)+((PNSN_Node_Z_axis-SBSN_Node_Z_axis(ST_counters)).^2))';
    ST_PR_2Ddistances_m(ST_counters,:)=sqrt(((PNSN_Node_X_axis-SBSN_Node_X_axis(ST_counters)).^2)+((PNSN_Node_Y_axis-SBSN_Node_Y_axis(ST_counters)).^2))';
end

Part1 = (((PNSN_Node_X_axis.*PT_SR_centre_point_x_axis_m))+((PNSN_Node_Y_axis.*PT_SR_centre_point_y_axis_m))+((PNSN_Node_Z_axis.*PT_SR_centre_point_z_axis_m)));

Part2_sub1 = sqrt((PNSN_Node_X_axis.^2) + (PNSN_Node_Y_axis.^2) + (PNSN_Node_Z_axis.^2));
Part2_sub2 = sqrt((PT_SR_centre_point_x_axis_m.^2) + (PT_SR_centre_point_y_axis_m.^2) + (PT_SR_centre_point_z_axis_m.^2));

PartJoint = Part1./(Part2_sub1.*Part2_sub2);

PT_PR_angle = acos(PartJoint);


