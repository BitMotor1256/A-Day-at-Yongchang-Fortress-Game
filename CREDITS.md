# 素材来源

## 程序与引擎
- 引擎：Dora SSR
- 游戏逻辑、界面、动效：本项目自行编写

## 音频

### 音效（程序合成 · Dora SSR 内置音频生成器）

全部音效由 Dora SSR 内置音频生成器按乐谱合成（`Script/GenAllSfx.ts`、`GenExtraSfx.ts`、`GenLv5Sfx.ts`），
输出 44100 Hz / 单声道 / 16 bit WAV，**无第三方素材**。

| 文件 | 用途 |
|---|---|
| `sfx1_place.wav` | 一关 · 拿起砖块 |
| `sfx1_turn.wav` | 一关 · 旋转 |
| `sfx1_fit.wav` | 一关 · 放入成功 |
| `sfx1_miss.wav` | 一关 · 放入错误 |
| `sfx3_water.wav` | 三关 · 水灌进田口 |
| `sfx3_dry.wav` | 三关 · 水头撞岸 |
| `sfx3_up1.wav` / `sfx3_up2.wav` / `sfx3_up3.wav` | 三关 · 升一档 / 二档 / 三档 |
| `sfx4_report.wav` | 四关 · 点亮烽火台 |
| `sfx4_cannon.wav` | 四关 · 撞上障碍 |
| `sfx4_pickup.wav` | 四关 · 拾取道具 |
| `sfx5_arrow.wav` | 五关 · 射箭（`GenLv5Sfx.ts` 生成后裁掉尾部静音至 0.30 s） |
| `sfx5_pickup.wav` | 五关 · 拾取道具 |

### 音效（程序合成 · 结算与二关）
| 文件 | 用途 | 说明 |
|---|---|---|
| `sfx_win.wav` | 结算 · 成功 | 程序按乐谱合成 |
| `sfx_lose.wav` | 结算 · 失败 | 程序按乐谱合成 |
| `lv2_thud1.wav` | 二关 · 第一轨 | 程序合成 |
| `lv2_thud2.wav` | 二关 · 第二轨 | 程序合成 |
| `lv2_thud3.wav` | 二关 · 第三轨 | 程序合成 |
| `lv2_miss.wav` | 二关 · 空敲 | 程序合成 |

### 音乐
| 文件 | 用在哪 | 来源 |
|---|---|---|
| `bgm_menu.ogg` | 主界面 / 关前 / 关后 / 尾声 | meowa.ai 生成（Breezy Jiangnan Bamboo Realm）|
| `lv1_music.ogg` | 第一关 · 砌墙 | meowa.ai 生成（Mist Over Jade Mountains）|
| `lv2_bgm.ogg` | 第二关 · 砻糠计 | Dora SSR 内置生成器合成 |
| `lv3_music.ogg` | 第三关 · 引流 | meowa.ai 生成（Pastoral Village Breeze）|
| `lv4_music.ogg` | 第四关 · 敌台 | meowa.ai 生成（Pixel Adventure 8-Bit Quest）|
| `lv5_music.ogg` | 第五关 · 瓮城 | meowa.ai 生成（Ignition Strike Battle Theme）|

> 四首关卡曲均为 AI 生成，已在《AI 使用与素材声明》中申报。

## 美术

### 人物立绘
王梓立绘与全部表情（`face_*.png`、`wangzi_*.png` 等）——**AI 生成**，经人工调整与统一处理。

### 场景与界面
关卡场景、城墙上色、纸纹、印章、框线、标尺等界面元素——**本项目自行绘制**。

做法：先用 HTML / CSS / SVG 把画面按坐标画出来（1280×804 逻辑画布），再用无头浏览器按 2 倍分辨率截图烘焙成位图，最后在引擎里当普通贴图使用。

这样做的原因：引擎没有 clip、渐变、圆弧等绘图能力，逐块拼顶点会到几百个节点、边缘还永远差半像素；烘焙成 2 倍图后，尺寸填逻辑值即为超采样，边缘干净。

所有源文件与烘焙脚本保留在 `03-界面与版式/` 与 `Image/` 目录下，可复现。

## 字体
- 思源宋体 Source Han Serif SC（SIL Open Font License 1.1）
