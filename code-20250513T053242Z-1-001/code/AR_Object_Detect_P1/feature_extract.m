%feature_extract.m

function [p1, p2, p3] = feature_extract(fullFilePath2, outputFolder)
    % Display completion message 
    disp([' '])
    disp([' '])
    disp("Feature Extraction Task in progress......")
    disp([' '])

    img = imread(fullFilePath2);

    % Extract features
    [p1, hogFeaturesR, hogFeaturesG, hogFeaturesB] = channelwise_hog_feature(img, outputFolder);
    [p2, colorFeatures] = channelwise_histogram_feature(img, outputFolder);
    [p3, lbpFeatures] = channelwise_LBP_feature(img, outputFolder);

    % Save features in separate files
    saveFeatures(outputFolder, '1.RGB_channel_wise_hog_feature_result', [hogFeaturesR, hogFeaturesG, hogFeaturesB]);
    saveFeatures(outputFolder, '2.RGB_Channel_wise_histogram_feature_result', colorFeatures);
    saveFeatures(outputFolder, '3.LBP_feature_result', lbpFeatures);    

    disp([' '])
end

function saveFeatures(outputFolder, fileName, features)
   resultFilePath = fullfile(outputFolder, [fileName, '.txt']);
   dlmwrite(resultFilePath, features, 'delimiter', '\t');  % Adjust delimiter based on your preference
   disp([' ']);
   disp(['Features saved: ', resultFilePath]);
end

function [p1, hogFeaturesR, hogFeaturesG, hogFeaturesB] = channelwise_hog_feature(img, outputFolder)
    % Display the extracted HOG features for each channel
    disp('i) RGB Channel-wise HOG Features Extraction');
    disp([' '])

    % Compute HOG features for each color channel
    [hogFeaturesR, ~] = extractHOGFeatures(img(:,:,1));
    [hogFeaturesG, ~] = extractHOGFeatures(img(:,:,2));
    [hogFeaturesB, visualization] = extractHOGFeatures(img(:,:,3));

    % Call the simulate_task function
    simulate_task; 
    disp([' '])
    disp("Wait for sometime......")
    disp([' '])
    
    % Display the color histograms
    rFig = figure('Name', 'RGB Channel-wise HoG Features Extraction');
    subplot(3,1,1);
    bar(hogFeaturesR, 'r');
    title('Red Channel Hog Feature');
    subplot(3,1,2);
    bar(hogFeaturesG, 'g');
    title('Green Channel Hog Feature');
    subplot(3,1,3);
    bar(hogFeaturesB, 'b');
    % Maximize the figure window
    set(rFig, 'WindowState', 'maximized');
    title('Blue Channel Hog Feature');

    % Capture the figure frame
    rFigFrame = getframe(rFig);
    
    % Return the processed image
    p1 = rFigFrame.cdata;

    % Save the figure frame as an image
    %imwrite(rFigFrame.cdata, fullfile(outputFolder, 'hog_feature_visualization.png'));

    % Display the HOG features visualization
    hFig = figure('Name', 'HOG Features Extraction');
    imshow(img);
    % Maximize the figure window
    set(hFig, 'WindowState', 'maximized');
    hold on;
    plot(visualization);
    title('RGB Channel-wise HOG Features Extraction');

    % Capture the figure frame
    hFigFrame = getframe(hFig);
    
    % Save the figure frame as an image
    %imwrite(hFigFrame.cdata, fullfile(outputFolder, 'hog_feature_extraction.png'));

    % Return HOG features for each channel
    hogFeaturesR = hogFeaturesR';
    hogFeaturesG = hogFeaturesG';
    hogFeaturesB = hogFeaturesB';    
end

function [p2, colorFeatures] = channelwise_histogram_feature(img, outputFolder)
    disp([' '])
    % Display the concatenated feature vector    
    disp('ii) RGB Channel-wise Histogram Features Extraction');
    disp([' '])

    % Compute color histograms for each channel
    histR = imhist(img(:,:,1));
    histG = imhist(img(:,:,2));
    histB = imhist(img(:,:,3));

    % Concatenate the histograms to create a feature vector
    colorFeatures = [histR; histG; histB];

    % Call the simulate_task function
    simulate_task; 
    disp([' '])
    disp("Wait for sometime......")
    disp([' '])

    % Display the color histograms
    gFig = figure('Name', 'RGB Channel-wise Histogram Features Extraction');
    subplot(3,1,1);
    bar(histR, 'r');
    title('Red Channel Histogram');
    subplot(3,1,2);
    bar(histG, 'g');
    title('Green Channel Histogram');
    subplot(3,1,3);
    bar(histB, 'b');
    % Maximize the figure window
    set(gFig, 'WindowState', 'maximized');
    title('Blue Channel Histogram');
    
    % Capture the figure frame
    gFigFrame = getframe(gFig);

    % Return the processed image
    p2 = gFigFrame.cdata;
    
    % Save the figure frame as an image
    %imwrite(gFigFrame.cdata, fullfile(outputFolder, 'histogram_feature_visualization.png'));

    % Return concatenated color features
    colorFeatures = colorFeatures';
end

function [p3, lbpFeatures] = channelwise_LBP_feature(img, outputFolder)
    disp([' '])
    % Display the extracted LBP features
    disp('iii) LBP Features Extraction');
    disp([' '])

    % Convert the image to grayscale
    grayImg = rgb2gray(img);
   
    % Compute LBP features
    lbpFeatures = extractLBPFeatures(grayImg);

     % Call the simulate_task function
    simulate_task; 
    disp([' '])
    disp("Wait for sometime......")
    disp([' '])
    
    % Display the LBP features visualization
    Fig=figure('Name', 'LBP Features Extraction');
    subplot(1, 2, 1);
    imshow(grayImg);
    % Maximize the figure window
    set(Fig, 'WindowState', 'maximized');
    title('Grayscale Image');

    subplot(1, 2, 2);
    bar(lbpFeatures);
    title('LBP Features');

    % Capture the figure frame
    lbpFigFrame = getframe(Fig);

    % Return the processed image
    p3 = lbpFigFrame.cdata;
    
    % Save the figure frame as an image
    %imwrite(lbpFigFrame.cdata, fullfile(outputFolder, 'lbp_feature_visualization.png'));

    % Return LBP features
    lbpFeatures = lbpFeatures';   
end
