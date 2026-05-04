function [pop] = genhav_tsp(popSize, numNodes)
    % Initialize a matrix to hold the population
    pop = zeros(popSize, numNodes);
    
    % Generate a random permutation for each member of the population
    for k = 1:popSize
        pop(k, :) = randperm(numNodes);
    end
end