// add-scale-bar.ijm
// Bake a scale bar into an RGB copy of an image. The source is not modified.
// Args (pipe separated): inputPath|pixelSizeUm|barLengthUm|outPath
// pixelSizeUm: physical size of one pixel, from the microscope calibration.
// Output: PNG saved at outPath. Prints: DONE
args = split(getArgument(), "|");
inp = args[0];
px = parseFloat(args[1]);
bar = parseFloat(args[2]);
outp = args[3];

open(inp);
run("Set Scale...", "distance=1 known=" + px + " unit=um");
run("RGB Color");
run("Scale Bar...", "width=" + bar + " height=8 thickness=0 font=28 color=White background=None location=[Lower Right] horizontal bold overlay");
run("Flatten");
saveAs("PNG", outp);
print("DONE");
