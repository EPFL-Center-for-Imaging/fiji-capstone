![banner](./slides/media/banner.png)
# 🔬 Fiji Capstone Challenge

**Blood cells analysis**

This workshop will let you apply what you've learned so far in image analysis. It will also introduce you to **Fiji macros** for scripting your workflows and making them more reproducible.

## Dataset

The dataset is made of 15 brightfield microscopy images from standard blood smear tests (public data from [Mousavi Kouzehkanan, Z. et al.](https://www.nature.com/articles/s41598-021-04426-x)). The cells are stained using *Giemsa staining*:

<div style="text-align: center; margin-top: 20px; margin-bottom: 20px">
	<img src="./slides/media/cells-alt.png" alt="cells.png" height="250px">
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
