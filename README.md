# fiji-image-analysis

一个让 AI Agent 操作 Fiji/ImageJ 做科研图像分析的 Skill：无头（headless）宏路线，不打开软件界面，命令行直接出结果。

由 [@bobzyyk](https://x.com/bobzyyk) 在真实使用中做出来并实测验收：拿 Fiji 官方示例 HeLa 细胞图，拆通道后在 DAPI 通道数细胞核，数出 **4 个**，与肉眼逐个核对一致。

## 它能做什么

- **数细胞核**：多通道荧光图拆通道，在指定通道阈值分割后计数，输出数据表（面积、圆度、坐标）和彩色标注图
- **数粒子**：单通道图像的颗粒计数，阈值方法和极性可选
- **测荧光强度**：逐通道输出面积、平均强度、积分强度
- **加标尺**：按显微镜标定值把指定长度的标尺烧进图片
- **Z 轴投影**：图层堆栈的最大强度投影

## 为什么走无头路线

同类 Skill 多数走 GUI 桥接（MCP 插件隔空点界面），环境一变就断。本 Skill 只依赖 Fiji 本体的无头宏能力：

```
Fiji/fiji-linux-x64 --headless -macro <宏文件> <参数>
```

装好 Fiji 就能跑，不需要额外插件，不需要图形界面，服务器和沙箱环境同样可用。

## 安装

1. 安装 Fiji（免费开源）：https://fiji.sc ，解压后记住路径
2. 把本仓库放进你的 Agent 技能目录，例如 Muse 的 `~/workspace/custom-skills/fiji-image-analysis/` 或 Codex / Claude Code 的 skills 目录
3. 改 `scripts/run-fiji.sh` 里的 `FIJI` 变量为你本机的 Fiji 启动器路径
4. 对你的 Agent 说：`用 fiji-image-analysis 数一下这张图的细胞核`

## 宏一览

| 宏 | 用途 | 参数（竖线分隔） |
| --- | --- | --- |
| `macros/count-nuclei.ijm` | 指定通道数细胞核 | 输入图\|通道号\|最小面积px\|最大面积px\|输出目录\|watershed开关 |
| `macros/count-particles.ijm` | 单通道数粒子 | 输入图\|阈值方法\|极性\|最小面积\|最大面积\|输出目录 |
| `macros/measure-intensity.ijm` | 逐通道测强度 | 输入图\|输出目录 |
| `macros/add-scale-bar.ijm` | 加标尺 | 输入图\|像素尺寸µm\|标尺长度µm\|输出路径 |
| `macros/z-projection.ijm` | 最大强度投影 | 输入图\|输出路径 |

## 先看指南再跑数

`references/analysis-guide.md` 记录了参数选择的依据和无头模式下实测踩过的四个坑：批处理模式的 ROI 管理、Analyze Particles 的 add 参数会弄坏结果表、圆度过滤要先开 shape 测量、图像自带标定时尺寸口径会被按物理单位解释。数完必须看标注图核对，这条写在 SKILL.md 的流程里。

## 验证记录（2026-12-04）

- 环境：Fiji（ImageJ 2.18.0 / 1.54p），Linux 无头模式
- hela-cells.tif（672×512，3 通道）：C1 红色点状信号、C2 绿色线粒体、C3 蓝色 DAPI 细胞核；C3 计数 4 个，面积 10249 至 12912 px²
- blobs.gif（256×254）：Otsu 阈值、亮底极性，数出 66 个粒子

## License

MIT
