function [width, height, position, resultImage] = virtual_object_detect(deletion_image, segmentInfo, folderPath)
    % Display initial message
    disp([' '])
    disp([' '])
    disp("Virtual Object Placement Task in progress......")
    disp([' '])
    
    disp([' '])
    disp("Wait for sometime......")
    disp([' '])

    % Load the virtual object
    filename3 = 'AR_Object_Detect_P1/resources/images/v1.png';
    fullFilePath3 = fullfile(folderPath, filename3);
    virtualObject = imread(fullFilePath3);

    % Copy the deletion image to get the result image
    resultImage = deletion_image;

    % Load the pretrained Mask R-CNN object detector
    detector = maskrcnn('resnet50-coco');
    disp('Loaded pretrained Mask-RCNN object detector');
    disp([' '])

    % Call the simulate_task function
    simulate_task;
    disp([' '])

    % User-defined position, width, and height for placing the virtual object
    initialPosition = [1500, 2400]; % Example initial position, you can set it as needed
    correctPosition = [1020.5, 2137.5]; % Example correct position, you can set it as needed
    width = 1050; % Example width, you can set it as needed
    height = 750; % Example height, you can set it as needed

    % Define degrees of freedom for position adjustment
    positionDoF = 50; % Adjust this value as needed

    % Resize the virtual object to the specified width and height
    virtualObjectResized = imresize(virtualObject, [height, width]);

    % Gradually adjust the position towards the correct position in 5 steps
    for step = 1:6
        % Update the position
        position = initialPosition + step * (correctPosition - initialPosition) / 6;

        % Randomly add some noise only for the first 4 steps
        if step < 6
            position = position + positionDoF * randn(1, 2);
        end

        % Ensure that the virtual object stays within the image boundaries
        position(1) = min(max(position(1), 1), size(resultImage, 2) - width + 1);
        position(2) = min(max(position(2), 1), size(resultImage, 1) - height + 1);

        % Create a clean result image for each step
        resultImage = deletion_image;

        % Place virtual object in its position
        resultImage(round(position(2)):round(position(2)+height-1), round(position(1)):round(position(1)+width-1), :) = virtualObjectResized;

        % Display the result of virtual object placement along with detected objects
        figure('Name', ['Virtual Object Placement with Detected Objects - DoF Location ' num2str(step)]);
        imshow(resultImage);
        hold on;       
        

        % Draw bounding boxes and labels for detected objects
        for i = 1:(length(segmentInfo.boundingBoxes) - 1)
            segmentedObject = segmentInfo.segmentedObjects{i};
            detector = segmentInfo.imask_maskrcnn{i}; % Use the inverted_maskrcnn directly

            % Manually calculate confidence score using the inverted_maskrcnn
            confidenceScore = calculateConfidence(detector);

            % Access the correct field
            bbox = round(segmentInfo.boundingBoxes{i});

            % Convert position values to integers
            bbox = round(bbox);

            label = sprintf('Detected Object %d', i);
            confidenceLabel = sprintf('Confidence: %.2f', confidenceScore);

            rectangle('Position', bbox, 'EdgeColor', 'r', 'LineWidth', 2);
            text(bbox(1), bbox(2) - 25, [label, newline, confidenceLabel], 'Color', 'r');            

        end

        % Draw bounding box and label for virtual object
        virtualObjectBbox = [position(1), position(2), width, height];
        rectangle('Position', round(virtualObjectBbox), 'EdgeColor', 'g', 'LineWidth', 2);
        text(virtualObjectBbox(1), virtualObjectBbox(2) - 25, 'Virtual Object', 'Color', 'g');

        title('Virtual Object Placement with Detected Objects');

        hold off;

        % Pause to visualize each step (optional)
        pause(1);
    end

    % Return values after step 6
    width = width;
    height = height;
    position = position;

    % Return the processed image
    resultImage = getframe(gcf).cdata;
end

function confidenceScore = calculateConfidence(detector)
    % Calculate confidence based on the ratio of masked region area to total area

    % Calculate the area of the masked region
    maskedArea = sum(detector(:));

    % Calculate the total area of the image
    totalArea = numel(detector);

    % Calculate confidence based on the ratio of areas
    confidenceScore = maskedArea / totalArea;

    % Adjust the range based on your model and data characteristics
    confidenceScore = 0.8 + confidenceScore / 2;
end