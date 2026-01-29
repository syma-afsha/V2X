function[Max_Usr_per_grp_MSS,Grp_Usr_Ind_MSS]=MeanShiftClusterFunction(PT_PR_Chnl_gen,PT_PR_agl,Num_PNSN,Corr_thresh123)


%% Data set development
for Users_count=1:Num_PNSN
    x_data_set(Users_count,:)=(PT_PR_Chnl_gen(Users_count,:)*exp(-1j*rad2deg(PT_PR_agl(Users_count))))./norm(PT_PR_Chnl_gen(Users_count,:));
end 

% corr_thresh     = 0.5;                                  % channel correlation threshold
% term_thresh     = 0.005;                                % termination threshold
% set_centroids   = x_data_set;                           % Initial set of centroids
% cluster_num     = 1;                                    % Number of clusterscentroid point
% cent_point      = x_data_set(randi(4,1,1),:);           % Selected centroid

bandwidth = 1-Corr_thresh123; %.75;

% tic
[clustCent,point2cluster,clustMembsCell] = MeanShiftClusterDeterminant(x_data_set',bandwidth,'gaussian',Corr_thresh123); % 'gaussian' / 'flat'

[cellingitrow,cellingitcol]=size(clustMembsCell);

if cellingitrow == 1 || cellingitrow == Num_PNSN
    Grouping_set = cell2mat(clustMembsCell(:));
else
    [s_rows,d_columns] = cellfun(@size,clustMembsCell);
    Grouping_set = zeros(cellingitrow,max(d_columns));
    

    for counting_counting = 1:cellingitrow
        Grouping_set_sub =  cell2mat(clustMembsCell(counting_counting,:));

        [groupitrow,groupitcol]=size(Grouping_set_sub);

        Grouping_set(counting_counting,1:groupitcol) = Grouping_set_sub;
    end

end


Max_Usr_per_grp_MSS = cellingitrow;
Grp_Usr_Ind_MSS = Grouping_set;


% toc

% x_data_set =x_data_set';
% numClust = length(clustMembsCell);
% figure(10),clf,hold on
% cVec = 'bgrcmykbgrcmykbgrcmykbgrcmyk';%, cVec = [cVec cVec];
% for k = 1:min(numClust,length(cVec))
%     myMembers = clustMembsCell{k};
%     myClustCen = clustCent(:,k);
%     plot(x_data_set(1,myMembers),x_data_set(2,myMembers),[cVec(k) '.'])
%     plot(myClustCen(1),myClustCen(2),'o','MarkerEdgeColor','k','MarkerFaceColor',cVec(k), 'MarkerSize',10)
% end
% title(['no shifting, numClust:' int2str(numClust)])















