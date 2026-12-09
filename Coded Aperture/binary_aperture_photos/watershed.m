BW = imread('1_1_BW_edited.jpeg');
figure
imshow(BW, [])

BW_resized = imresize(BW,[15 15],'Colormap','original');
imshow(BW_resized, [])

figure
imshow(BW_resized, [])

D = bwdist(~BW_resized);
figure
imshow(D, [])