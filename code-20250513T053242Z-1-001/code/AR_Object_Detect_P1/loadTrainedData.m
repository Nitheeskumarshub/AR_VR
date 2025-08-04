function data = loadTrainedData(fullFilePath2, outputFolder)
    % Load the MAT file
    loadedData = load('TrainedMachineImage.mat');

    % Check if the variable 'gTruth' exists in the loaded data
    if isfield(loadedData, 'gTruth')
        % Accessing specific information about multiple objects
        objectInfo(1).Label = 'TeaRollingMachine';
        objectInfo(1).BoundingBox = loadedData.gTruth.LabelData.TeaRollingMachine{1};

        objectInfo(2).Label = 'HandWheel';
        objectInfo(2).BoundingBox = loadedData.gTruth.LabelData.HandWheel{1};

        objectInfo(3).Label = 'SteelDrum';
        objectInfo(3).BoundingBox = loadedData.gTruth.LabelData.SteelDrum{1};

        objectInfo(4).Label = 'TeaOutlet';
        objectInfo(4).BoundingBox = loadedData.gTruth.LabelData.TeaOutlet{1};

        objectInfo(5).Label = 'TeaDischargeHandle';
        objectInfo(5).BoundingBox = loadedData.gTruth.LabelData.TeaDischargeHandle{1};

        % Get the image used in TrainedMachineImage.mat
        imageUsed = loadedData.gTruth.DataSource.Source{1};

        % Assign objectInfo, imageUsed, and outputFolder to 'data' variable
        data = struct('ObjectInfo', objectInfo, 'ImageUsed', imageUsed, 'InputImagePath', fullFilePath2, 'OutputFolder', outputFolder);
        
        % Display bounding boxes and labels
        %displayBoundingBoxes(data);
        
        % Print bounding boxes and labels information
        %printBoundingBoxesInfo(data);
    else
        error('Variable ''gTruth'' not found in the loaded MAT file.');
    end
end

% Display function for bounding boxes and labels
function displayBoundingBoxes(data)
    % Get the image file path
    imageFilePath = data.ImageUsed;

    % Read the image
    image = imread(imageFilePath);

    % Display the original image
    hFig=figure('Name', 'Loaded Trained MachineImage');
    imshow(image);
    % Maximize the figure window
    set(hFig, 'WindowState', 'maximized');
    title('Original Training Machine Image');

    % Iterate through each label in LabelData and draw bounding boxes
    for i = 1:numel(data.ObjectInfo)
        labelName = data.ObjectInfo(i).Label;
        boundingBoxes = data.ObjectInfo(i).BoundingBox;

        % Draw bounding boxes on the image without appending index to labels
        for j = 1:size(boundingBoxes, 1)
            boundingBox = boundingBoxes(j, :);
            % Increase LineWidth and FontSize for better visibility
            image = insertObjectAnnotation(image, 'rectangle', boundingBox, labelName, ...
                'FontSize', 48, 'LineWidth', 12);
        end
    end

    % Display the annotated image
    figure;
    imshow(image);
    title('Trained Image with All Bounding Boxes and Labels');
end

% Function to print bounding boxes and labels information
function printBoundingBoxesInfo(data)
    fprintf('Bounding Boxes and Labels Information:\n');
    for i = 1:numel(data.ObjectInfo)
        labelName = data.ObjectInfo(i).Label;
        boundingBoxes = data.ObjectInfo(i).BoundingBox;
        
        fprintf('Label: %s\n', labelName);
        fprintf('Number of bounding boxes: %d\n', size(boundingBoxes, 1));
        
        % Print individual bounding box information
        for j = 1:size(boundingBoxes, 1)
            fprintf('  Bounding Box %d: [xmin, ymin, width, height] = [%g, %g, %g, %g]\n', ...
                j, boundingBoxes(j, 1), boundingBoxes(j, 2), boundingBoxes(j, 3), boundingBoxes(j, 4));
        end
    end
end