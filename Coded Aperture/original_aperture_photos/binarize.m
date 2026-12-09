I = imread('1_1.jpeg');
BW = imbinarize(I,'adaptive','ForegroundPolarity','dark','Sensitivity',0.4);
%BW = imcomplement(BW);
imwrite (BW,'F:\tv course\poze binare aperturi\1_1_BW.jpeg');

I = imread('1_2.jpeg');
BW = imbinarize(I,'adaptive','ForegroundPolarity','dark','Sensitivity',0.4);
%BW = imcomplement(BW);
imwrite (BW,'F:\tv course\poze binare aperturi\1_2_BW.jpeg');

I = imread('2_1.jpeg');
BW = imbinarize(I,'adaptive','ForegroundPolarity','dark','Sensitivity',0.4);
%BW = imcomplement(BW);
imwrite (BW,'F:\tv course\poze binare aperturi\2_1_BW.jpeg');

I = imread('2_2.jpeg');
BW = imbinarize(I,'adaptive','ForegroundPolarity','dark','Sensitivity',0.4);
%BW = imcomplement(BW);
imwrite (BW,'F:\tv course\poze binare aperturi\2_2_BW.jpeg');

I = imread('3_1.jpeg');
BW = imbinarize(I,'adaptive','ForegroundPolarity','dark','Sensitivity',0.4);
%BW = imcomplement(BW);
imwrite (BW,'F:\tv course\poze binare aperturi\3_1_BW.jpeg');

I = imread('3_2.jpeg');
BW = imbinarize(I,'adaptive','ForegroundPolarity','dark','Sensitivity',0.4);
%BW = imcomplement(BW);
imwrite (BW,'F:\tv course\poze binare aperturi\3_2_BW.jpeg');
