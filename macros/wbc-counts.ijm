// #1 Macro script to segment and count the white blood cells (WBC)

// -------------------------------------------------------------
// Open all of the 15 images as a stack (drag and drop the image folder)
// before running the macro
// -------------------------------------------------------------

// Current image name
title = getTitle();

// Split RGB color channels
run("Split Channels");

// We'll work on the green channel (close the others)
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
rename("subtracted");
run("8-bit");

// Threshold the WBC
setThreshold(0, 140);
run("Convert to Mask", "background=Light black");

// Clean up the mask
run("Fill Holes", "stack");
run("Open", "stack");

// Segment the outside of the FoV on the `blue` image (Otsu)
selectImage("blue");
setAutoThreshold("Otsu dark");
run("Convert to Mask", "method=Otsu background=Dark black");
run("Fill Holes", "stack");
run("Invert", "stack");

// We don't want to measure cells that are touching the circular field of view..
// so we do an OR operation between the outside of the FoV and the cells..
imageCalculator("OR create stack", "subtracted","blue");
selectImage("Result of subtracted");
run("Dilate", "stack");
rename("white blood cells");

// then we measure the `Area` property, with a size and circularity filter
// and we exclude particles touching the border of the image
run("Set Measurements...", "area redirect=None decimal=3");
run("Analyze Particles...", "size=1500-Infinity circularity=0.10-1.00 show=[Overlay Masks] exclude summarize stack");
