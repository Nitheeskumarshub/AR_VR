% del_simul_2dsetup.m

function del_simul_2dsetup(detectedObjects, Objectslbl, segmentInfo)
    % Display initial message
    disp([' '])
    disp([' '])
    disp("Object Detection after Deletion in 2D Simulation Environment is in progress......")
    disp([' '])

    % Call the simulate_task function
    simulate_task;
    disp([' '])

    % Create 2D environment
    env = create_2d_environment();
    hFig = figure('Name', 'Object Detection after Deletion in 2D Env');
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

    grid on;
    xlabel('X-axis');
    ylabel('Y-axis');
    title('Object Detection after Object Deletion in 2D Environment');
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
