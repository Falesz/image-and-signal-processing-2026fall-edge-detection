function grayscale_image = rgb_image_to_grayscale(rgb_image)
    [height, width, ~] = size(rgb_image);
    % The third return value would have been the number of color channels,
    % but that is exactly what we do not care about.
    
    grayscale_image = zeros(height, width);
    
    for row = 1:height
        for col = 1:width
            red = rgb_image(row, col, 1);
            green = rgb_image(row, col, 2);
            blue = rgb_image(row, col, 3);
    
            grayscale_image(row, col) = rgb_pixel_to_grayscale(red, green, blue);
        end
    end
end