function out = gaussfun(x,d,bandSq)
% approximate Gaussian kernel
% x - value
% d - location
% bandWidth - band width of the kernel
% out - contribtion to the kernel mean
%
% Copyright 2015 Han Gong, University of East Anglia

[xfeatures,xnodes]=size(x);

    for aiai_count = 1:xnodes
        kfun(aiai_count) = exp((norm(1-d(aiai_count)).^2)./((1-bandSq).^2));
    end
    
    w1 = sum(kfun); % normalise

    [xfeatures,xnodes]=size(x);
    w2 = zeros(xfeatures,1);

    for aiai_count = 1:xnodes
        w2 = w2 + x(:,aiai_count)* kfun(aiai_count);
    end

    out = w2./w1;

    out = out./norm(out);

    % persistent ns   % persistent ns = 1000; % resolution of guassian approximation
    % if isempty(ns)
    %     ns = 1000;
    % end
    % 
    % persistent xs   % xs = linspace(0,bandWidth,ns+1); % approximate ticks
    % if isempty(xs)
    %     xs = linspace(0,bandWidth,ns+1);
    % end
    % 
    % persistent kfun  % persistent kfun = exp(-(xs.^2)/(2*bandWidth^2));
    % if isempty(kfun)
    %     kfun = exp(-(xs.^2)/(2*bandWidth^2));
    % end
    % 
    % w = kfun(round(d/bandWidth*ns)+1);
    % w = w/sum(w); % normalise
    % out = sum( bsxfun(@times, x, w ), 2 );
end
