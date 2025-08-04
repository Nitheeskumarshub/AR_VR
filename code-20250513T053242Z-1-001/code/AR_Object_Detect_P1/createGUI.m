function createGUI()
    global detectedObjects Objectslbl segmentInfo folderPath fullFilePath2 fullFilePath3 outputFolder;

    % Define base folder and image paths
    folderPath = 'C:\Users\gokul\Downloads\code-20250513T053242Z-1-001\code';
    fullFilePath2 = fullfile(folderPath, 'AR_Object_Detect_P1', 'resources', 'images', 'test.jpg');
    fullFilePath3 = fullfile(folderPath, 'AR_Object_Detect_P1', 'output', 'deleteImage.jpg');

    % Create output folder
    outputFolder = fullfile(folderPath, 'output');
    if exist(outputFolder, 'dir')
        disp('Deleting existing output folder...');
        rmdir(outputFolder, 's');
    end
    mkdir(outputFolder);

    % Create GUI layout
    mainFig = figure('Name', 'Image Processing Toolbox', 'NumberTitle', 'off', 'Position', [100, 100, 800, 600]);
    imgPanel = uipanel(mainFig, 'Position', [0, 0, 0.75, 1], 'BackgroundColor', [0.1, 0, 0.4]);
    btnPanel = uipanel(mainFig, 'Position', [0.75, 0, 0.25, 1], 'BackgroundColor', [0.1, 0, 0.4]);
    imgAxes = axes('Parent', imgPanel, 'Position', [0.05, 0.05, 0.9, 0.9]);
    set(mainFig, 'WindowState', 'maximized');

    % Titles
    uicontrol('Parent', imgPanel, 'Style', 'text', 'String', 'OUTPUT', ...
        'Units', 'normalized', 'Position', [0.05, 0.95, 0.9, 0.05], ...
        'BackgroundColor', [0.1, 0, 0.4], 'FontSize', 14, 'ForegroundColor', [1, 1, 1]);

    uicontrol('Parent', btnPanel, 'Style', 'text', 'String', 'PROCESSES', ...
        'Units', 'normalized', 'Position', [0.05, 0.95, 0.9, 0.05], ...
        'BackgroundColor', [0.1, 0, 0.4], 'FontSize', 14, 'ForegroundColor', [1, 1, 1]);

    % Buttons
    uicontrol(btnPanel, 'Style', 'pushbutton', 'String', 'Feed Background Image', ...
        'Position', [20, 550, 350, 80], 'Callback', @loadBackgroundImageCallback, ...
        'FontSize', 12, 'ForegroundColor', [1, 1, 1], 'BackgroundColor', [0.5, 0, 0.5]);

    uicontrol(btnPanel, 'Style', 'pushbutton', 'String', 'Feature Extraction', ...
        'Position', [20, 450, 350, 80], 'Callback', @featureExtractionCallback, ...
        'FontSize', 14, 'ForegroundColor', [1, 1, 1], 'BackgroundColor', [0.5, 0, 0.5]);

    uicontrol(btnPanel, 'Style', 'pushbutton', 'String', 'Object Detection using Mask RCNN', ...
        'Position', [20, 350, 350, 80], 'Callback', @objectDetectionCallback, ...
        'FontSize', 14, 'ForegroundColor', [1, 1, 1], 'BackgroundColor', [0.5, 0, 0.5]);

    uicontrol(btnPanel, 'Style', 'pushbutton', 'String', 'Delete Pre-existing Object', ...
        'Position', [20, 250, 350, 80], 'Callback', @(src, event) deleteObjectCallback, ...
        'FontSize', 14, 'ForegroundColor', [1, 1, 1], 'BackgroundColor', [0.5, 0, 0.5]);

    uicontrol(btnPanel, 'Style', 'pushbutton', 'String', 'Add Object Model Library', ...
        'Position', [20, 150, 350, 80], 'Callback', @addObjectModelLibraryCallback, ...
        'FontSize', 14, 'ForegroundColor', [1, 1, 1], 'BackgroundColor', [0.5, 0, 0.5]);

    % --- Callback Definitions ---

    function loadBackgroundImageCallback(~, ~)
        if exist(fullFilePath2, 'file')
            data = loadTrainedData(fullFilePath2, outputFolder);
            loadedImage = load_data(fullFilePath2);
            imshow(loadedImage, 'Parent', imgAxes);
            disp('Input Loading Task was completed.');
            imgto2d(fullFilePath2);
            disp('Grid overlay Task was completed.');
            disp('Next Click on Feature Extraction button');
        else
            errordlg(['Image not found at: ', fullFilePath2], 'File Error');
        end
    end

    function featureExtractionCallback(~, ~)
        [output_p1, output_p2, output_p3] = feature_extract(fullFilePath2, outputFolder);
        imshow(output_p3, 'Parent', imgAxes);
        disp('Feature Extraction Task was completed.');
        disp('Next Click on Object Detection using Mask RCNN button');
    end

    function [detectImage, detectedObjects, Objectslbl, segmentInfo] = objectDetectionCallback(~, ~)
        segmentInfo = overlay_segment(fullFilePath2);
        disp('Segmentation completed.');
        segmentInfo = object_masking(fullFilePath2, segmentInfo);
        disp('Masking completed.');
        [detectImage, detectedObjects, Objectslbl] = object_detect(fullFilePath2, segmentInfo);
        imshow(detectImage, 'Parent', imgAxes);
        sq_simul_2dsetup(detectedObjects, Objectslbl);
        disp('2D Simulation completed.');

        handles = get(mainFig, 'UserData');
        handles.detectedObjects = detectedObjects;
        handles.Objectslbl = Objectslbl;
        handles.segmentInfo = segmentInfo;
        set(mainFig, 'UserData', handles);
        disp('Next Click on Delete Pre-existing Object button');
    end

    function [detectdelImage, deletion_image, segmentInfo] = deleteObjectCallback(~, ~)
        labelToDelete = 'TeaDischargeHandle';
        handles = get(mainFig, 'UserData');
        detectedObjects = handles.detectedObjects;
        Objectslbl = handles.Objectslbl;
        segmentInfo = handles.segmentInfo;

        [deletion_image, ~] = delete_and_freespace(fullFilePath2, detectedObjects, Objectslbl, labelToDelete);
        disp('Object Deletion completed.');
        [detectdelImage, detectedObjects, Objectslbl] = del_object_detect(fullFilePath3, segmentInfo);
        imshow(detectdelImage, 'Parent', imgAxes);
        del_simul_2dsetup(detectedObjects, Objectslbl, segmentInfo);
        disp('2D Simulation after Deletion completed.');

        handles.deletion_image = deletion_image;
        handles.segmentInfo = segmentInfo;
        set(mainFig, 'UserData', handles);
        disp('Next Add Object Model Library button');
    end

    function addObjectModelLibraryCallback(~, ~, deletion_image, segmentInfo)
        handles = get(mainFig, 'UserData');
        deletion_image = handles.deletion_image;
        segmentInfo = handles.segmentInfo;

        [width, height, position, resultImage] = virtual_object_detect(deletion_image, segmentInfo, folderPath);
        imshow(resultImage, 'Parent', imgAxes);
        disp('Virtual Object Placement Task completed.');

        vir_simul_2dsetup(segmentInfo.boundingBoxes, segmentInfo.labelNames, segmentInfo, width, height, position);
        disp('Virtual Object Simulation completed.');
    end
end
