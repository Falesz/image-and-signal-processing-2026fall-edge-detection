% Image and Signal Processing - Fall 2026 - Edge Detection
% Input
input_image_files = [
    dir(fullfile("input/*.jpg"));
    dir(fullfile("input/*.png"));
    ];

if ~exist("output", "dir")
    mkdir("output");
end

for i = 1:length(input_image_files)
    input_filename = input_image_files(i).name;
    input_path = fullfile("input", input_filename);

    input_image = im2double(imread(input_path));
    edge_image = detect_edges(input_image);

    [~, filename, ~] = fileparts(input_filename);
    figure;
    imshow(input_image);
    title(filename);
    figure;
    imshow(edge_image);
    title(filename + " edge detection");

    output_filename = filename + "_edges.png";
    output_path = fullfile("output", output_filename);

    imwrite(edge_image, output_path);
end