function sq_simul_2dsetup(detectedObjects, Objectslbl)
    % Display initial message
    disp([' '])
    disp([' '])
    disp("Object Detection in 2D Simulation Environment is in progress......")
    disp([' '])

    % Call the simulate_task function
    simulate_task;
    disp([' '])

    % Create 2D environment
    env = create_2d_environment(detectedObjects);
    hFig = figure('Name', 'Object Detection in 2D Env');
    % Maximize the figure window
    set(hFig, 'WindowState', 'maximized');

    % Display 2D environment with detected objects
    plot2_environment(env, detectedObjects, Objectslbl);
    disp([' '])
end

function env = create_2d_environment(detectedObjects)
    % Create a simple 2D environment (e.g., a square)
    env = [
        0, 0;
        10, 0;
        10, 10;
        0, 10;
        0, 0
    ];
    
end
