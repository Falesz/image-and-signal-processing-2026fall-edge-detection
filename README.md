# Image and Signal Processing - 2026 Fall - Edge detection

## About the program

This is a simple edge detection software solution developed in Matlab. Images may be placed in the `input` folder and running the program will create edge detection masks based on them. The program is the solution for a Category 1 Image and Signal Processing final assignment, meaning the underlying mathematics are implemented from scratch.

## AI policy

I used AI heavily for researching the learning material, topics around the subject matter and for prototyping Matlab code. All the code in the final solution in the version control system is 100% human handwritten code. The workflow and software design are my original.

## How to use

The most straightforward way to use the program is to upload the source and input files to Matlab ONLINE or create a local copy of the repository and open it as a project with the Matlab development environment. Using that, you may run the program by executing `main.m` from the project root.  
This will explore the `input` folder for `jpg` and `png` images and apply the edge detection algorithm on all of them. The outputs are shown in Matlab figures and they are persisted in the `output` folder for later viewing.

## Edge detection pipeline

The program executes the following pipeline:  
Input -> Grayscale images if necessary -> Calculate brightness gradients using a Sobel kernel -> Determine gradient magnitudes -> Apply hysteresis thresholding to create an edge mask -> Output

### Input

Image files are to be placed in the `input` folder. The program gathers all `jpg` and `png` files from there and hands them over to the edge detection algorithm one by one in a loop, converting them into arrays of doubles.

### Grayscaling

The program supports grayscaled (1 channel) and RGB images with exactly 3 channels. Attention: any other number of channels will throw an error! For images that already have just 1 channel, this step is effectively skipped: the grayscaling solution returns grayscaled images as they are.  
All RGB image inputs are processed pixel by pixel. The pixels are grayscaled with the following formula:

$$
Pixel brightness = 0.299 × R + 0.587 × G + 0.114 × B
$$

where R, G and B are the color intensity values from the red, green and blue channels. The coefficients are selected based on AI recommendation, to represent how intensely the human eye perceives the different color channels.

### Sobel kernels

Sobel kernels are used to calculate where the changes in brightness happen in the grayscaled images.

The horizontal Sobel kernel is:

$$
K_x =
\begin{bmatrix}
-1 & 0 & 1 \\
-2 & 0 & 2 \\
-1 & 0 & 1
\end{bmatrix}
$$

The vertical Sobel kernel is:

$$
K_y =
\begin{bmatrix}
-1 & -2 & -1 \\
0 & 0 & 0 \\
1 & 2 & 1
\end{bmatrix}
$$

Applying $K_x$ to a pixel's $3×3$ neighbourhood will produce a positive number if the brightness is increasing from left to right and a negative number if it is increasing from right to left. The magnitude of the result tells us how strong that change in brightness is. In largely uniform areas, where changes in brightness are miniscule, the result will be close to 0.

Applying $K_y$ to a pixel's neighbourhood will produce a positive number if the brightness is increasing from top to bottom and a negative number if it increases from bottom to top.

Applying both of these matrices to every pixel in the input image gives us two gradient maps / masks, $G_x$ corresponding to the vertical  and $G_y$ to the horizontal gradients.

### Determining gradient magnitudes

Using the values in $G_x$ and $G_y$ we can imagine them as vectors with some length. Using the Pythagorean theorem we can determine an ultimate, single value for the change in brightness at the given pixel position. At this point, we don't care about the direction of the changes, only their magnitude, so the formula for calculating the gradient magnitude at pixel position $i, j$ in the input image is:

$$G = \sqrt{G_{x_{i,j}}^2 + G_{y_{i,j}}^2}$$

Doing so for all pixel positions in the input image gives us a gradient magnitude map.

### Hysteresis thresholding for edge detection

With the gradient magnitude map all that is left is to select a threshold and classify pixels with brightnesses below that to be non-edges and pixels above the threshold as edges. Using hysteresis thresholding we select a high and a low threshold. Pixels with brightnesses above the high threshold are strong edges. Pixels below the low threshold are background. Pixels in between are weak edges. These are kept if they have any strong edge pixels neighboring them vertically, horizontally or diagonally (so anywhere in their $3×3$ area) and discarded if not.
The formulas for selecting these thresholds are based on the values found in the gradient map:

$$T_{high} = max(G) × 0.3$$

$$T_{low} = T_{high} × 0.35$$

The coefficients here are largely arbitrary, they have been selected based on manual experimentation.

### Output

Having created an array of doubles where values correspond to black and white pixels, all that is left is to display them in a figure and save as an image file in the `output` folder. The names of the generated images correspond to the names of the input files, following the scheme of `<original_filename>.png` becoming `<original_filename>_edges.png` in the output.

## Testing

The project includes unit tests for the mathematical functions implemented. These follow as:
- `test_rgb_pixel_to_grayscale`: tests whether an RGB pixel is correctly grayscaled according to the above formula for grayscaling
- `test_already_grayscaled_image`: tests whether the grayscaling is effectively skipped for images that already only contain a single channel
- `test_rgb_image_to_grayscale`: tests whether an entire image is correctly grayscaled using `rgb_pixel_to_grayscale`
- `test_unsupported_channel_count`: tests whether the program throws an error for any input images that have channel counts other than 1 or 3
- `test_vertical_brightness_boundary`: tests whether vertical gradients are picked up by the Sobel kernels while horizontal gradients are not present in the input
- `test_horizontal_brightness_boundary`: tests whether horizontal gradients are picked up by the Sobel kernels while vertical gradients are not present in the input
- `test_negative_horizontal_gradient`: tests whether a negative value is returned after applying the Sobel kernels for gradients changing the appropriate direction
- `test_basic_magnitude`: tests whether gradient magnitudes are correctly calculated
- `test_output_size`: tests whether the size of the gradient map matches that of the input
- `test_basic_thresholding`: tests whether pixels in a gradient map are correctly classified as edges and background

The tests can be run and viewed in the Matlab development environment with the commands
```
results = runtests("tests");
table(results)
```
in the Matlab commandline tool.