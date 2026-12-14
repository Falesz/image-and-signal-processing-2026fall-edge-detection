function edge_image = detect_edges(input_image)
    grayscale_image = image_to_grayscale(input_image);
    
    [gradients_x, gradients_y] = sobel_gradients(grayscale_image);
    gradient_magnitudes = gradient_magnitude(gradients_x, gradients_y);
    
    high_threshold = max(gradient_magnitudes, [], "all") * 0.30;
    low_threshold = high_threshold * 0.35;
    
    edge_image = hysteresis_threshold(gradient_magnitudes, low_threshold, high_threshold);
end