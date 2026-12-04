// z-projection.ijm
// Maximum intensity Z projection of a stack.
// Args (pipe separated): inputPath|outPath
// Output: TIFF saved at outPath. Prints: DONE
args = split(getArgument(), "|");
inp = args[0];
outp = args[1];

open(inp);
run("Z Project...", "projection=[Max Intensity]");
saveAs("Tiff", outp);
print("DONE");
