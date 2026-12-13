function magnitude = gradient_magnitude(gradient_x, gradient_y)
    % Using the Pythagorean theorem, imagining both gradients as vectors
    % with some direction and length, we want to know the length between
    % them to determine how great the total change in brightness is
    % according to the gradients
    magnitude = sqrt(gradient_x.^2 + gradient_y.^2);
end
