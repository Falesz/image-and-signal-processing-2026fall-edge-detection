function tests = test_grayscaling
    tests = functiontests(localfunctions);
end

function test_rgb_pixel_to_grayscale(testCase)
    actual = rgb_pixel_to_grayscale(100, 150, 200);
    
    expected = 0.299 * 100 + 0.587 * 150 + 0.114 * 200;
    
    verifyEqual(testCase, actual, expected);
end

function test_already_grayscaled_image(testCase)
    input = [0.2 0.5; 0.7 1.0];
    
    actual = image_to_grayscale(input);
    
    verifyEqual(testCase, actual, input);
end

function test_rgb_image_to_grayscale(testCase)
    input = zeros(2, 2, 3);
    input(:, :, 1) = 1;
    input(:, :, 2) = 0;
    input(:, :, 3) = 0;
    
    actual = image_to_grayscale(input);
    
    expected = ones(2, 2) * 0.299;
    
    verifyEqual(testCase, actual, expected);
end

function test_unsupported_channel_count(testCase)
    input = zeros(2, 2, 4);
    
    verifyError(testCase, ...
        @() image_to_grayscale(input), ...
        "image_to_grayscale:unsupported_channel_count");
end
