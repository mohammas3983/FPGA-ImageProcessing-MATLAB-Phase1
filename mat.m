clc;
clear;
close all;

image_path = "noisy_salt_pepper.png";
img = imread(image_path);

if size(img, 3) ~= 3
    error('Image must be RGB (3-channel) for FPGA conversion!');
end

[height, width, channels] = size(img);
fprintf('Image dimensions: %d rows x %d columns\n', height, width);

R = uint32(img(:,:,1));
G = uint32(img(:,:,2));
B = uint32(img(:,:,3));

pixel_24bit = bitshift(R, 16) + bitshift(G, 8) + B;

pixel_vector = pixel_24bit';
pixel_vector = pixel_vector(:);

hex_vector = dec2hex(pixel_vector, 6);

coe_filename = 'image_color_data.coe';
fid = fopen(coe_filename, 'w');

fprintf(fid, 'memory_initialization_radix=16;\n');
fprintf(fid, 'memory_initialization_vector=\n');

for i = 1:length(hex_vector)
    if i == length(hex_vector)
        fprintf(fid, '%s;', hex_vector(i,:));
    else
        fprintf(fid, '%s,\n', hex_vector(i,:));
    end
end

fclose(fid);
fprintf('Successfully generated %s file!\n', coe_filename);