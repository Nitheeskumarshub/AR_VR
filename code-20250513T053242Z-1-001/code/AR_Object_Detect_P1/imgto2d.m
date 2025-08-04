%imgto2d.m

function imgto2d(imagePath)
    % Display completion message
    disp([' '])
    disp([' '])
    disp("Grid Overlay Task in progress......")
    disp([' '])

    % Read the image
    image = imread(imagePath);
    [rows, cols, ~] = size(image);

    % Call the simulate_task function
    simulate_task;      
    disp([' ']);
    
    % Grid overlay on loaded input image for 2D representation
    hFig=figure('Name', 'Grid Overlay on Loaded Input Image for 2D Environment');
    imshow(image);    
    % Maximize the figure window
    set(hFig, 'WindowState', 'maximized');
    hold on;
    title('Grid Overlay on Loaded Input Image for 2D Environment');  

    % Define a 10x10 grid
    gridRows = 10;
    gridCols = 10;

    % Plot grid lines
    for i = 1:gridRows
        plot([0, cols], [i * rows / gridRows, i * rows / gridRows], 'k-');
    end

    for j = 1:gridCols
        plot([j * cols / gridCols, j * cols / gridCols], [0, rows], 'k-');
    end

      
    % Adjust axis
    axis([0, cols, 0, rows]);
    
end
