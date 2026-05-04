function [pop1] = mutation_tsp(pop, best, mutationRate)
    [r, c] = size(pop);
    pop1 = pop;
    
    for k = 1:r
        if rand() < mutationRate
            % Pick two random positions to swap
            pos = randperm(c, 2); 
            
            % Swap them
            temp = pop1(k, pos(1));
            pop1(k, pos(1)) = pop1(k, pos(2));
            pop1(k, pos(2)) = temp;
        end
    end
    % Elitism protection
    pop1(1, :) = best;
end