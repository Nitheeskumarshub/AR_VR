% object_masking.m
function segmentInfo = object_masking(fullFilePath2, segmentInfo)
    % Display completion message 
    disp([' '])
    disp([' '])
    disp("Masking over Segmented Objects Task in progress......")
    disp([' '])

    % Load the test image
    testImage = imread(fullFilePath2);

   
    % Initialize cell arrays to store masked objects and inverted_maskrcnn
    maskedObjects = cell(0, 1);
    imask_maskrcnn_cell = cell(0, 1);

    % Set transparency (alpha) for the non-masked region
    alpha = 0.2; % Adjust the transparency level as needed

    % Iterate through each segmented object and perform masking
    for i = 1:numel(segmentInfo.segmentedObjects)
        % Extract the segment object
        segmentObject = segmentInfo.segmentedObjects{i};
        
        disp(['Masking of Segmented Object - ' num2str(i)])        
        disp([' '])

        % Call the simulate_task function
        simulate_task;
        disp([' '])

        % Perform masking through manual thresholding on the segmentObject
        thresholdValue = 100; % Set the threshold accordingly
        binarymask = segmentObject(:,:,1) > thresholdValue;

        % Invert the mask RCNN (setting the masking region as black)
        imask_maskrcnn = ~binarymask;

        % Blend the original segment object with the masked region
        maskedSegment = segmentObject;
        for channel = 1:size(segmentObject, 3)
            maskedSegment(:,:,channel) = alpha * double(segmentObject(:,:,channel)) + ...
                (1 - alpha) * double(segmentObject(:,:,channel)) .* double(imask_maskrcnn);
        end
        maskedSegment = uint8(maskedSegment);

        % Store the maskedSegment and imask_maskrcnn in the cell arrays
        maskedObjects{end+1} = maskedSegment;
        imask_maskrcnn_cell{end+1} = imask_maskrcnn;

        % Display each masked object in a new figure
        % Create a new figure
        hFig = figure('Name', ['Masked on Object  - ' num2str(i) ]);

        % Display the masked object
        imshow(maskedObjects{i});
        % Maximize the figure window
        set(hFig, 'WindowState', 'maximized');

        % Add a title to the figure
        title(['Masking over Object ', num2str(i) ' - ' segmentInfo.labelNames{i}]);

        % Pause to allow time for the user to view the figure
        pause(1.5);
    end

    % Add imask_maskrcnn field to the segmentInfo structure
    segmentInfo.maskedSegment = maskedSegment;
    segmentInfo.imask_maskrcnn = imask_maskrcnn_cell;    
end
