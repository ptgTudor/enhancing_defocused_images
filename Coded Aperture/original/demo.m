clear all
close all
load demo_inp

BW = imread('F:\tv course\poze binare aperturi\1_4_BW_edited.jpeg');
BW = rot90(BW);
BW = rot90(BW);
BW = rot90(BW);
figure, imshow(BW)
%D = bwdist(~BW);
%BW_gauss = imgaussfilt(BW, 0.5);

filt = imresize(BW, [15 15], "lanczos3");
filt = double(rgb2gray(filt));

filt = filt / sum(sum(filt));

figure, imshow([I])
title('input')
drawnow

figure, imshow(imresize(filt/max(filt(:)),20))
title('kernel')
drawnow

lucy_dI=deconvlucy(I,filt,20);
figure, imshow([lucy_dI])
title('lucy deconv')
drawnow 

[dI1]=deconvL2(I,filt,0.002,80);
[dI2]=deconvL2(I,filt,0.01,80);

figure, imshow([dI1,dI2])
title('L2 deconv (varying smoothness weight)')
drawnow

[fdI1]=deconvL2_frequency(I,filt,0.002);
[fdI2]=deconvL2_frequency(I,filt,0.01);

figure, imshow([fdI1,fdI2])
title('L2 deconv in frequency domain (varying smoothness weight)')
drawnow

[sdI1]=deconvSps(I,filt,0.001,200);
[sdI2]=deconvSps(I,filt,0.004,200);

figure, imshow([sdI1,sdI2])
title('sparse deconv (varying smoothness weight)')
drawnow

%Note: if you try this code with your own filter, 
%and you arent happy with the result, you might 
%need to flip your filter:
%filt=fliplr(flipud(filt)).
