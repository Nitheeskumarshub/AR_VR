% load_data.m

function loadedImage=load_data(imagePath)  
    % Display initial message
    disp([' '])
    disp([' '])
    disp("Input Loading Task in progress......")
    disp([' '])
    
    % Load image from the specified path
    loadedImage = imread(imagePath);        

    % Call the simulate_task function
    simulate_task; 
    disp([' ']);

    % Display the input image and return the figure handle
    hFig = figure('Name', 'Input Image');
    imshow(loadedImage);
    % Maximize the figure window
    set(hFig, 'WindowState', 'maximized');
    title('Loaded Input Image');        
end
