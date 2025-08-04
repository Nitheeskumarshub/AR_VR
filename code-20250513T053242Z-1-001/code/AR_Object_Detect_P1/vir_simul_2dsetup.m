% vir_simul_2dsetup.m

function vir_simul_2dsetup(detectedObjects, Objectslbl, segmentInfo, vwidth, vheight, vposition)
    % Display initial message
    disp([' '])
    disp([' '])
    disp("Virtual Object Placement with Detected Objects in 2D Simulation Environment is in progress......")
    disp([' '])

    % Call the simulate_task function
    simulate_task;
    disp([' '])

    % Print vwidth, vheight, and vposition in MATLAB window
    disp('Virtual Object');
    disp(['Width: ', num2str(vwidth)]);
    disp(['Height: ', num2str(vheight)]);
    disp(['Accurate 6DoF Position: ', num2str(vposition)]);
    disp([' '])

    % Create 2D environment
    env = create_2d_environment();
    hFig = figure('Name', 'Virtual Object Placement with Detected Objects in 2D Env');
    % Maximize the figure window
    set(hFig, 'WindowState', 'maximized');
    
    plot(env(:, 1), env(:, 2), 'k-', 'DisplayName', 'Environment'); % Plot the environment
    hold on;

    % Plot detected objects with labels
    for i = 1:(length(detectedObjects) - 1)
        object = detectedObjects{i};
        lbl = Objectslbl{i};
        
        % Check if the object is not empty
        if ~isempty(object)
            % Extract the bounding box coordinates
            x = object(1);
            y = object(2);
            width = object(3);
            height = object(4);
            
            % Plot a rectangle representing the detected object
            plot([x, x+width, x+width, x, x], [y, y, y+height, y+height, y], 'r-', 'DisplayName', lbl, 'LineWidth', 2);
            
        
            % Add label for detected object with increased space
            text(x + width / 2, y - 40, lbl, 'Color', 'b', 'FontSize', 12,  'HorizontalAlignment', 'center');
            
            disp(['Object detected at: ', num2str(object), ' with label: ', lbl]);
            
        else
            disp(['Empty object at index ', num2str(i)]);
        end
    end

    % Plot bounding box for the virtual object
    virtualObjectBbox = [vposition(1), vposition(2), vwidth, vheight];
    plot([virtualObjectBbox(1), virtualObjectBbox(1)+vwidth, virtualObjectBbox(1)+vwidth, virtualObjectBbox(1), virtualObjectBbox(1)], ...
         [virtualObjectBbox(2), virtualObjectBbox(2), virtualObjectBbox(2)+vheight, virtualObjectBbox(2)+vheight, virtualObjectBbox(2)], ...
         'g-', 'DisplayName', 'Virtual Object', 'LineWidth', 2);
    text(virtualObjectBbox(1) + vwidth / 2, virtualObjectBbox(2) - 40, 'Virtual Object', 'Color', 'g', 'FontSize', 12, 'HorizontalAlignment', 'center');

    grid on;
    xlabel('X-axis');
    ylabel('Y-axis');
    title('Virtual Object Placement with Detected Objects in 2D Environment');
    legend('Location', 'BestOutside'); % Set the legend location
    legend('show'); % Show the legend explicitly

    axis ij;  % Invert Y-axis to go from bottom to top
    drawnow; % Update the figure
    hold off;
    disp([' ']);
end

function env = create_2d_environment()
    % Create a simple 2D environment (e.g., a square)
    env = [
        0, 0;
        10, 0;
        10, 10;
        0, 10;
        0, 0
    ];
end
