% overlay_segment.m

function segmentInfo = overlay_segment(fullFilePath2)
    % Display completion message 
    disp([' '])
    disp([' '])
    disp("Identifying, Overlaying and Segmenting Industrial Machine Object Task in progress......")
    disp([' '])
    
    % Load the .mat file
    load('TrainedMachineImage.mat');

    % Get label names from gTruth object
    labelNames = gTruth.LabelData.Properties.VariableNames;

    % Load the test image
    testImage = imread(fullFilePath2);

    % Initialize cell arrays to store segment objects, bounding boxes, and label names
    segmentObjects = cell(0, 1);
    boundingBoxesCell = cell(0, 1);
    labelNamesCell = cell(0, 1);

    % Iterate through all annotations and draw bounding boxes
    for annotationIndex = 1:numel(labelNames)
        % Inspect a specific ground truth annotation
        labelName = labelNames{annotationIndex};
        boundingBoxes = gTruth.LabelData.(labelName){1};

        disp(['Object - ' num2str(annotationIndex) ') Identification, Overlay and Segmentation'])        
        disp([' '])

        % Call the simulate_task function
        simulate_task;

        % Process each bounding box as a segment object
        for j = 1:size(boundingBoxes, 1)
            % Extract bounding box information
            xmin = boundingBoxes(j, 1);
            ymin = boundingBoxes(j, 2);
            width = boundingBoxes(j, 3);
            height = boundingBoxes(j, 4);

            % Extract the segment object from the test image
            segmentObject = testImage(ymin:ymin+height, xmin:xmin+width, :);

            % Store the segmentObject in the cell array
            segmentObjects{end+1} = segmentObject;

            % Store bounding boxes and label names in cell arrays
            boundingBoxesCell{end+1} = boundingBoxes(j, :);
            labelNamesCell{end+1} = labelName;

            % Overlay segmented objects on the original test image
            hFig = figure('Name', ['Identified and Overlayed Object  - ' num2str(annotationIndex) ]);
            imshow(testImage);
            % Maximize the figure window
            set(hFig, 'WindowState', 'maximized');
            title('Identifying and Overlaying Industrial Machine Object');

            % Display the segmented object on top of the original image
            hold on;
            h = imshow(segmentObject);
            set(h, 'AlphaData', 0.5); % Adjust the transparency (change 0.5 to your preference)            
          
            % Draw the bounding box on the original test image
            hold on;
            rectangle('Position', [xmin, ymin, width, height], 'EdgeColor', 'r', 'LineWidth', 2);
            pause(1.5);

            % Create a new figure for each segmented object
            figure('Name', ['Segemented Object - ' num2str(annotationIndex) ]);
            imshow(segmentObject);
            title(['Segmented Object No - ' num2str(annotationIndex) ' and Object Name - ' labelName]);
            pause(1.5);
        end
        
        disp([' '])

    end

    % Store the segmented objects, bounding boxes, and label names in a struct
    segmentInfo.segmentedObjects = segmentObjects;
    segmentInfo.boundingBoxes = boundingBoxesCell;
    segmentInfo.labelNames = labelNamesCell; 

end
