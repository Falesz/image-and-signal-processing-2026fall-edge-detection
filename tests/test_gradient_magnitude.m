function tests = test_gradient_magnitude
    tests = functiontests(localfunctions);
end

function test_basic_magnitude(test_case)
    gradient_x = [3 0; -3 0];
    gradient_y = [4 5;  4 0];
    
    expected = [5 5; 5 0];
    
    actual = gradient_magnitude(gradient_x, gradient_y);
    
    verifyEqual(test_case, actual, expected);
end

function test_output_size(test_case)
    gradient_x = zeros(5, 7);
    gradient_y = zeros(5, 7);
    
    actual = gradient_magnitude(gradient_x, gradient_y);
    
    verifySize(test_case, actual, [5 7]);
end
