function edge_image = detect_edges(input_image)
    grayscale_image = image_to_grayscale(input_image);
    
    [gradients_x, gradients_y] = sobel_gradients(grayscale_image);
    gradient_magnitudes = gradient_magnitude(gradients_x, gradients_y);
    
    threshold = max(gradient_magnitudes, [], "all") * 0.15;
    
    edge_image = threshold_edges(gradient_magnitudes, threshold);
end