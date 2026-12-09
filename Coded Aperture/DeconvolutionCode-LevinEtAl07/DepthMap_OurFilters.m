clear all
close all

[IMG, cmap] = imread("IMG_4076.JPG");
IMG_GRAY = rgb2gray(IMG);

% resizing the grayscale image to 20% of its original size using Lanczos3 interpolation
IMG_RESIZED = imresize(IMG_GRAY, 0.2, 'lanczos3');

I = double(IMG_RESIZED) / 255;

% displaying the greyscale iamge
figure, imshow(I)
title('input')
drawnow

% arrays for storing results
lucy_dI = zeros(size(I, 1), size(I, 2), 5);
sdI = zeros(size(I, 1), size(I, 2), 5);
DifImg = zeros(size(I, 1), size(I, 2), 5);
AvgDif = zeros(size(I, 1), size(I, 2), 5);
FinalDeblur = zeros(size(I, 1), size(I, 2));
DepMap = zeros(size(I, 1), size(I, 2));

% loading the filter
Aperture = imread('1_4_BW_edited.jpeg');
Aperture = rot90(Aperture);
Aperture = double(rgb2gray(Aperture));

% mean filter kernel:
% (smooth or average the pixel differences in the difference image, and it is utilized for the purpose of reducing noise or artifacts in the deblurring process)
wind_sz = 5; % window size
h_mean = ones(wind_sz, wind_sz) / (wind_sz * wind_sz);

for k = 1:5 % loads data corresponding to each scaling of the filter
    Aperture = imresize(Aperture, [7 + ((k-1) * 2), 7 + ((k-1) * 2)], 'lanczos3');
    filt = Aperture / sum(sum(Aperture));

    % try to deblur with the current scale
    % lucy_dI(:, :, k) = deconvlucy(I, filt, 20); % Lucy deconvolution
    sdI(:, :, k) = deconvSps(I, filt, 0.005, 200); % Sparse deconvolution

    % absolute difference between the original image I and the deconvolutioned image
    % DifImg(:, :, k) = abs(I - lucy_dI(:, :, k)); 
    DifImg(:, :, k) = abs(I - imfilter(sdI(:, :, k), filt)); 
    
    % mean filter h_mean to the difference image and stores the result in AvgDif
    AvgDif(:, :, k) = imfilter(DifImg(:, :, k), h_mean);
end

% computing the final deblurring result

% 1. finding the indexes k of the filters corresponding to the minimum in AvgDif and display the depth map

% minimum values along the third dimension of AvgDifMinScale (corresponding to different scales) 
[MinDif, DepMap] = min(AvgDif, [], 3);

figure();
image(DepMap, 'CDataMapping', 'scaled'); % depth map

% 2. final restored image:
% iterating over each pixel in the input image and extracting the deblurred pixel value from the corresponding scale and calibration based on the depth map
for i = 1 : size(I, 1)
    for j = 1 : size(I, 2)
        % FinalDeblur(i, j) = lucy_dI(i, j, DepMap(i, j));
        FinalDeblur(i, j) = sdI(i, j, DepMap(i, j));
    end
end

figure();
imshow(FinalDeblur)