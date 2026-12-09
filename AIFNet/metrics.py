import pyiqa
import torch
import matplotlib.pyplot as plt
import os

# list all available metrics
print(pyiqa.list_models())

device = torch.device("cuda") if torch.cuda.is_available() else torch.device("cpu")

# create metric with default setting
brisque_metric = pyiqa.create_metric('brisque', device=device)
niqe_metric = pyiqa.create_metric('niqe', device=device)
piqe_metric = pyiqa.create_metric('piqe', device=device)

# check if lower better or higher better
print(brisque_metric.lower_better)
print(niqe_metric.lower_better)
print(piqe_metric.lower_better)

os.chdir("F:/master/an 1/sem 1/software for signal processing, image processing and artificial intelligence/project/examples/AIFNet/AIFNET-main")

folder = "./output/RTF/out_aif"

image_folder = os.path.join(os.getcwd(), folder).replace("\\", "/")

# Initialize arrays to store scores
brisque_scores = []
niqe_scores = []
piqe_scores = []

# Iterate through all image files in the folder
for filename in os.listdir(image_folder):
    if filename.endswith((".bmp", ".jpg", ".JPG", ".PNG", ".png", ".jpeg", ".tif")):  # Filter for image files
        image_path = os.path.join(image_folder, filename).replace("\\", "/")
        
        # Display the image
        image = plt.imread(image_path)
        plt.imshow(image)
        plt.axis('off')  # Turn off axis labels
        plt.title(f"Processing: {filename}")
        plt.show()
        
        # Compute metric scores
        score_brisque = brisque_metric(image_path)
        score_niqe = niqe_metric(image_path)
        score_piqe = piqe_metric(image_path)
        
        # Append scores to lists
        brisque_scores.append(score_brisque.item())
        niqe_scores.append(score_niqe.item())
        piqe_scores.append(score_piqe.item())
        
        # Print the results
        print(f'Image: {filename}')
        print(f'  BRISQUE: {score_brisque.item()}')
        print(f'  NIQE: {score_niqe.item()}')
        print(f'  PIQE: {score_piqe.item()}')
        
# Compute average scores
average_brisque = sum(brisque_scores) / len(brisque_scores) if brisque_scores else 0
average_niqe = sum(niqe_scores) / len(niqe_scores) if niqe_scores else 0
average_piqe = sum(piqe_scores) / len(piqe_scores) if piqe_scores else 0

# Print average scores
print("\nAverage Scores:")
print(f'  Average BRISQUE: {average_brisque:.2f}')
print(f'  Average NIQE: {average_niqe:.2f}')
print(f'  Average PIQE: {average_piqe:.2f}')