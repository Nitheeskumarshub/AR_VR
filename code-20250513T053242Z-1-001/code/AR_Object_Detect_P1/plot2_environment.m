function plot2_environment(env, detectedObjects, Objectslbl)
    % Plot the 2D environment and detected objects
    
    %figure; % Create a new figure
    
    plot(env(:, 1), env(:, 2), 'k-', 'DisplayName', 'Environment'); % Plot the environment
    hold on;

    % Plot detected objects with labels
    for i = 1:length(detectedObjects)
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
    title('Object Detection in 2D Environment');
    legend('Location', 'BestOutside'); % Set the legend location
    legend('show'); % Show the legend explicitly

    axis ij;  % Invert Y-axis to go from bottom to top
    drawnow; % Update the figure
    hold off;
end
