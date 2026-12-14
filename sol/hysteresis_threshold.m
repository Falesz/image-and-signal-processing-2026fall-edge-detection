function edge_image = hysteresis_threshold(gradient_magnitudes, low_threshold, high_threshold) 
    weak_edges = gradient_magnitudes >= low_threshold;
    strong_edges = gradient_magnitudes >= high_threshold;
    
    edge_image = false(size(gradient_magnitudes));
    
    [strong_rows, strong_cols] = find(strong_edges);
    queue = sub2ind(size(gradient_magnitudes), strong_rows, strong_cols);
    
    head = 1;
    tail = numel(queue);
    
    edge_image(strong_edges) = true;
    
    while head <= tail
        current_pixel = queue(head);
        head = head + 1;
    
        [row, col] = ind2sub(size(gradient_magnitudes), current_pixel);

        for row_offset = -1:1
            for col_offset = -1:1
    
                neighbour_row = row + row_offset;
                neighbour_col = col + col_offset;

                if neighbour_row < 1 || neighbour_row > size(gradient_magnitudes, 1) || ...
                        neighbour_col < 1 || neighbour_col > size(gradient_magnitudes, 2)
                    continue;
                end
                
                if weak_edges(neighbour_row, neighbour_col) && ...
                        ~edge_image(neighbour_row, neighbour_col)
    
                    edge_image(neighbour_row, neighbour_col) = true;
    
                    tail = tail + 1;
                    queue(tail) = sub2ind(size(gradient_magnitudes), ...
                        neighbour_row, neighbour_col);
                end
            end
        end
    end
end
