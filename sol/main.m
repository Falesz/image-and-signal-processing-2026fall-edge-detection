% Image and Signal Processing - Fall 2026 - Edge Detection
% Input
input_image = im2double(imread("input/sociologist.jpg"));
figure, imshow(input_image);
title("Input image");

grayscale_image = image_to_grayscale(input_image);
figure, imshow(grayscale_image);
title("Grayscale image");

[gradients_x, gradients_y] = sobel_gradients(grayscale_image);
gradient_magnitudes = gradient_magnitude(gradients_x, gradients_y);

threshold = max(gradient_magnitudes, [], "all") * 0.15;

edge_mask_image = threshold_edges(gradient_magnitudes, threshold);
figure, imshow(edge_mask_image);
title("Edge detection");