
function tests = test_sobel_gradient
    tests = functiontests(localfunctions);
end

function test_vertical_brightness_boundary(test_case)
    input_image = [
        10  10  100;
        10  10  100;
        10  10  100
        ];
    
    [gradient_x, gradient_y] = sobel_gradients(input_image);
    
    expected_gradient_x = [
        0  0   0;
        0  360 0;
        0  0   0
        ];
    
    expected_gradient_y = zeros(3, 3);
    
    verifyEqual(test_case, gradient_x, expected_gradient_x);
    verifyEqual(test_case, gradient_y, expected_gradient_y);
end

function test_horizontal_brightness_boundary(test_case)
    input_image = [
        10  10  10;
        10  10  10;
        100 100 100
        ];
    
    [gradient_x, gradient_y] = sobel_gradients(input_image);
    
    expected_gradient_x = zeros(3, 3);
    
    expected_gradient_y = [
        0  0   0;
        0  360 0;
        0  0   0
        ];
    
    verifyEqual(test_case, gradient_x, expected_gradient_x);
    verifyEqual(test_case, gradient_y, expected_gradient_y);
end

function test_negative_horizontal_gradient(test_case)
    input_image = [
        100 100 10;
        100 100 10;
        100 100 10
        ];
    
    [gradient_x, gradient_y] = sobel_gradients(input_image);
    
    verifyEqual(test_case, gradient_x(2, 2), -360);
    verifyEqual(test_case, gradient_y(2, 2), 0);
end
