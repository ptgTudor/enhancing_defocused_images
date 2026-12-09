from PIL import Image
import os

os.chdir("F:/master/an 1/sem 1/software for signal processing, image processing and artificial intelligence/project/examples/AIFNet/AIFNET-main")

# Load the input image
input_image_path = "./coded_aperture_images/IMG_9581.JPG"  # Replace with your image file path
output_image_path = "./coded_aperture_images/input_9581.png"  # Path to save the grayscale image

# Open the image
image = Image.open(input_image_path)

# Convert the image to grayscale
grayscale_image = image.convert("L")

# Save the grayscale image
grayscale_image.save(output_image_path)

print(f"Grayscale image saved at {output_image_path}")