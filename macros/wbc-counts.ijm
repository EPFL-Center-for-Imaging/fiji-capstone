// #1 Macro script to segment and count the white blood cells (WBC)

// -------------------------------------------------------------
// Open all of the 15 images as a stack (drag and drop the image folder)
// before running the macro
// -------------------------------------------------------------

// Split RGB color channels
run("Split Channels");

// We'll work on the green channel (close the others)
selectImage("dataset-resized (red)");
close;

selectImage("dataset-resized (blue)");
close;

selectImage("dataset-resized (green)");
rename("green");

// Subtract a max projection to remove the dust on the lens
run("Z Project...", "projection=[Max Intensity]");
selectImage("MAX_green");

imageCalculator("Subtract create 32-bit stack", "green","MAX_green");
selectImage("Result of green");
rename("subtracted");
run("8-bit");

// Threshold the WBC
setThreshold(0, 160);
run("Convert to Mask", "background=Light black");

// Clean up the mask
run("Fill Holes", "stack");
run("Open", "stack");

// Measure the `Area` property, with a size and circularity filter
run("Set Measurements...", "area redirect=None decimal=3");

run("Analyze Particles...", "size=1500-Infinity circularity=0.10-1.00 show=[Overlay Masks] exclude summarize stack");
