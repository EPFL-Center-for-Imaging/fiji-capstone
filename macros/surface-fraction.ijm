// Start with an opened stack...

run("Split Channels");

selectImage("dataset-resized (red)");
close;

selectImage("dataset-resized (blue)");
rename("blue");

selectImage("dataset-resized (green)");
rename("green");

run("Z Project...", "projection=[Max Intensity]");
selectImage("MAX_green");

imageCalculator("Subtract create 32-bit stack", "green","MAX_green");
selectImage("Result of green");
rename("cells");
run("8-bit");

// Blue FoV analysis
selectImage("blue");
rename("field of view");
run("Convert to Mask", "method=Otsu background=Dark black");
run("Fill Holes", "stack");
run("Set Measurements...", "area redirect=None decimal=3");
run("Analyze Particles...", "size=0-Infinity circularity=0.0-1.00 show=[Overlay Masks] summarize stack");

// Back to the subtracted image
selectImage("cells");

setThreshold(0, 220);
run("Convert to Mask", "background=Light black");
run("Fill Holes", "stack");
run("Open", "stack");

run("Set Measurements...", "area redirect=None decimal=3");
run("Analyze Particles...", "summarize stack");
