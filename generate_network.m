function [distMatrix, coords] = generate_network(numNodes, mapDimension)
    % Generates a uniform random distribution of nodes.
    % Inputs:
    %   numNodes     - The number of network nodes
    %   mapDimension - The maximum X and Y boundaries of the space
    
    % 1. Generate uniform random coordinates
    coords = mapDimension * rand(numNodes, 2);
    
    % 2. Initialize the distance matrix
    distMatrix = zeros(numNodes, numNodes);
    
    % 3. Calculate Euclidean distance (latency) between all pairs
    for i = 1:numNodes
        for j = 1:numNodes
            if i ~= j
                % Distance formula: d = sqrt((x2 - x1)^2 + (y2 - y1)^2)
                distMatrix(i, j) = sqrt((coords(i, 1) - coords(j, 1))^2 + ...
                                        (coords(i, 2) - coords(j, 2))^2);
            end
        end
    end
    

    % 4. Visualize the initial unrouted topology
    figure;
    hold on;
    % Plot all nodes
    scatter(coords(:,1), coords(:,2), 60, 'filled', 'MarkerFaceColor', [0.2 0.6 0.8]);
    
    % Highlight the Start Node (Node 1)
    %plot(coords(1, 1), coords(1, 2), 'p', 'MarkerSize', 15, 'MarkerFaceColor', [0.2 0.8 0.2], 'MarkerEdgeColor', 'k');
    %text(coords(1, 1) + 2, coords(1, 2) + 2, 'Start', 'FontWeight', 'bold', 'FontSize', 11);
    
    title(['Network Topology: ', num2str(numNodes), ' Distributed Nodes']);
    xlabel('X Coordinate');
    ylabel('Y Coordinate');
    grid on;
    axis([0 mapDimension 0 mapDimension]);
    hold off;


end