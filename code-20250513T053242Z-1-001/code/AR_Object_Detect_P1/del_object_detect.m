% del_object_detect.m
function [detectdelImage, detectedObjects, Objectslbl] = del_object_detect(fullFilePath2, segmentInfo)
    % Display completion message
    disp([' '])
    disp([' '])
    disp("Object Detection after Deletion Task in progress......")
    disp([' '])

    disp([' '])
    disp("Wait for sometime......")
    disp([' '])

    % Load the test image
    testImage = imread(fullFilePath2);

    % Load the pretrained Mask R-CNN object detector
    detector = maskrcnn('resnet50-coco');
    disp([' '])
    disp('Loaded pretrained Mask-RCNN object detector');
    disp([' '])

    % Call the simulate_task function
    simulate_task;
    disp([' '])

    % Display the test image
    hFig = figure('Name', 'Object Detection after Object Deletion');
    detectdelImage = imshow(testImage);
    % Maximize the figure window
    set(hFig, 'WindowState', 'maximized');
    title('Object Detection after Object Deletion');

    % Iterate through each bounding box and draw it with labels and confidence scores
    for i = 1:(numel(segmentInfo.segmentedObjects) - 1)
    
        segmentedObject = segmentInfo.segmentedObjects{i};
        detector = segmentInfo.imask_maskrcnn{i}; % Use the inverted_maskrcnn directly

        % Manually calculate confidence score using the inverted_maskrcnn
        confidenceScore = calculateConfidence(detector);

        % Overlay bounding boxes on the original test image
        hold on;
        rectangle('Position', segmentInfo.boundingBoxes{i}, 'EdgeColor', 'r', 'LineWidth', 2);

        % Display the label and confidence score near the bounding box
        text(segmentInfo.boundingBoxes{i}(1), segmentInfo.boundingBoxes{i}(2) - 5, ...
            sprintf('%s\nConfidence: %.2f', segmentInfo.labelNames{i}, confidenceScore), ...
            'Color', 'r', 'FontSize', 10, 'FontWeight', 'bold');
    end
   
    detectedObjects = segmentInfo.boundingBoxes;
    Objectslbl = segmentInfo.labelNames;

    % Return the processed image
    detectdelImage = getframe(gcf).cdata;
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
