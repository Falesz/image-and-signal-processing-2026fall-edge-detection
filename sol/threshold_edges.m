function edge_image = threshold_edges(gradient_magnitude, threshold)
    edge_image = gradient_magnitude > threshold;
end