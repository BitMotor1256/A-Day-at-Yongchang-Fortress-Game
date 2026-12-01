<a href="https://2026gamejam.osgame.org/"><img src="https://atompie.osgame.org/api/v1/promotions/9/revisions/14/image?file_id=2963" alt="2026 开源游戏开发大赛" width="100%" /></a>

# 永昌堡一日游 / A Day at Yongchang Fortress

![引擎与版本](https://img.shields.io/badge/Engine-Dora%20SSR%201.10.2-526D82?style=for-the-badge)
[![代码许可 AGPL-3.0-only](https://img.shields.io/badge/License-AGPL--3.0--only-527A35?style=for-the-badge)](LICENSE)
[![原创资产 CC BY 4.0](https://img.shields.io/badge/Assets-CC%20BY%204.0-647B36?style=for-the-badge)](https://creativecommons.org/licenses/by/4.0/)

## 游戏介绍

温州龙湾的永昌堡建于明嘉靖三十八年（1559），是少见的**民间自筹修建**的抗倭城堡——不是官府修的，是王氏一族卖田凑钱、自己出工垒起来的。城墙、瓮城、敌台至今仍在。

玩家跟着讲解员**王梓**在城堡里走一圈，用**五款玩法完全不同的小游戏**体验这座城是怎么守住的：把砖嵌进滚动的城墙缺口、跟着鼓点敲砻让城外的倭寇听不出虚实、引水把八块田一畦一畦浇透、一路点亮十二座烽火台、最后在瓮城三面合围中守箭。

每关都是「关前对话 → 玩法 → 结算 → 关后对话」。对话里王梓讲这一段的历史，玩法结束后她接着讲你刚才做的事在真实历史里对应什么，并配有城墙尺寸、垛口、水门与闸、烽数等级、瓮城构造等科普页。

本届赛题为「守望」，本作把「守」拆成五件可以上手的事，让玩家在操作里理解一座城为什么能守住。

## 操作说明

1. **启动方式（Windows 10 / 11）**：安装 [Dora SSR](https://github.com/IppClub/Dora-SSR) 引擎并启动，把本仓库整个文件夹放入 `%APPDATA%\IppClub\DoraSSR\`，在引擎项目列表中双击 `ADayAtYongchangFortress` 进入标题页；也可在命令行执行 `Dora cli run -p <项目路径>`。进入标题页后点「入城」开始。
2. **退出方式**：关卡内按 `Esc` 退出当前关卡回到对话页；标题页点「退出」关闭游戏；也可直接关闭引擎窗口。

| 动作 | 按键、按钮或手势 |
| --- | --- |
| 推进对话 / 跳过整段 | 鼠标左键点击画面 / `P` 键 |
| 第一关 · 砌墙：选砖 | 点击底部手牌中的砖块 |
| 第一关 · 砌墙：旋转 | `R` 键 |
| 第一关 · 砌墙：放入 | 点击墙上的缺口 |
| 第二关 · 砻糠计：敲击三台砻 | `D`（左）/ `F`（中）/ `J`（右） |
| 第三关 · 引流：改变水头方向 | 方向键 `↑` `↓` `←` `→` |
| 第四关 · 敌台：移动 / 跳跃 | `A` `D` 左右移动，`空格` 跳跃（短按跳得低） |
| 第五关 · 瓮城：瞄准 / 射箭 | 鼠标移动瞄准，点击射箭 |
| 通用 | 鼠标点击所有界面按钮（入城 / 继续 / 重来 / 返回主菜单） |

## 开源协议

| 范围 | 适用许可 | 署名 |
| --- | --- | --- |
| 项目原创代码 | [GNU Affero General Public License v3.0 only](LICENSE)（AGPL-3.0-only，英文原版全文） | 分发或修改时保留版权声明与许可全文；若修改后通过网络提供服务，须同样以 AGPL-3.0 开放源码 |
| 团队原创非代码资产 | [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/)（全文见 [`LICENSES/CC-BY-4.0.txt`](LICENSES/CC-BY-4.0.txt)） | 署名「永昌堡一日游 / BitMotor」，并注明是否做过修改 |

「团队原创非代码资产」包括 `Image/` 下的场景图、界面元素、烘焙文字图、纸纹与印章等全部自制美术资源。

## 第三方素材与组件

- **第三方素材使用比例**：**0%**。

  全部视听资产均为自制或 AI 生成：自制场景与界面 162 件、自制音效 20 条（程序合成）、AI 立绘 8 张、音乐 6 首。**未直接引入任何第三方素材**，因此不涉及外部授权条款。

- **赛前已有内容**：无。全部代码、玩法与美术均在 2026 年 11 月 21 日赛题公布后创作；赛前仅有美术风格探索稿，未进入最终工程。

| 素材或组件 | 作者与来源链接 | 许可证或授权依据 | 使用位置及修改 |
| --- | --- | --- | --- |
| 思源宋体 Source Han Serif SC（Regular / Medium / SemiBold） | Adobe / Google，[Source Han Serif](https://github.com/adobe-fonts/source-han-serif) | SIL Open Font License 1.1，全文见 [`LICENSES/SourceHanSerif-OFL-1.1.txt`](LICENSES/SourceHanSerif-OFL-1.1.txt) | 全部界面与对话正文 |
| 更纱黑体 Sarasa Mono SC | Renzhi Li (Belleve Invis)，[Sarasa Gothic](https://github.com/be5invis/Sarasa-Gothic) | SIL Open Font License 1.1，全文见 [`LICENSES/OFL-1.1-Sarasa-Gothic.txt`](LICENSES/OFL-1.1-Sarasa-Gothic.txt) | **Dora SSR 引擎内置默认字体**，未显式指定但因引擎默认加载 |
| 游戏引擎 Dora SSR 1.10.2 | [IppClub / Dora-SSR](https://github.com/IppClub/Dora-SSR) | Apache-2.0 | 运行时与引擎内置资源 |
| Dora SSR 内置音频生成器 | 随引擎提供（同上） | Apache-2.0 | 合成全部音效与第二关音乐；属工具，不引入外部素材 |

> 逐文件完整清单见 [`CREDITS.md`](CREDITS.md)。音效由 `Script/GenAllSfx.ts` 等脚本按乐谱合成（44100 Hz / 单声道 / 16 bit），可复现。

## AIGC 声明

本作在**美术与音乐**环节使用了生成式 AI；程序、玩法设计、数值、文案与界面版式全部由人完成。

| 工具或模型 | 生成或辅助的内容 | 人工修改与核对 |
| --- | --- | --- |
| AI 图像生成（人物立绘） | 讲解员王梓的立绘及 8 种表情（挥手中、微笑、大笑、害羞、窘迫、无语、紧张、闭眼） | 逐张裁切、统一构图与白描边、透明底处理、按台词挑选表情；未直接沿用原图构图与配色，均经人工调整 |
| meowa.ai | 关卡背景音乐 4 首（第一 / 三 / 四 / 五关）与菜单音乐 1 首 | 转码 OGG、统一响度、按关卡情绪挑曲与裁剪循环点；未做编曲层面的二次创作 |
| Dora SSR 内置音频生成器 | 第二关背景音乐 1 首（BPM 88 / 128 拍），以及全部 20 条音效（放砖、嵌合、水声、升档、点火、射箭、结算等） | 由 `GenAllSfx.ts` / `GenExtraSfx.ts` / `GenLv5Sfx.ts` 按乐谱合成，人工调整乐器、音高与时长；属引擎合成工具，非生成式模型 |

> 全部历史信息、数值与 89 句台词由人工撰写并对照史料核对，AI 未参与文案生成。
