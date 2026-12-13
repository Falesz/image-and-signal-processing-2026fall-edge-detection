function tests = test_threshold_edges
    tests = functiontests(localfunctions);
end

function test_basic_thresholding(test_case)
    magnitude = [
        0.1  0.3;
        0.5  0.2
        ];
    
    expected = logical([
        0  1;
        1  0
        ]);
    
    actual = threshold_edges(magnitude, 0.2);
    
    verifyEqual(test_case, actual, expected);
end
