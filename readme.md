![banner](./slides/media/banner.png)
# 🔬 Fiji Capstone Challenge

**Blood cells analysis**

This workshop will let you apply what you've learned so far in image analysis. It will also introduce you to **Fiji macros** for scripting your workflows and making them more reproducible.

## Dataset

The dataset is made of 15 brightfield microscopy images from standard blood smear tests (public data from [Mousavi Kouzehkanan, Z. et al.](https://www.nature.com/articles/s41598-021-04426-x)). The cells are stained using *Giemsa staining*:

<div style="text-align: center; margin-top: 20px; margin-bottom: 20px">
	<img src="./slides/media/cells-alt-2.png" alt="cells.png" height="250px">
</div>

- The <span style="color:#893db2">saturated purple/pink</span> cells are immature **white blood cells**, also known as leukemic blasts.
- The smaller <span style="color:#656069">lavender grey</span> cells are **red blood cells**. They are around 6 to 8 microns in diameter.

These images were acquired at a 100X magnification by a phone camera directly mounted on the eyepiece (and saved as Jpeg..) - this may not be the best practice, but it gives us a perfect image analysis challenge!

## Challenges

1. The diagnosis of leukemia is associated with the proliferation of immature white blood cells. We are therefore interested in **detecting and counting these white blood cells**.

2. To validate the smear test, we would like to determine the degree of blood dilution, which involves measuring the **surface fraction** of the glass slide that is covered with blood cells (red or white).

## Steps

Your task is to develop a robust image analysis pipeline to address these challenges, using Fiji.

### Inspect the images

Before diving into processing the images, you should examine the dataset to determine:

- How consistent was the acquisition? Are there any notable differences among the images in the dataset?
- Do you notice any imaging artefacts? What is the overall quality of the images?
- Are the images suitable for addressing your scientific questions?

### Develop a workflow in Fiji

Once you're ready, you can start developing your image analysis workflows to address the challenges. As you progress, you can **use the Fiji Macro recorder** (`Plugins > Macro > Record…`) together with the **Script Editor** (`File > New > Script...`) to build up a macro script that will allow you to reproduce your analysis.

### Need any help?

If you need help with the challenge, feel free to raise your hand and ask a teaching assistant for assistance.

**Good luck!**

<br>
<br>

↪️ A **proposed solution** is detailed in the next pages (we recommend you read it *after* you've completed the challenges).

![banner](./slides/media/banner.png)
# 🔬 Walk-Through Solution

> ⚠️ Spoiler alert! We recommend that you read this part *after* you've completed the challenge yourself...

## Inspecting the images

Here are a few example quality control notes on the dataset:

```
- If needed, we could downscale the images by a factor 2 or 4
- If needed, the field of view could be cropped
- Good consistency between the images (illumination, movement, appearance of the structures)
- Good contrast between the cells and the background, and between the two types of cells
- Dirt on the lens; could it be removed with a background subtraction?
- Air bubbles - is that a problem? 
- Cells slightly out-of-focus on the sides of the FoV
- Tiny cell fragments dispersed around the FoV
- A few "exploded" cell membranes 
- Jpeg artefacts (acceptable - we don't need to measure intensities)
- Cells are sometimes touching, especially the red blood cells
- Not sure what to do about WBC membranes, which appear like RBC
```

The main conclusion from these observations is that the analysis should be feasible using these data.

## Pre-processing the dataset

We can pre-process the images by cropping them more closely around the field of view, and downscaling them by a factor 2.

1. Open one of the images, for example `20190130_203522.tif`
2. Open the **macro recorder**: `Plugins > Macro > Record…`
3. Crop around the field of view (`Image > Crop`)
4. Resize the cropped image by a factor `0.5` (`Image > Scale...`)
5. Create a new folder in which to save the pre-processed images (e.g. `/data-preprocessed`)
6. Open `Process > Batch > Macro...`
7. Set the `Input` and `Output` folder paths
8. Copy the commands from the macro recorder into the text field:
```
// Crop around the FoV:
makeRectangle(0, 448, 3120, 3712);
run("Crop");

// Downscale the images by a factor 2:
run("Scale...", "x=0.5 y=0.5 width=1560 height=1812 interpolation=Bilinear average create");
```
9. Click **Process**. All the images in the input folder should all be processed and saved in the output folder.

## Fiji workflow (example)

1. Drag and drop **the whole folder** of images (e.g., `/data-preprocessed`) into Fiji to open the images as a sequence.
2. `Image > Color > Split Channels`. Select the green channel, and use `Image > Rename` to rename it `green`. Also rename the blue channel `blue`. You can close the red channel.

### Removing dust from the lens

3. On the **green** image: `Image > Stacks > Z-Project...`, select **Max Intensity** and OK.
4. `Process > Image Calculator...`, select *green*, *Subtract*, and *MAX_green*, 32-bit result, and OK.
5. On the subtracted image: `Image > Type > 8-bit`.

### Counting the white blood cells

6. Duplicate the subtracted image with `Image > Duplicate...`, so that we can work on a copy.
7. `Image > Adjust > Threshold`, untick *black background*, set the threshold to **160**, then **Apply**.
8. On the binary mask: `Process > Binary > Fill Holes`, then `Process > Binary > Open`.
9. `Analyze > Set measurements...`, tick **Area**.
10. `Analyze > Analyze Particles...`, set the size to `1500-Infinity` and the circularity to `0.10-1.00`. Show *Overlay Masks*, tick *Summarize* and *Exclude on edges*, then click OK. A table of results should appear, including a *Count* column, an *Average Size* column, and one row per image (15 rows). You can save the table as a CSV file from `File > Save As...`.

### Measuring the area of the field of view

11. On the **blue** image: `Image > Adjust > Threshold`, tick **Dark background**, select **Otsu** and **Apply**.
12. On the binary mask: `Process > Binary > Fill Holes`.
13. `Analyze > Set measurements...`, tick **Area**.
14. `Analyze > Analyze Particles...`, set the size to `00-Infinity` and the circularity to `0.00-1.00`. Tick *Summarize*, untick *Exclude on edges*, then click OK. You should get a table of results with a column *Total Area* representing the area of the field of view in each image.

### Measuring the area of the cells

15. Select the **subtracted** image again.
16. `Image > Adjust > Threshold`, untick *black background*, set the threshold to **220**, then **Apply**.
17. On the binary mask: `Process > Binary > Fill Holes`, then `Process > Binary > Open`.
18. `Analyze > Set measurements...`, tick **Area**.
19. `Analyze > Analyze Particles...`, remove any circularity/size filters, tick *Summarize* and *Exclude on edges*, then click OK.

You now have two tables of results, each with a *Total Area* column. The surface fraction occupied by the cells is simply the result of `Total Area (cells) / Total Area (field of view)`.

## Creating a Fiji macro

Open the *Script Editor* with `File > New > Script...`. Save a new macro script, e.g. as `wbc-counts.ijm`. As you progress through your image analysis, copy the necessary Fiji commands from the macro recorder into the editor to build up your script. To test your macro, close all windows (`File > Close All`), reopen the original image stack and run your macro on it. This will execute the operations in your script in the order you specified and reproduce your results.

The two macros corresponding to the Fiji workflows described above can be downloaded from the following link: 

[https://github.com/EPFL-Center-for-Imaging/fiji-capstone](https://github.com/EPFL-Center-for-Imaging/fiji-capstone)

## Authors

This workshop was prepared by the [EPFL Center for Imaging](https://imaging.epfl.ch/). For any questions or enquiries, please contact us by email at `imaging@epfl.ch`.