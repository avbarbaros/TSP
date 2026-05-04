% TSP Genetic Algorithm Main Script

% --- Parameters ---
numNodes = 40;          % Number of nodes in the network
mapSize = 100;          % Scale of the coordinate space
popSize = 100;          % Number of chromosomes in the population
maxEpochs = 1500;       % Maximum number of generations
mutationRate = 0.05;    % 5% probability of node swapping

% --- Initialization ---
% 1. Generate the Uniform Random Topology and Distance Matrix
[distMatrix, coords] = generate_network(numNodes, mapSize);

% 2. Initialize Population (Permutation Encoding)
pop = genhav_tsp(popSize, numNodes);

% 3. Evaluate Initial Fitness
[bstscore, minDistance, bestchr, pop] = fitnesscalc_tsp(pop, distMatrix);

% Tracking metrics for visualization
skor = zeros(1, maxEpochs);

% --- Main Evolutionary Loop ---
for epoch = 1:maxEpochs
    % 1. Crossover (Order Crossover - OX1)
    pop_crossed = crossover_tsp(pop, bestchr);
    
    % 2. Mutation (Swap Mutation)
    pop_mutated = mutation_tsp(pop_crossed, bestchr, mutationRate);
    
    % 3. Evaluate Fitness
    [bstscore, minDistance, bestchr, pop] = fitnesscalc_tsp(pop_mutated, distMatrix);
    
    % Record best distance
    skor(epoch) = minDistance;
    
    % Optional: Print progress every 100 epochs
    if mod(epoch, 100) == 0
        fprintf('Epoch: %d | Shortest Route Distance: %.2f\n', epoch, minDistance);
    end
end


% --- Final Visualization ---
% Plot the evolution of the route distance
figure;
plot(1:maxEpochs, skor, 'LineWidth', 2);
title('Algorithm Convergence over Generations');
xlabel('Epoch');
ylabel('Total Route Distance');
grid on;


% Plot the final optimized route connecting the nodes
figure;
hold on;

% Draw the route lines
for i = 1:(numNodes-1)
    plot([coords(bestchr(i), 1), coords(bestchr(i+1), 1)], ...
         [coords(bestchr(i), 2), coords(bestchr(i+1), 2)], 'w-', 'LineWidth', 1.5);
end
% Close the loop (connect last node to first node)
plot([coords(bestchr(numNodes), 1), coords(bestchr(1), 1)], ...
     [coords(bestchr(numNodes), 2), coords(bestchr(1), 2)], 'w-', 'LineWidth', 1.5);

% Plot all standard nodes on top
scatter(coords(:,1), coords(:,2), 60, 'filled', 'MarkerFaceColor', [0.2 0.6 0.8]);

% Highlight the Start Node (First node in the best sequence)
startNode = bestchr(1);
plot(coords(startNode, 1), coords(startNode, 2), 'p', 'MarkerSize', 18, ...
     'MarkerFaceColor', [0.2 0.8 0.2], 'MarkerEdgeColor', 'w');
text(coords(startNode, 1) + 2, coords(startNode, 2) + 2, 'Start', ...
     'FontWeight', 'bold', 'FontSize', 12, 'Color', [0 0.5 0]);

title(sprintf('Optimized Routing Path (Final Distance: %.2f)', minDistance));
xlabel('X Coordinate');
ylabel('Y Coordinate');
grid on;
hold off;