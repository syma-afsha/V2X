function [meancalclated]=myMeanFunction(actualMeanUseCentroids,actualDataSet)

[numFeaturesCentroid,numNodesCentroid] = size(actualMeanUseCentroids);
[numFeatures,numNodes] = size(actualDataSet);

meancalclated=zeros(numNodesCentroid,numNodes);

for iii_count=1:numNodesCentroid
    for jjj_count=1:numNodes
        meancalclated(iii_count,jjj_count) = abs(actualMeanUseCentroids(:,iii_count)'*actualDataSet(:,jjj_count));
    end
end





