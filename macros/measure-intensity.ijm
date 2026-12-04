// measure-intensity.ijm
// Report area and intensity statistics for every channel of an image.
// Args (pipe separated): inputPath|outDir
// Output: <outDir>/intensity-results.csv with one row per channel.
// Prints: CHANNELS=<n>
setBatchMode(true);
args = split(getArgument(), "|");
inp = args[0];
outdir = args[1];

open(inp);
title = getTitle();
getDimensions(w, h, c, s, f);
print("CHANNELS=" + c);
run("Clear Results");
if (c > 1) {
  run("Split Channels");
  for (i = 1; i <= c; i++) {
    selectWindow("C" + i + "-" + title);
    run("Set Measurements...", "area mean min max integrated redirect=None decimal=2");
    run("Measure");
  }
} else {
  run("Set Measurements...", "area mean min max integrated redirect=None decimal=2");
  run("Measure");
}
saveAs("Results", outdir + "/intensity-results.csv");
print("DONE");
