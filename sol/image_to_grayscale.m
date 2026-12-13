function grayscale_image = image_to_grayscale(rgb_image)
    [height, width, channel_count] = size(rgb_image);

    if channel_count == 1
        grayscale_image = rgb_image;
        return;
    elseif channel_count ~= 3
        error("image_to_grayscale:unsupported_channel_count", ... 
            "Input must have 1 or 3 channels.");
    end
    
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