% Image and Signal Processing - Fall 2026 - Edge Detection
% Input
input_image = im2double(imread("../input/kossuth1.jpg"));
figure, imshow(input_image);
title("Input image");

grayscale_image = rgb_image_to_grayscale(input_image);
figure, imshow(grayscale_image);
title("Grayscale image");