% Name: James Prime
% Student ID: 215028657
% Assignment 10: Image Processing and Manipulation

% Goal: To read, process, and personalize a digital RGB image.
%       Generate a custom RGB color using the student number,
%       display the name at the center of the image, and add
%       a colored frame around the image.

% Procedure:
%   1. Define the name and student number.
%   2. Read the provided PNG image using imread().
%   3. Divide the student number into three groups of three digits.
%   4. Calculate the personalized RGB color.
%   5. Add the full name at the center of the image.
%   6. Add a 5-pixel frame around all four edges of the image.
%   7. Display the final personalized image.
%   8. Save the resulting image as a JPG file.

% Challenges:
%   1. Reading and manipulating RGB image matrices.
%   2. Calculating RGB color values from the student number.
%   3. Positioning text at the center of the image.
%   4. Modifying individual pixel values across RGB layers.
%   5. Saving the final image in JPG format.

% Clear the workspace and command window
clear; clc;

% ========================================================================
% Main Portion
% ========================================================================

% Define personal information
studentName = 'James Prime';
studentID = '215028657';
borderThickness = 5;

% Read the provided image
img = imread('Assignment10.png');

% Generate personalized RGB color
rgbColor = generateRGBColor(studentID);
textSize = height(img)/20;

% ========================================================================
% Image Processing
% ========================================================================

% STEP 1: Add name to the center of the image
img = addNameToImage(studentName, rgbColor, textSize, img);

% STEP 2: Add a 5-pixel frame around the image
img = addImageFrame(img, rgbColor, borderThickness);

% Save the final image
imwrite(img, 'JamesPrime.jpg');

% ========================================================================
% Image Processing Functions
% ========================================================================

% Generate personalized RGB color using the student number
function rgbColor = generateRGBColor(studentID)

    % Divide student number into three channels
    R = str2double(studentID(1:3));
    G = str2double(studentID(4:6));
    B = str2double(studentID(7:9));

    % Calculate RGB values
    rgbColor = round([R G B] * 255.0 / 999.0);
end

% Add the student's name to the center of the image
function img = addNameToImage(studentName, rgbColor, textSize, img)

    % Determine image dimensions
    [height, width, ~] = size(img);

    % Calculate center coordinates
    centerX = width / 2;
    centerY = height / 2;

    % Convert RGB values to text color
    textColor = rgbColor / 255;

    % TODO: Draw text directly into the image matrix
end

% Add a frame around all four edges of the image
function img = addImageFrame(img, rgbColor, frameThickness)

    % Modify each RGB channel
    for i = 1:3

        % Set the RGB color value for the current layer
        colorValue = rgbColor(i);

        % Add frame to the top and bottom edges
        img(1:frameThickness, :, i) = colorValue;
        img(end-frameThickness+1:end, :, i) = colorValue;

        % Add frame to the left and right edges
        img(:, 1:frameThickness, i) = colorValue;
        img(:, end-frameThickness+1:end, i) = colorValue;
    end
end
