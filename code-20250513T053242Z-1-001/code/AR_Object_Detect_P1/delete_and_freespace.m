function [deletion_image, freespace_image] = delete_and_freespace(imagePath, detectedObjects, Objectslbl, labelToDelete)
    % Display completion message
    disp([' '])
    disp([' '])
    disp("Object Deletion and Empty-space Identification Task in progress......")
    disp([' '])
    
    % Read the input image
    originalImage = imread(imagePath);

    % Find indices of objects to delete
    objectsToDelete = strcmp(Objectslbl, labelToDelete);
    disp([' '])
    disp("Wait for sometime......")
    disp([' '])
    % Create a binary mask for the deleted object region
    deletedRegionMask = false(size(originalImage, 1), size(originalImage, 2));
    for i = find(objectsToDelete)
        detectedObject = detectedObjects{i};
        % Ensure that the indices are within the image boundaries
        detectedObject(1:2) = max(detectedObject(1:2), 1);
        detectedObject(3:4) = min(detectedObject(3:4), size(originalImage, [2, 1]));
        deletedRegionMask(detectedObject(2):detectedObject(2)+detectedObject(4)-1, ...
            detectedObject(1):detectedObject(1)+detectedObject(3)-1) = true;
    end

    % Create an updated image by keeping the original appearance of non-deleted and non-detected regions
    deletion_image = originalImage;
    deletion_image(repmat(deletedRegionMask, [1, 1, 3])) = 255;

    % Create freespace image by keeping the original appearance of non-deleted and non-detected regions from deletion_image
    freespace_image = deletion_image;

    % Add black color to the entire image excluding the deleted and detected regions
    
    [rows, cols, ~] = size(originalImage);
    for row = 1:rows
        for col = 1:cols
            % Check if the pixel is not in the deleted or detected region
            if deletedRegionMask(row, col) || all(deletion_image(row, col, :) == 255)
                % Add dotted lines with a different color
                % Ensure that the indices are within the image boundaries
                rowIndices = max(1, min(row-1:row+1, rows));
                colIndices = max(1, min(col-1:col+1, cols));
                freespace_image(rowIndices, colIndices, :) = 0; % Set dotted line color
                freespace_image(rowIndices, col, :) = 255; % White color (dotted line)
                freespace_image(row, colIndices, :) = 255; % White color (dotted line)
            end
        end
    end
    
    % Call the simulate_task function
    simulate_task;
    disp([' '])

    % Display both result images in one screen
    hFig = figure('Name', 'Object Deletion and Empty-space Identification');
    % Maximize the figure window
    set(hFig, 'WindowState', 'maximized');
    subplot(1, 2, 1);
    imshow(deletion_image);
    title([labelToDelete ' - Object Deletion']);

    subplot(1, 2, 2);
    imshow(freespace_image);
    title('Highlighted Empty-spaces in Black');

    % Optional: Save the updated images
    imwrite(deletion_image, 'output\deleteImage.jpg');

     message = 'The machinery component with least confidence score is singled out for object deletion.';
    title1 = 'Notification';
    button = questdlg(message, title1, 'OK', 'OK');

    % Check user's response
    if strcmp(button, 'OK')
        disp('User acknowledged the notification.');
        disp([' '])
    end

end
