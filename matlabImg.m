clc;
clear;
close all;

image_path = "noisy_salt_pepper.png"; %put image path here
image = imread(image_path);


% phase1 --> converting colored image to gray image
if size(image,3) == 3
    gray_image = rgb2gray(image);
else
    gray_image = image;
end


% phase2 --> denoising the gray image
[m,n] = size(gray_image);
denoised_image = zeros(m,n);
for median_filter_count=1 : 2
    for i=2:m-1
        for j=2:n-1
            if median_filter_count==1
                block = gray_image(i-1:i+1 , j-1:j+1);
            else
                block = denoised_image(i-1:i+1 , j-1:j+1);
            end
            vector = block(:);
            vector = sort(vector);
            denoised_image(i,j) = vector(5);
        end
    end
end


% phase3 --> laplace filtering
k = [1,1,1 ;
     1,-8,1 ;
     1,1,1];
laplace_filtered_image = zeros(m,n);
for i=2:m-1
    for j=2:n-1
        block = denoised_image(i-1:i+1 , j-1:j+1);
        sum = 0;
        for ip=1:3
            for jp=1:3
                sum = sum + (block(ip,jp)*k(ip,jp));
            end
        end
        laplace_filtered_image(i,j) = sum;
    end
end


% phase4 --> putting threshold
threshold = 40;
improved_laplace_filtered_image = zeros(m,n);
for i=2:m-1
    for j=2:n-1
        if abs(laplace_filtered_image(i,j)) < threshold
            improved_laplace_filtered_image(i,j) = 0;
        else
            improved_laplace_filtered_image(i,j) = 255;
        end
    end
end


% phase5 --> show results
figure;
subplot(1,3,1); imshow(denoised_image, []); 
title('تصویر دینویز شده');
subplot(1,3,2); imshow(uint8(laplace_filtered_image), []); 
title('لاپلاس (مقدار خام)');
subplot(1,3,3); imshow(uint8(improved_laplace_filtered_image), []); 
title('لاپلاس (آستانه دار)');