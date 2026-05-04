function [pop1] = crossover_tsp(pop, best)
    [r, c] = size(pop);
    pop1 = zeros(r, c);
    
    % Keep the elite chromosome
    pop1(1, :) = best;
    
    % Generate remaining population
    for k = 2:2:r
        % Select two parents (tournament or random selection)
        p1_idx = randi([1, r]);
        p2_idx = randi([1, r]);
        parent1 = pop(p1_idx, :);
        parent2 = pop(p2_idx, :);
        
        % Pick crossover slice points
        points = sort(randperm(c, 2));
        s1 = points(1);
        s2 = points(2);
        
        % Initialize offspring
        offspring1 = zeros(1, c);
        offspring2 = zeros(1, c);
        
        % Copy the swath from P1 to O1, and P2 to O2
        offspring1(s1:s2) = parent1(s1:s2);
        offspring2(s1:s2) = parent2(s1:s2);
        
        % Fill remaining slots in O1 with genes from P2
        fill_pos = 1;
        for i = 1:c
            gene = parent2(i);
            if ~ismember(gene, offspring1(s1:s2))
                % Skip the swath area
                if fill_pos == s1
                    fill_pos = s2 + 1;
                end
                offspring1(fill_pos) = gene;
                fill_pos = fill_pos + 1;
            end
        end
        
        % Fill remaining slots in O2 with genes from P1
        fill_pos = 1;
        for i = 1:c
            gene = parent1(i);
            if ~ismember(gene, offspring2(s1:s2))
                if fill_pos == s1
                    fill_pos = s2 + 1;
                end
                offspring2(fill_pos) = gene;
                fill_pos = fill_pos + 1;
            end
        end
        
        pop1(k-1, :) = offspring1;
        if k <= r
            pop1(k, :) = offspring2;
        end
    end
end