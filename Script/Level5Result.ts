// 第五关 · 关后页（结算 / 失败）
//
// 照第二、三关关后页的做法：**不叠在玩法画面上**，而是重画一张场景当背景，
// 再压 16 级纸色渐变把左边托干净。上一版是「玩法画面上盖一层压白」，画面脏、层级乱。
//
// 版式照 02-可玩原型/lv4-敌台-完整版.html 的 drawResult：
//   印章(112,196)+关后 → 标题(106,322) → 拟声印 → 朱红横线(346) → 两句(402/440)
//   → 分隔线(482) → 统计(516+i·25) → 一句(630) → 评级章(560,190) → 按钮(660) → 落款(764)
import { Color, DrawNode, KeyName, Label, Node, Rect, Size, Sprite, Vec2, VGNode } from 'Dora';
import { Audio } from 'Dora';
/* nvg 是内置模块，没有 .lua，只能用裸 require 取 */
type NvgFn = (...args: unknown[]) => void;
type NvgModule = { [k: string]: NvgFn };
declare const require: (m: string) => unknown;
const nvg = require('nvg') as NvgModule;
import { H, createSceneFrame } from 'Script/SceneFrame';

const W = 1280;
const S = 'Image/StartUI/';
const FONT_R = 'Font/SourceHanSerifSC-Regular.ttf';
const FONT_B = 'Font/SourceHanSerifSC-SemiBold.ttf';

const C_PAPER = Color(237, 227, 200, 255);
const C_PAPER2 = Color(243, 234, 211, 255);
const C_SAND = Color(212, 203, 171, 255);
const C_SANDL = Color(227, 218, 186, 255);
const C_SANDD = Color(197, 188, 156, 255);
const C_SEAM = Color(168, 159, 127, 255);
const C_INK = Color(36, 73, 70, 255);
const C_DEEP = Color(23, 51, 48, 255);
const C_VERM = Color(163, 59, 42, 255);
const C_GOLD = Color(176, 138, 66, 255);

const Y = (v: number): number => H - v;
const mixCol = (a: Color.Type, b: Color.Type, t: number): Color.Type => Color(
	Math.round(a.r + (b.r - a.r) * t), Math.round(a.g + (b.g - a.g) * t),
	Math.round(a.b + (b.b - a.b) * t), 255);

export type Level5Result = {
	kills?: number;
	shots?: number;
	waves?: number;
	hpLeft?: number;
	won: boolean;
	secs?: number;
	fires?: number;
	minTorch?: number;
	passed?: number;
	torch?: number;
	failKind?: string;
};

export type Level5ResultOpts = {
	onRetry: (this: void) => void;
	onNext: (this: void) => void;
};

const FAILS: Record<string, { title: string; stamp: string; face: string; accent: Color.Type; l1: string; l2: string; tip: string }> = {
	/* 城墙被啃穿 */
	gate: {
		title: '城　破　了', stamp: '塌', face: 'dizzy', accent: C_VERM,
		l1: '寇贴着墙根啃，一格一格把墙咬穿。',
		l2: '贴墙的那几条要优先清 —— 它们不放箭，只啃墙。',
		tip: '墙根比墙头更急。',
	},
	/* 被敌箭射死 */
	shoot: {
		title: '中　箭　了', stamp: '嗖', face: 'dot', accent: C_DEEP,
		l1: '虫头每隔几秒就会朝弓手打一发。',
		l2: '箭不快，但站在原地不动就会被连着打。',
		tip: '边走边射，别停。',
	},
};

