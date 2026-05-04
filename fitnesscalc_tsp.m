function [bstscore, minDistance, bestchr, pop1] = fitnesscalc_tsp(pop, distMatrix)
    [r, c] = size(pop);
    score = zeros(1, r);
    minDistance = inf; % Keep track of the actual shortest path length
    
    for k = 1:r
        route = pop(k, :);
        total_dist = 0;
        
        % Calculate distance from node to node in the sequence
        for i = 1:(c-1)
            total_dist = total_dist + distMatrix(route(i), route(i+1));
        end
        % Add the return trip to the starting node
        total_dist = total_dist + distMatrix(route(c), route(1));
        
        % Fitness is the inverse of distance (shorter distance = higher fitness)
        score(k) = 1 / total_dist; 
    end
    
    [srtscore, indx] = sort(score);
    bestchr = pop(indx(r), :);
    bstscore = srtscore(r);
    minDistance = 1 / bstscore; % The actual distance metric
    
    % Elitism: inject the best chromosome into the worst spot
    pop1 = pop;
    pop1(indx(1), :) = bestchr;
end