// Open the whole folder before running the macro

run("Split Channels");

selectImage("dataset-resized (red)");
close;

selectImage("dataset-resized (blue)");
close;

selectImage("dataset-resized (green)");
rename("green");

run("Z Project...", "projection=[Max Intensity]");
selectImage("MAX_green");

imageCalculator("Subtract create 32-bit stack", "green","MAX_green");
selectImage("Result of green");
rename("subtracted");
run("8-bit");

setThreshold(0, 160);
run("Convert to Mask", "background=Light black");

run("Fill Holes", "stack");
run("Open", "stack");

run("Set Measurements...", "area redirect=None decimal=3");

run("Analyze Particles...", "size=1500-Infinity circularity=0.10-1.00 show=[Overlay Masks] exclude summarize stack");
