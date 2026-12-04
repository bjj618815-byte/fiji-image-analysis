// count-nuclei.ijm
// Count bright round objects (typically DAPI nuclei) in one channel of a
// multichannel image. Fluorescence polarity: objects bright, background dark.
// Args (pipe separated): inputPath|channelIndex|minSizePx|maxSizePx|outDir|watershed
// watershed: "yes" splits touching objects but can over-split single oval
// nuclei that have a waist, so use "no" when objects are already separate.
// Outputs: <outDir>/nuclei-results.csv, <outDir>/nuclei-overlay.png
// Prints: NUCLEI_COUNT=<n>
setBatchMode(true);
args = split(getArgument(), "|");
inp = args[0];
ch = parseInt(args[1]);
mn = args[2];
mx = args[3];
outdir = args[4];
ws = "yes";
if (args.length > 5) ws = args[5];

open(inp);
title = getTitle();
getDimensions(w, h, c, s, f);
print("IMAGE=" + title + " " + w + "x" + h + " channels=" + c);
run("Split Channels");
selectWindow("C" + ch + "-" + title);
run("Duplicate...", "title=nuclei-work");
run("Set Scale...", "distance=1 known=1 unit=pixel");
setAutoThreshold("Otsu dark");
setOption("BlackBackground", true);
run("Convert to Mask");
run("Fill Holes");
if (ws == "yes") run("Watershed");
run("Set Measurements...", "area centroid shape display redirect=None decimal=2");
run("Analyze Particles...", "size=" + mn + "-" + mx + " circularity=0.30-1.00 display clear");
count = nResults;
print("NUCLEI_COUNT=" + count);
saveAs("Results", outdir + "/nuclei-results.csv");
run("Analyze Particles...", "size=" + mn + "-" + mx + " circularity=0.30-1.00 show=[Count Masks]");
run("glasbey");
saveAs("PNG", outdir + "/nuclei-overlay.png");
print("DONE");
