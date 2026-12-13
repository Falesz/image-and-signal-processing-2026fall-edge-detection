function grayscale_pixel = rgb_pixel_to_grayscale(red, green, blue)
    % The human eye perceives different colors in different intensities,
    % hence the magic constant factors
    grayscale_pixel = 0.299 * red + 0.587 * green + 0.114 * blue;
end