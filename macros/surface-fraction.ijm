// #2 Macro script to measure the surface fraction of cells in the field of view

// -------------------------------------------------------------
// Open all of the 15 images as a stack (drag and drop the image folder)
// before running the macro
// -------------------------------------------------------------

// Current image name
title = getTitle();

// Split RGB color channels
run("Split Channels");

// We'll work on the green channel for cell segmentation,
// and use the blue channel to segment the field of view 
selectImage(title + " (red)");
close;

selectImage(title + " (blue)");
rename("blue");

selectImage(title + " (green)");
rename("green");

// Subtract a max projection to remove the dust on the lens
run("Z Project...", "projection=[Max Intensity]");
selectImage("MAX_green");

imageCalculator("Subtract create 32-bit stack", "green","MAX_green");
selectImage("Result of green");
rename("cells");
run("8-bit");

// FoV analysis on the `blue` channel image
selectImage("blue");
rename("field of view");
setAutoThreshold("Otsu dark");
run("Convert to Mask", "method=Otsu background=Dark black");
run("Fill Holes", "stack");
run("Set Measurements...", "area redirect=None decimal=3");
run("Analyze Particles...", "size=0-Infinity circularity=0.0-1.00 show=[Overlay Masks] summarize stack");

// Back to the subtracted image
selectImage("cells");

// Threshold the cells
setThreshold(0, 220);
run("Convert to Mask", "background=Light black");
run("Fill Holes", "stack");
run("Open", "stack");

// Measure the `Area` property
run("Set Measurements...", "area redirect=None decimal=3");

run("Analyze Particles...", "summarize stack");
