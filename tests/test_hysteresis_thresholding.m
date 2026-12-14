function tests = test_hysteresis_thresholding
    tests = functiontests(localfunctions);
end

function test_connected_weak_edges_are_preserved(test_case)
    magnitudes = [
        0  0  0  0  0;
        0  10  6  6  0;
        0  0  0  6  0;
        0  0  0  0  0;
        ];
    
    actual = hysteresis_threshold(magnitudes, 5, 10);
    
    expected = logical([
        0  0  0  0  0;
        0  1  1  1  0;
        0  0  0  1  0;
        0  0  0  0  0;
        ]);
    
    verifyEqual(test_case, actual, expected);
end

function test_disconnected_weak_edges_are_removed(test_case)
    magnitudes = [
        10  0  0  0;
        0   0  0  0;
        0   0  6  0;
        0   0  0  0;
        ];
    
    actual = hysteresis_threshold(magnitudes, 5, 10);
    
    expected = logical([
        1  0  0  0;
        0  0  0  0;
        0  0  0  0;
        0  0  0  0;
        ]);
    
    verifyEqual(test_case, actual, expected);
end