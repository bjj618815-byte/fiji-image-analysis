# Fiji Image Analysis

## Environment

- Fiji lives at `~/workspace/fiji-lab/Fiji/` with the launcher `fiji-linux-x64` and its own bundled Java, verified as ImageJ 2.18.0 and 1.54p on 2026-12-04.

- Run every job headless through `~/workspace/custom-skills/fiji-image-analysis/scripts/run-fiji.sh` with an absolute macro path and one argument string, and read the printed log lines as the result source.

- Keep sample images in `~/workspace/fiji-lab/samples/` and job outputs in a per job folder, never inside the Fiji install.

## Propose the analysis before running it

- State the plan before any run that changes an image, naming the target image, the channel, the threshold method, the polarity, the size range, whether watershed splitting is on, the calibration and the output paths.

- Run read only inspections without asking, such as opening an image to report dimensions, channels and per channel mean intensity.

- Work on a duplicate inside the macro and never overwrite the source image, and say so in the plan.

## Run with the macro library

- Pick the closest macro from `~/workspace/custom-skills/fiji-image-analysis/macros/` and pass its arguments in the documented order instead of writing a new macro for a covered task.
  - `count-nuclei.ijm` counts nuclei or other bright round objects in one channel of a multichannel image and saves a results CSV plus a labelled overlay PNG.
  - `count-particles.ijm` counts particles in a single channel image with a chosen threshold and size range.
  - `measure-intensity.ijm` reports area and mean intensity for every channel of an image into one CSV.
  - `add-scale-bar.ijm` bakes a scale bar of a stated physical length into an RGB copy once the pixel size is known.
  - `z-projection.ijm` writes a maximum intensity projection of a stack.

- Read [the analysis guide](references/analysis-guide.md) before choosing a threshold method, a polarity or a size range for a new kind of image.

- Write a new macro only when no library macro covers the task, base it on native ImageJ commands, and save it into the macros folder with its argument order documented in its header comment.

## Verify every result

- Open the overlay PNG and the results CSV after each run and check that the counted objects match what the eye sees, reporting the count from the CSV rather than from memory.

- Flag any count that disagrees with a visual check instead of delivering it, then adjust the threshold, the polarity or the size range and rerun.

- Report the exact parameters beside every number, because a count without its threshold method and size range cannot be reproduced or compared.

## Report in a fixed shape

- Present the report in this order, in Chinese when the user writes in Chinese.
  - 图像, naming the file, its dimensions and its channels.
  - 方法, naming the macro, the channel used, the threshold, the polarity, the size range and the calibration.
  - 结果, giving the headline number and the output file links.
  - 核对, stating what the visual check showed and any object the parameters may have missed or merged.

## Hold the research boundary

- Treat every output as an analysis aid whose parameters a researcher must confirm before it enters a paper, a thesis or a lab record.

- Refuse to tune parameters merely to reach a desired count or significance, and offer a sensitivity check across two parameter sets instead.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.
