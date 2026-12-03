// #3 Macro script to resize images in batch

// Ask the user for an input folder of images
input = getDirectory("Choose folder with images (input)");

// Ask the user for an output folder
output = getDirectory("Choose folder where to save the results");

// Get a list of files in the input folder
fileList = getFileList(input);

// Loop over the files
for (i=0; i < fileList.length; i++) {
    // Open the image file
    file = fileList[i];
    open(input + file);

    // Resize (downscale with interpolation)
    run("Scale...", "x=0.5 y=0.5 interpolation=Bilinear average create");

    // Create a file path for the resized image + save it
    stem = File.getNameWithoutExtension(file);
    saveAs("PNG", output + stem + ".png");
    
    // Close all windows
    close("*");
};

// Make a sound
beep();