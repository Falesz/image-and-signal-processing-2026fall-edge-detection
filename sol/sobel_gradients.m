function [gradient_x, gradient_y] = sobel_gradients(input_image)
    kernel_x = [
        -1  0  1;
        -2  0  2;
        -1  0  1
        ];
    
    kernel_y = [
        -1 -2 -1;
        0  0  0;
        1  2  1
        ];
    
    [height, width] = size(input_image);
    
    % These will contain the gradient values of every single pixel in the
    % input image; a positive value at a position in gradient_x means the
    % brightness is increasing from left to right; a positive value at a
    % position in gradient_y means the brightness is increasing from top 
    % to bottom
    gradient_x = zeros(height, width);
    gradient_y = zeros(height, width);

    for row = 2:height-1
        for col = 2:width-1
            neighbourhood = input_image( ...
                row-1:row+1, col-1:col+1);

            gradient_x(row, col) = sum( ...
                neighbourhood .* kernel_x, "all");
    
            gradient_y(row, col) = sum( ...
                neighbourhood .* kernel_y, "all");
        end
    end
end
