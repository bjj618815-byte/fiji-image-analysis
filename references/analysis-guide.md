# 显微图像分析指南（Fiji/ImageJ 无头路线）

参数选错，结果就错。本指南记录选参数的依据和本机验证过的事实，动手前先读。

## 极性（最容易错的一步）

- 荧光图：目标通常是亮的、背景是黑的。用 `setAutoThreshold("Otsu dark")` 加 `setOption("BlackBackground", true)`，再 Convert to Mask。
- 明场或扫描图：目标常是暗的、背景是亮的。用不带 dark 的阈值，加 `setOption("BlackBackground", false)`。
- 判错极性的典型症状：整幅图被算成一个巨大粒子，或计数为 0。本机首测 blobs.gif 就栽在这里：该图是亮底暗斑，用了 dark 极性后只数出 1 个面积 42781 的"粒子"，改对极性后数出 66 个。

## 阈值方法

- Otsu：默认首选，适合双峰直方图（荧光明场都常见）。
- 信号弱、背景不均时先做背景扣除（Subtract Background，rolling ball 半径取目标直径的 2 至 3 倍）再阈值，别直接硬调阈值凑数。
- 同一批图必须用同一方法和参数，换方法要在报告里写明。

## 分离粘连目标

- 二值化后跑 Watershed 可以切开轻微粘连的圆形目标；重度重叠切不开，报告里要注明可能少计。
- 计数前跑 Fill Holes，避免空心目标被拆成多个。

## 尺寸范围

- 先量 3 至 5 个典型目标的面积，再定 min 和 max，min 取典型值的三分之一左右，max 取 3 倍左右。
- HeLa 示例图（672×512）细胞核面积约数千像素量级，验证时用 500 至 20000。

## 通道识别（不能靠编号猜）

- 拆通道后逐个看图确认内容再分析。HeLa 示例图实测：C1 是红色点状信号，C2 是绿色线粒体网状信号，C3 才是蓝色 DAPI 细胞核。编号顺序和颜色不是想当然的对应关系。
- 每个通道先跑 measure-intensity.ijm 看均值，再看图，双重确认。

## 标定与标尺

- 面积和长度要换成物理单位，必须先知道像素尺寸（显微镜标定值，单位 µm/px）。不知道就只报像素值并注明未标定，绝不编一个标定值。
- 加标尺用 add-scale-bar.ijm，标尺长度取整（5、10、20、50 µm）。

## 本机验证记录（2026-12-04）

- 环境：Fiji（ImageJ 2.18.0 / 1.54p），`~/workspace/fiji-lab/Fiji/fiji-linux-x64 --headless -macro` 可跑通，单次宏运行约 15 秒。
- blobs.gif（256×254）：Otsu、亮底极性、Watershed、尺寸 10 起，数出 66 个粒子，结果表 66 行。
- hela-cells.tif（672×512，3 通道）：C3 通道数细胞核，肉眼可见 4 个大细胞核（左下角另有一个小碎片，被最小尺寸过滤）。关掉 Watershed 后宏数出正好 4 个，面积 10249 至 12912 px²，标注图与原图逐个对得上，验收通过。
- 宏语言注意：版本函数是 `getVersion()`，没有 `IJ.getVersion()`；launcher 会忽略 `--console` 参数，无头运行不需要它。

## 无头模式的四个坑（全部实测踩过）

- ROI Manager 在无头模式下建不了图形窗口，宏开头必须 `setBatchMode(true)` 走批处理 ROI 管理器。
- Analyze Particles 带 `add` 参数在批处理模式下会把结果表弄坏（实测计数从 6 变 1），无头宏不要用 add 出标注图，改用 `show=[Count Masks]` 再套 glasbey 查色表存 PNG。
- 圆度过滤（circularity）要先在 Set Measurements 里勾上 shape 才会正确生效，没勾时实测 6 个目标只放行 1 个。
- 图像自带标定时（如 HeLa 图 0.05149 µm/px），Analyze Particles 的 size 按物理单位解释，和像素口径完全对不上。宏里先 `Set Scale distance=1 known=1 unit=pixel` 把尺寸口径统一成像素，并在报告里注明未做物理换算。
- Watershed 会把带腰身的单个椭圆核从中间切开（HeLa 实测 4 个核被切成 6 个），目标本来就分开时关掉它，count-nuclei.ijm 已做成开关参数。
