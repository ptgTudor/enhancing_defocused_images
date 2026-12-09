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
lucy_dI = zeros(size(I, 1), size(I, 2), 3);
sdI = zeros(size(I, 1), size(I, 2), 3);
DifImg = zeros(size(I, 1), size(I, 2), 3);
AvgDif = zeros(size(I, 1), size(I, 2), 3);
FinalDeblur = zeros(size(I, 1), size(I, 2));
DepMap = zeros(size(I, 1), size(I, 2));

% mean filter kernel:
% (smooth or average the pixel differences in the difference image, and it is utilized for the purpose of reducing noise or artifacts in the deblurring process)
wind_sz = 5; % window size
h_mean = ones(wind_sz, wind_sz) / (wind_sz * wind_sz);

for k = 1:9 % loading data corresponding to 1 of 9 filters iteratively
    filt_scaled = load(strcat('filt_scl0', int2str(k), '.mat'));
    % trying to deblur with each filter from the current scale
    for r = 1:7 % iterate over 7 calibration values
        filt = filt_scaled.filts{1, r};
        % lucy_dI(:, :, k, r) = deconvlucy(I, filt, 20); % Lucy Deconvolution
        sdI(:, :, k, r) = deconvSps(I, filt, 0.05, 200); % Sparse Deconvolution
        % absolute difference between the original image I and the deconvolutioned image
        % DifImg(:, :, k) = abs(I - lucy_dI(:, :, k));
        DifImg(:, :, k, r) = abs(I - sdI(:, :, k, r));
        % mean filter h_mean to the difference image and stores the result in AvgDif
        AvgDif(:, :, k, r) = imfilter(DifImg(:, :, k, r), h_mean);
    end
    clear filt_scaled;
end

% compute the final deblurring result:

% 1. finding the indexes k and r corresponding to the minimum in AvgDif and display the depth map

% minimum values along the fourth dimension of AvgDif (corresponding to different calibration values) 
[AvgDifMinScale, FiltShift] = min(AvgDif, [], 4);
% minimum values along the third dimension of AvgDifMinScale (corresponding to different scales)
[MinDif, DepMap] = min(AvgDifMinScale, [], 3);

figure();
image(DepMap, 'CDataMapping', 'scaled'); % depth map

% 2. final restored image:
% iterating over each pixel in the input image and extracting the deblurred pixel value from the corresponding scale and calibration based on the depth map
for i = 1 : size(I, 1)
    for j = 1 : size(I, 2)
        % FinalDeblur(i, j) = lucy_dI(i, j, DepMap(i, j), FiltShift(i, j, DepMap(i, j)));
        FinalDeblur(i, j) = sdI(i, j, DepMap(i, j), FiltShift(i, j, DepMap(i, j)));
    end
end

figure();
imshow(FinalDeblur)