// count-particles.ijm
// Count particles in a single-channel image.
// Args (pipe separated):
//   inputPath|thresholdMethod|polarity|minSize|maxSize|outDir
// polarity: "darkbg" when objects are bright on a dark background,
//           "lightbg" when objects are dark on a light background.
// Outputs: <outDir>/particles-results.csv, <outDir>/particles-overlay.png
// Prints: PARTICLE_COUNT=<n>
setBatchMode(true);
args = split(getArgument(), "|");
inp = args[0];
method = args[1];
polarity = args[2];
mn = args[3];
mx = args[4];
outdir = args[5];

open(inp);
title = getTitle();
run("Duplicate...", "title=particles-work");
run("Set Scale...", "distance=1 known=1 unit=pixel");
if (polarity == "darkbg") {
  setAutoThreshold(method + " dark");
  setOption("BlackBackground", true);
} else {
  setAutoThreshold(method);
  setOption("BlackBackground", false);
}
run("Convert to Mask");
run("Watershed");
run("Set Measurements...", "area centroid shape display redirect=None decimal=2");
run("Analyze Particles...", "size=" + mn + "-" + mx + " display clear");
count = nResults;
print("PARTICLE_COUNT=" + count);
saveAs("Results", outdir + "/particles-results.csv");
run("Analyze Particles...", "size=" + mn + "-" + mx + " show=[Count Masks]");
run("glasbey");
saveAs("PNG", outdir + "/particles-overlay.png");
print("DONE");