export function startLevel5Result(res: Level5Result, opts: Level5ResultOpts): void {
	Audio.play(res.won ? 'Audio/sfx_win.wav' : 'Audio/sfx_lose.wav');   // 结算：成功 / 失败

	const won = res.won;
	/* 胜利时 failKind 是空串，FAILS[''] 取不到 —— 兜底到 gate，F 永远不为 nil */
	const FK: string = (res.failKind !== undefined && res.failKind !== '') ? res.failKind : 'gate';
	const F = FAILS[FK] !== undefined ? FAILS[FK]! : FAILS['gate']!;
	const frame = createSceneFrame(0.18);
	const root = frame.inner;

	const block = (p: Node.Type, x: number, y: number, w: number, h: number, c: Color.Type, al = 1): Sprite.Type => {
		const s = Sprite(S + 'white.png')!;
		s.size = Size(Math.abs(w), Math.abs(h));
		s.anchor = Vec2(0, 1);
		s.color = c;
		s.opacity = al;
		s.position = Vec2(x, Y(y));
		s.addTo(p);
		return s;
	};
	const img = (p: Node.Type, f: string, x: number, y: number, w: number, h: number): Sprite.Type => {
		const s = Sprite(f)!;
		s.size = Size(w, h);
		s.anchor = Vec2(0, 1);
		s.position = Vec2(x, Y(y));
		s.addTo(p);
		return s;
	};
	const label = (p: Node.Type, font: string, size: number, c: Color.Type, x: number, y: number, ax: number, ls: number): Label.Type => {
		const lb = Label(font + ';' + Math.round(size * 2) + ';true')!;
		lb.color = c;
		lb.anchor = Vec2(ax, 1);
		lb.scaleX = 0.71; lb.scaleY = 0.71;
		lb.position = Vec2(x, Y(y) + size);
		lb.opacity = 0;   // 入场动画接管：见 tick 里的 at()
		if (ls > 0) { lb.spacing = Math.round(ls * 2); }
		lb.addTo(p);
		return lb;
	};

	const layer = Node();
	layer.size = Size(W, H);
	layer.anchor = Vec2(0, 0);
	layer.position = Vec2(0, 0);
	layer.addTo(root);

	/* ══════════ 1) 纸底 ══════════ */
	img(layer, S + 'lv2_paper.png', 0, 0, W, H + 4);

	/* ══════════ 2) 背景：一整片淡纸色的景 ══════════
	   完整版的关后页是**很亮**的：远山、城墙、日头全部压成一档淡彩，
	   几乎和纸色融在一起，只有轮廓。之前我先压夜色再盖灰白渐层，画面就脏了。 */
	const HZ = 470;                       // 视平线
	/* 远景：两道极淡的山 */
	const hillA: Vec2.Type[] = [Vec2(0, Y(HZ + 40))];
	for (let x = 0; x <= W; x += 40) {
		hillA.push(Vec2(x, Y(HZ - 30 - Math.sin(x * 0.004) * 26 - Math.sin(x * 0.011) * 12)));
	}
	hillA.push(Vec2(W, Y(HZ + 40)));
	const hillDn = DrawNode()!;
	hillDn.addTo(layer);
	{
		const vv: [Vec2.Type, Color.Type][] = [];
		for (const v of hillA) { vv.push([v, Color(197, 188, 156, 120)]); }
		hillDn.drawVertices(vv);
	}
	/* 日头 */
	{
		hillDn.drawCircle(Vec2(760, Y(200)), 28, Color(223, 210, 172, 150));
		hillDn.drawRing(Vec2(760, Y(200)), 27, 28.6, Color(36, 73, 70, 40));
	}

	/* 城墙：一条横向的淡砂带 + 极浅的砖缝 */
	const WALL_T = 430, WALL_B = 620;
	block(layer, 0, WALL_T, W, WALL_B - WALL_T, mixCol(C_SANDD, C_PAPER2, 0.78));
	block(layer, 0, WALL_T, W, 2, Color(36, 73, 70, 45));
	for (let y = WALL_T + 40; y < WALL_B; y += 44) {
		block(layer, 0, y, W, 1.2, C_SEAM, 0.10);
	}
	/* 近景台基 */
	block(layer, 0, WALL_B, W, H - WALL_B, mixCol(C_SANDD, C_PAPER, 0.62));
	block(layer, 0, WALL_B - 1.5, W, 3, Color(36, 73, 70, 110));

	/* 台基上的小道具：一只陶罐、一只油瓶（完整版里就摆着这两个） */
	block(layer, 560, WALL_B - 58, 34, 58, mixCol(C_GOLD, C_PAPER2, 0.55));
	block(layer, 552, WALL_B - 66, 50, 10, mixCol(C_GOLD, C_PAPER2, 0.40));
	block(layer, 690, WALL_B - 44, 20, 44, mixCol(C_GOLD, C_PAPER2, 0.42));
	block(layer, 686, WALL_B - 54, 28, 12, mixCol(C_GOLD, C_PAPER2, 0.30));

	/* ══════════ 3) 王梓 ══════════ */
	/* 失败一律「头晕」：撞石、中箭、火尽都是被打懵，不该有别的表情 */
	const faceName = won ? 'laugh' : 'dizzy';
	const face = img(layer, S + 'face_' + faceName + '.png', 880, 400, 240, 320);
	hillDn.drawEllipse(Vec2(1000, Y(718)), 78, 10, Color(23, 51, 48, 38));

	/* ══════════ 4) 集中线 ══════════ */
	const burst = DrawNode()!;
	burst.addTo(layer);
	for (let i = 0; i < 40; i++) {
		const ang = (i / 40) * Math.PI * 2 + 0.31;
		const j = ((i * 37) % 11) / 11;
		const r0 = 210 * (0.86 + 0.30 * j);
		const r1 = 340 * (0.72 + 0.46 * j);
		burst.drawSegment(
			Vec2(250 + Math.cos(ang) * r0, Y(330 + Math.sin(ang) * r0)),
			Vec2(250 + Math.cos(ang) * r1, Y(330 + Math.sin(ang) * r1)),
			0.8, Color(36, 73, 70, 30));
	}

	/* ══════════ 5) 左侧纸色渐层 ══════════
	   **不能用 VGNode**：VGNode 是自带渲染通道的，不受节点顺序约束，
	   画上去会把后面的文字一起盖住（文字看着发灰就是这么来的）。
	   只能用 Sprite 色带按层级叠——30 条足够平。 */
	const WASH_X1 = 900;
	const WASH_N = 30;
	for (let i = 0; i < WASH_N; i++) {
		const k = i / (WASH_N - 1);
		const a = 0.94 * (1 - k * k);            // 前段几乎不降，后段快速收掉
		block(layer, WASH_X1 * i / WASH_N, 0, WASH_X1 / WASH_N + 1, H, C_PAPER, a);
	}

	/* ══════════ 6) 文字区（入场靠 opacity，逐个错开） ══════════ */
	const sealBox = block(layer, 112, 196, 38, 38, C_VERM);
	const sealEdge = [
		block(layer, 112, 196, 38, 3, C_DEEP, 0.9),
		block(layer, 112, 231, 38, 3, C_DEEP, 0.9),
		block(layer, 112, 196, 3, 38, C_DEEP, 0.9),
		block(layer, 147, 196, 3, 38, C_DEEP, 0.9),
	];
	const sealTxt = label(layer, FONT_B, 21, C_PAPER2, 131, 224, 0.5, 0);
	sealTxt.text = won ? '胜' : '败';
	const sealSub = label(layer, FONT_B, 14, Color(36, 73, 70, 140), 162, 225, 0, 4);
	sealSub.text = '关 后';

	const title = label(layer, FONT_B, 88, won ? C_INK : F.accent, 82, 344, 0, 6);
	title.text = won ? '守　住　了' : F.title;

	/* 拟声印的框：描边，不是实心——实心朱红会把同色的朱红字盖死 */
	const boxDn = DrawNode()!;
	boxDn.addTo(layer);
	const fxStamp = label(layer, FONT_B, 34, C_VERM, 0, 0, 0.5, 1);
	fxStamp.text = F.stamp;
	fxStamp.angle = -6;

	const rule = block(layer, 112, 358, 1, 6, C_VERM);

	const l1 = label(layer, FONT_B, 22, Color(36, 73, 70, 224), 106, 424, 0, 1.2);
	l1.text = won ? '三队寇，全填在这座瓮城里了。' : F.l1;
	const l2 = label(layer, FONT_B, 22, Color(36, 73, 70, 224), 106, 462, 0, 1.2);
	l2.text = won ? '墙还立着，门还没破。' : F.l2;

	const sep = block(layer, 112, 482, 1, 2, Color(36, 73, 70, 110));

	const rowsK = won ? ['清掉的寇', '射出的箭', '守到的队'] : ['清掉的寇', '射出的箭', '丢的墙格'];
	const K = res.kills !== undefined ? res.kills : (res.fires ?? 0);
	const S2 = res.shots !== undefined ? res.shots : (res.passed ?? 0);
	const W2 = res.waves !== undefined ? res.waves : 1;
	const HP2 = res.hpLeft !== undefined ? res.hpLeft : 5;
	const rowsV = won
		? [K + ' 人', S2 + ' 支', W2 + ' / 3 队']
		: [K + ' 人', S2 + ' 支', (5 - HP2) + ' 格'];
	const statK: Label.Type[] = [];
	const statV: Label.Type[] = [];
	for (let i = 0; i < rowsK.length; i++) {
		statK.push(label(layer, FONT_R, 15, Color(36, 73, 70, 150), 112, 530 + i * 26, 0, 1.2));
		statV.push(label(layer, FONT_B, 16, C_INK, 300, 530 + i * 26, 1, 0.8));
		statK[i]!.text = rowsK[i]!;
		statV[i]!.text = rowsV[i]!;
	}

	const tip = label(layer, FONT_B, 17, Color(36, 73, 70, 205), 112, 646, 0, 1.2);
	tip.text = won ? '墙在，城就在。' : F.tip;

	const grade = label(layer, FONT_B, 26, C_VERM, 560, 220, 0.5, 0);
	grade.text = !won ? '丙' : ((res.fires ?? 0) >= 9 ? '甲' : ((res.fires ?? 0) >= 8 ? '乙' : '丙'));
	const gradeSub = label(layer, FONT_R, 10, Color(36, 73, 70, 115), 560, 264, 0.5, 2);
	gradeSub.text = '本次评级';

	/* 按钮 */
	const BW1 = won ? 200 : 260, BW2 = 260;
	const b1Shadow = block(layer, 112 + 9, 660 + 9, BW1, 60, C_DEEP, 0.85);
	const b1Paper = block(layer, 112, 660, BW1, 60, C_PAPER2);
	const b1Edge = [
		block(layer, 112, 660, BW1, 3, C_DEEP), block(layer, 112, 717, BW1, 3, C_DEEP),
		block(layer, 112, 660, 3, 60, C_DEEP), block(layer, 112 + BW1 - 3, 660, 3, 60, C_DEEP),
	];
	const b1Txt = label(layer, FONT_B, 20, C_DEEP, 112 + BW1 / 2, 694, 0.5, 2);
	b1Txt.text = won ? '好' : '再来一次';

	const b2Shadow = block(layer, 340 + 9, 660 + 9, BW2, 60, C_DEEP, 0.85);
	const b2Paper = block(layer, 340, 660, BW2, 60, C_PAPER2);
	const b2Edge = [
		block(layer, 340, 660, BW2, 3, C_DEEP), block(layer, 340, 717, BW2, 3, C_DEEP),
		block(layer, 340, 660, 3, 60, C_DEEP), block(layer, 340 + BW2 - 3, 660, 3, 60, C_DEEP),
	];
	const b2Txt = label(layer, FONT_B, 20, C_DEEP, 340 + BW2 / 2, 694, 0.5, 2);
	b2Txt.text = '重打一遍';
	if (!won) { b2Shadow.visible = false; b2Paper.visible = false; for (const e of b2Edge) { e.visible = false; } b2Txt.visible = false; }

	const foot = label(layer, FONT_R, 12, Color(36, 73, 70, 105), 112, 764, 0, 1.2);
	foot.text = '永昌堡 · 嘉靖四十年 · 五月';

	/* ══════════ 7) 入场时间轴 ══════════ */
	let time = 0;
	let hov1 = 0, hov2 = 0, prs1 = 0, prs2 = 0, hovered = 0, pressT = -1;
	let pressedBtn = 0;   // 按下那一刻记下按的是哪只（松手后 hovered 会被清 0）
	const at = (t0: number, dur: number): number => {
		const v = (time - t0) / dur;
		return v <= 0 ? 0 : (v >= 1 ? 1 : v * v * (3 - 2 * v));
	};

	const tick = (dt: number): boolean => {
		time += dt;

		const aSeal = at(0.30, 0.28);
		const ks = 1 + 0.9 * (1 - aSeal);
		sealBox.opacity = aSeal;
		sealBox.size = Size(38 * ks, 38 * ks);
		sealBox.anchor = Vec2(0, 1);
		sealBox.position = Vec2(131 - 19 * ks, Y(215 - 19 * ks));
		for (let i = 0; i < 4; i++) { sealEdge[i]!.opacity = aSeal * 0.9; }
		sealTxt.opacity = aSeal;
		sealSub.opacity = aSeal * 0.55;

		const aTitle = at(0.44, 0.55);
		title.opacity = aTitle;
		title.position = Vec2(82 + (1 - aTitle) * 44, Y(330) + 88);

		boxDn.clear();
		const st = time - 0.62;
		if (!won && st > 0) {
			const bx = 106 + 372 + 46;
			const ao = Math.min(1, st * 4);
			fxStamp.visible = true;
			fxStamp.position = Vec2(bx - 26, Y(338));
			fxStamp.opacity = ao;
		} else {
			fxStamp.visible = false;
		}

		const aRule = at(0.72, 0.42);
		rule.size = Size(Math.max(1, 128 * aRule), 4);
		rule.anchor = Vec2(0, 1);
		rule.position = Vec2(112, Y(358));
		rule.opacity = aRule > 0 ? 1 : 0;

		const a1 = at(0.84, 0.5);
		l1.opacity = a1;
		l1.position = Vec2(106, Y(402 + (1 - a1) * 12) + 22);
		const a2 = at(0.98, 0.5);
		l2.opacity = a2;
		l2.position = Vec2(106, Y(440 + (1 - a2) * 12) + 22);

		const aSep = at(1.08, 0.42);
		sep.size = Size(Math.max(1, 448 * aSep), 2);
		sep.anchor = Vec2(0, 1);
		sep.position = Vec2(112, Y(482));
		sep.opacity = aSep > 0 ? 1 : 0;

		for (let i = 0; i < statK.length; i++) {
			const a = at(1.08 + i * 0.10, 0.42);
			statK[i]!.opacity = a;
			statV[i]!.opacity = a;
			statK[i]!.position = Vec2(112, Y(516 + i * 26 + (1 - a) * 8) + 15);
			statV[i]!.position = Vec2(300, Y(516 + i * 26 + (1 - a) * 8) + 16);
		}

		tip.opacity = at(1.30, 0.5);

		const aG = at(1.46, 0.26);
		grade.opacity = aG;
		if (aG > 0) {
			boxDn.drawSegment(Vec2(538, Y(190)), Vec2(582, Y(190)), 1.3, Color(163, 59, 42, Math.round(aG * 235)));
			boxDn.drawSegment(Vec2(538, Y(234)), Vec2(582, Y(234)), 1.3, Color(163, 59, 42, Math.round(aG * 235)));
			boxDn.drawSegment(Vec2(538, Y(190)), Vec2(538, Y(234)), 1.3, Color(163, 59, 42, Math.round(aG * 235)));
			boxDn.drawSegment(Vec2(582, Y(190)), Vec2(582, Y(234)), 1.3, Color(163, 59, 42, Math.round(aG * 235)));
		}
		gradeSub.opacity = at(1.52, 0.4);

		/* 按钮：两只各算各的悬停/按下，否则动一个另一个也跟着动 */
		const aBtn = at(1.72, 0.5);
		hov1 = Math.max(0, Math.min(1, hov1 + (hovered === 1 ? dt / 0.14 : -dt / 0.14)));
		hov2 = Math.max(0, Math.min(1, hov2 + (hovered === 2 ? dt / 0.14 : -dt / 0.14)));
		prs1 = Math.max(0, Math.min(1, prs1 + (pressT >= 0 && hovered === 1 ? dt / 0.08 : -dt / 0.08)));
		prs2 = Math.max(0, Math.min(1, prs2 + (pressT >= 0 && hovered === 2 ? dt / 0.08 : -dt / 0.08)));
		const he1 = hov1 * hov1 * (3 - 2 * hov1);
		const he2 = hov2 * hov2 * (3 - 2 * hov2);
		const off1 = 3 * he1 + 2 * prs1;
		const off2 = 3 * he2 + 2 * prs2;

		b1Paper.position = Vec2(112 + off1, Y(660 + off1));
		b1Edge[0]!.position = Vec2(112 + off1, Y(660 + off1));
		b1Edge[1]!.position = Vec2(112 + off1, Y(717 + off1));
		b1Edge[2]!.position = Vec2(112 + off1, Y(660 + off1));
		b1Edge[3]!.position = Vec2(112 + BW1 - 3 + off1, Y(660 + off1));
		b1Txt.position = Vec2(112 + BW1 / 2 + off1, Y(694 + off1) + 20);
		b1Paper.color = mixCol(C_PAPER2, Color(214, 202, 172, 255), he1 * 0.55 + prs1 * 0.35);
		b1Shadow.opacity = aBtn * 0.85;
		b1Paper.opacity = aBtn;
		for (const e of b1Edge) { e.opacity = aBtn; }
		b1Txt.opacity = aBtn;

		b2Shadow.visible = won;
		b2Paper.visible = won;
		b2Txt.visible = won;
		for (const e of b2Edge) { e.visible = won; }
		if (won) {
			b2Paper.position = Vec2(340 + off2, Y(660 + off2));
			b2Edge[0]!.position = Vec2(340 + off2, Y(660 + off2));
			b2Edge[1]!.position = Vec2(340 + off2, Y(717 + off2));
			b2Edge[2]!.position = Vec2(340 + off2, Y(660 + off2));
			b2Edge[3]!.position = Vec2(340 + BW2 - 3 + off2, Y(660 + off2));
			b2Txt.position = Vec2(340 + BW2 / 2 + off2, Y(694 + off2) + 20);
			b2Paper.color = mixCol(C_PAPER2, Color(214, 202, 172, 255), he2 * 0.55 + prs2 * 0.35);
			/* 投影的透明度要和按钮一起入场，之前漏了这条 → 影子凭空出现 */
			b2Shadow.opacity = aBtn * 0.85;
			b2Paper.opacity = aBtn;
			b2Txt.opacity = aBtn;
			for (const e of b2Edge) { e.opacity = aBtn; }
		}

		face.opacity = at(0.18, 0.72);
		face.position = Vec2(856, Y(348 + (1 - at(0.18, 0.72)) * 30));
		foot.opacity = at(1.95, 0.6);

		if (pressT >= 0) {
			pressT -= dt;
			if (pressT <= 0) {
				pressT = -999;
				/* 胜利页：左键「好」= 离开，右键「再跑一次」= 重开。之前判定写反了 */
				// 左键：胜利是「好」→离开，失败是「再来一次」→重开；右键「重打一遍」→重开
				const goNext = pressedBtn === 1 && won;
				close((): void => { if (goNext) { opts.onNext(); } else { opts.onRetry(); } });
			}
		}
		return false;
	};
	root.schedule(tick);
	/* 建完立刻跑一次 t=0：schedule 的回调要等首次渲染之后才跑，
	   否则第一两帧会把「成品界面」露出来，然后突然跳回透明开始淡入。 */
	tick(0);

	/* ══════════ 8) 输入 ══════════ */
	const inRect = (x: number, y: number, rx: number, ry: number, rw: number, rh: number): boolean =>
		x > rx - 8 && x < rx + rw + 8 && y > ry - 8 && y < ry + rh + 8;
	frame.input.onMouseMove((touch): void => {
		const x = touch.location.x, y = H - touch.location.y;
		if (inRect(x, y, 112, 660, BW1, 60)) { hovered = 1; return; }
		if (won && inRect(x, y, 340, 660, BW2, 60)) { hovered = 2; return; }
		hovered = 0;
	});
	frame.input.onTapBegan((touch): void => {
		if (pressT >= 0) { return; }
		const x = touch.location.x, y = H - touch.location.y;
		if (inRect(x, y, 112, 660, BW1, 60)) { pressT = 0.10; hovered = 1; pressedBtn = 1; return; }
		if (won && inRect(x, y, 340, 660, BW2, 60)) { pressT = 0.10; hovered = 2; pressedBtn = 2; }
	});
	frame.input.onTapEnded((): void => { hovered = 0; });
	const close = (fn: () => void): void => {
		root.unschedule();
		frame.destroy();
		fn();
	};
	root.onKeyDown((key: KeyName): boolean => {
		if (key === KeyName.Space || key === KeyName.Return) {
			if (pressT < 0) { pressT = 0.10; hovered = 0; pressedBtn = 1; }   // 键盘等同点左键
			return true;
		}
		return false;
	});

	print('[Level5Result] ' + (won ? '通关' : '失败'));

}
