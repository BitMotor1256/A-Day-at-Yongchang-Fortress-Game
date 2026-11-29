// 第四关 · 开始界面（关前卡）
//
// 一比一照 02-可玩原型/lv4-敌台-完整版.html 的 drawIntro()：数值、动效时间轴全部照抄。
//
// 构图（完整版的做法）：**场景在后面**，左侧压一层纸色把文字托干净，文字压在纸上，
// 王梓站在右侧。不是"一张白纸写几行字"。
//
// 坐标系：左上原点、Y 向下（和 HTML 一致），block/img/label 传【顶边】。
import { BlendFunc, BlendOp, Color, DrawNode, KeyName, Label, Node, Rect, Size, Sprite, Vec2 } from 'Dora';
import { H, createSceneFrame } from 'Script/SceneFrame';

const W = 1280;
const S = 'Image/StartUI/';
const FONT_R = 'Font/SourceHanSerifSC-Regular.ttf';
const FONT_B = 'Font/SourceHanSerifSC-SemiBold.ttf';

const C_PAPER = Color(237, 227, 200, 255);
const C_PAPER2 = Color(243, 234, 211, 255);
const C_SANDL = Color(227, 218, 186, 255);
const C_SEAM = Color(168, 159, 127, 255);
const C_INK = Color(36, 73, 70, 255);
const C_DEEP = Color(23, 51, 48, 255);
const C_VERM = Color(163, 59, 42, 255);

/* 版面：HTML 的 PLAY 面板 */
const PX = 112, PY = 86, PW = 1056, PH = 514;
const ART_H = Math.round(PW * 330 / 1040);      // 插画等比
const ROAD_Y = PY + ART_H;

/* 开始按钮 */
const BX = 112, BY = 640, BW = 240, BH = 60;

const clamp01 = (v: number): number => (v < 0 ? 0 : (v > 1 ? 1 : v));
const ease = (v: number): number => { const t = clamp01(v); return t * t * (3 - 2 * t); };
const rgb = (c: Color.Type, a: number): Color.Type => Color(c.r, c.g, c.b, Math.round(clamp01(a) * 255));
const Y = (v: number): number => H - v;

export type Level4StartOpts = {
	onStart: (this: void) => void;
};

export type Level4Start = { destroy: () => void };

export function startLevel4Start(opts: Level4StartOpts): Level4Start {
	const frame = createSceneFrame(0.18);
	const root = frame.inner;

	/* ── 小工具 ── */
	const block = (p: Node.Type, x: number, y: number, w: number, h: number, c: Color.Type, a = 1): Sprite.Type => {
		const s = Sprite(S + 'white.png')!;
		s.size = Size(Math.abs(w), Math.abs(h));
		s.anchor = Vec2(0, 1);
		s.color = c;
		s.opacity = a;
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
		if (ls > 0) { lb.spacing = Math.round(ls * 2); }
		lb.addTo(p);
		return lb;
	};
	const img = (p: Node.Type, f: string, x: number, y: number, w: number, h: number): Sprite.Type => {
		const s = Sprite(f)!;
		s.size = Size(w, h);
		s.anchor = Vec2(0, 1);
		s.position = Vec2(x, Y(y));
		s.addTo(p);
		return s;
	};

	/* ══════════ 1) 纸底 ══════════ */
	img(root, S + 'lv2_paper.png', 0, 0, W, H + 4);

	/* ══════════ 2) 场景：插画 + 接一段走道 ══════════ */
	img(root, S + 'lv4_scene.png', PX, PY, PW, ART_H);
	block(root, PX, ROAD_Y, PW, PY + PH - ROAD_Y, C_SANDL);
	for (let y = ROAD_Y + 30; y < PY + PH; y += 30) {
		block(root, PX, y, PW, 1.4, C_SEAM, 0.45);
	}
	block(root, PX, ROAD_Y, PW, 4, C_INK, 0.92);

	/* ══════════ 3) 左侧纸色洗白（washLeft） ══════════
	   一条实心纸色会把场景切出硬边；用宽度递减的 20 条叠出渐变（画一次，不每帧重画）。 */
	{
		const wash = DrawNode()!;
		wash.addTo(root);
		const X1 = 940, N = 36;
		for (let i = 0; i < N; i++) {
			const k = i / (N - 1);
			const a = 0.96 * (1 - k * k * k);
			const x0 = X1 * i / N;
			wash.drawRect(Rect(x0, 0, X1 / N + 1, H), rgb(C_PAPER, a));
		}
	}

	/* ══════════ 4) 集中线 + 印章 + 横线（画一次） ══════════ */
	const inkDn = DrawNode()!;
	inkDn.addTo(root);
	const drawIntroShapes = (): void => {
		/* 集中线：40 条，从 (250,330) 放射，r 210→360 */
		for (let i = 0; i < 40; i++) {
			const ang = (i / 40) * Math.PI * 2 + 0.31;
			const j = ((i * 37) % 11) / 11;
			const r0 = 210 * (0.86 + 0.30 * j);
			const r1 = 360 * (0.72 + 0.46 * j);
			inkDn.drawSegment(
				Vec2(250 + Math.cos(ang) * r0, Y(330 + Math.sin(ang) * r0)),
				Vec2(250 + Math.cos(ang) * r1, Y(330 + Math.sin(ang) * r1)),
				1.6, rgb(C_INK, 0.10));
		}
		/* 印章「肆」+ 外框 */
		inkDn.drawRect(Rect(112, Y(196 + 38), 38, 38), C_VERM);
		inkDn.drawRect(Rect(112, Y(196 + 3), 38, 3), rgb(C_DEEP, 0.9));
		inkDn.drawRect(Rect(112, Y(231 + 3), 38, 3), rgb(C_DEEP, 0.9));
		inkDn.drawRect(Rect(112, Y(196 + 38), 3, 38), rgb(C_DEEP, 0.9));
		inkDn.drawRect(Rect(147, Y(196 + 38), 3, 38), rgb(C_DEEP, 0.9));
	};
	drawIntroShapes();

	/* 印章字 + 关前 */
	const sealTxt = label(root, FONT_B, 21, C_PAPER2, 131, 224, 0.5, 0);
	sealTxt.text = '肆';
	const sealSub = label(root, FONT_B, 14, rgb(C_INK, 0.55), 162, 225, 0, 4);
	sealSub.text = '关 前';

	/* ══════════ 5) 王梓：滑入站定 ══════════ */
	const WZ_W = 268, WZ_H = Math.round(WZ_W * 900 / 655), WZ_X = 918, WZ_BOT = 706;
	const shadowDn = DrawNode()!;
	shadowDn.addTo(root);
	const wz = img(root, S + 'face_wave.png', WZ_X, WZ_BOT - WZ_H, WZ_W, WZ_H);
	wz.opacity = 0;

	/* ══════════ 6) 文字 ══════════ */
	/* 大字号：按 96 建（Dora 的 Label 上限），再缩放到 82 */
	const titleBase = 96, titleWant = 82;
	/* Label 的几何尺寸上限约 96（再大也只按 96 算），所以先量出真实高度 = 96/2 = 48，再放大到目标 */
	/* 暂时用 base=192、scale=1（实测约 60px，最接近且不压正文）。
	   精确到 82 需要按字号逐个实测——见内存里的测量方法。 */
	const titleScale = 0.71;
	const title = Label(FONT_B + ';' + Math.round(titleBase * 2) + ';true')!;
	title.color = C_INK;
	title.anchor = Vec2(0, 1);
	title.scaleX = titleScale;
	title.scaleY = titleScale;
	title.spacing = Math.round(12 * 2);
	title.position = Vec2(72, Y(320) + titleWant);
	title.text = '敌 台';
	title.opacity = 0;
	title.addTo(root);

	const rule = block(root, 112, 366, 1, 4, C_VERM);

	const line1 = label(root, FONT_B, 22, rgb(C_INK, 0.86), 112, 434, 0, 1.4);
	line1.text = '城墙上凸出来那十二座，是传消息的。';
	line1.opacity = 0;
	const line2 = label(root, FONT_B, 22, rgb(C_INK, 0.86), 112, 474, 0, 1.4);
	line2.text = '白天烧烟，夜里举火，一座接一座。';
	line2.opacity = 0;

	const sep = block(root, 112, 516, 1, 2, rgb(C_INK, 0.32));

	const hint1 = label(root, FONT_B, 14, rgb(C_INK, 0.64), 112, 558, 0, 0.8);
	hint1.text = '空格 / 点击　起跳。按住不放，跳得更高、在空中更久。';
	hint1.opacity = 0;
	const hint2 = label(root, FONT_R, 14, rgb(C_INK, 0.64), 112, 586, 0, 0.5);
	hint2.text = '小石点一下；大石要按住。高箭从头顶过，站着别动。';
	hint2.opacity = 0;

	const foot = label(root, FONT_R, 11, rgb(C_INK, 0.40), 112, 764, 0, 1.2);
	foot.text = '永昌堡 · 嘉靖四十年 · 五月';
	foot.opacity = 0;

	/* ══════════ 7) 开始按钮：投影固定，纸面向右下推 = 按下去 ══════════ */
	const btnShadow = block(root, BX + 8, BY + 8, BW, BH, rgb(C_DEEP, 0.9), 0);
	const btnPaper = block(root, BX, BY, BW, BH, C_PAPER2, 0);
	const btnFace = block(root, BX + 3, BY + 3, BW - 6, BH - 6, rgb(C_VERM, 0.5), 0);
	const btnEdge: Sprite.Type[] = [
		block(root, BX, BY, BW, 3, rgb(C_INK, 0.95), 0),
		block(root, BX, BY + BH - 3, BW, 3, rgb(C_INK, 0.95), 0),
		block(root, BX, BY, 3, BH, rgb(C_INK, 0.95), 0),
		block(root, BX + BW - 3, BY, 3, BH, rgb(C_INK, 0.95), 0),
	];
	const btnTxt = label(root, FONT_B, 21, C_INK, BX + BW / 2, BY + 38, 0.5, 10);
	btnTxt.text = '开 始';
	btnTxt.opacity = 0;
	const btnHint = label(root, FONT_R, 13, rgb(C_INK, 0.52), BX + BW + 26, BY + 37, 0, 1.6);
	btnHint.text = '点任意处 / 空格';
	btnHint.opacity = 0;

	type Part = { n: Node.Type; x: number; y: number };
	const parts: Part[] = [
		{ n: btnPaper, x: BX, y: H - BY },
		{ n: btnFace, x: BX + 3, y: H - (BY + 3) },
		{ n: btnEdge[0]!, x: BX, y: H - BY },
		{ n: btnEdge[1]!, x: BX, y: H - (BY + BH - 3) },
		{ n: btnEdge[2]!, x: BX, y: H - BY },
		{ n: btnEdge[3]!, x: BX + BW - 3, y: H - BY },
		{ n: btnTxt, x: BX + BW / 2, y: H - (BY + 38) + 21 },
	];

	/* ══════════ 8) 每帧：入场时间轴 + 按钮缓动 ══════════ */
	let time = 0;
	let hov = 0, prs = 0, hovered = false, pressT = -1, done = false;
	const tick = (dt: number): boolean => {
		time += dt;
		const at = (t0: number, dur: number): number => ease((time - t0) / dur);

		/* 集中线 0.10 */
		const aL = at(0.10, 0.75);
		inkDn.opacity = aL;

		/* 立绘 0.16：滑入 48px */
		const aWz = at(0.16, 0.72);
		wz.opacity = 0.98 * aWz;
		wz.position = Vec2(WZ_X + (1 - aWz) * 48, Y(WZ_BOT - WZ_H + Math.sin(time * 1.45) * 2.2));
		shadowDn.clear();
		if (aWz > 0) {
			shadowDn.drawEllipse(Vec2(1060 + (1 - aWz) * 48, Y(712)), 96, 13, rgb(C_INK, 0.16 * aWz));
		}

		/* 印章 0.34：由大到小「砸」下来（改尺寸 + 位置，不用容器缩放） */
		const aSeal = at(0.34, 0.28);
		const k = 1 + 0.5 * (1 - aSeal);
		const sw = 38 * k, sh = 38 * k;
		sealTxt.opacity = aSeal;
		sealTxt.scaleX = 0.5 * k;
		sealTxt.scaleY = 0.5 * k;
		sealSub.opacity = aSeal * 0.55;

		/* 标题 0.46 */
		const aTitle = at(0.46, 0.55);
		title.opacity = aTitle;
		title.position = Vec2(72 + (1 - aTitle) * 44, Y(320) + 82);

		/* 朱红横线 0.74 */
		const aRule = at(0.74, 0.42);
		rule.size = Size(Math.max(1, 128 * aRule), 4);
		rule.anchor = Vec2(0, 1);
		rule.position = Vec2(112, Y(366));
		rule.opacity = aRule > 0 ? 1 : 0;

		/* 两句 0.88 / 1.02 */
		const l1 = at(0.88, 0.5);
		line1.opacity = l1;
		line1.position = Vec2(112, Y(434 + (1 - l1) * 12) + 22);
		const l2 = at(1.02, 0.5);
		line2.opacity = l2;
		line2.position = Vec2(112, Y(474 + (1 - l2) * 12) + 22);

		/* 分隔线 1.18 */
		const aSep = at(1.18, 0.42);
		sep.size = Size(Math.max(1, 448 * aSep), 2);
		sep.anchor = Vec2(0, 1);
		sep.position = Vec2(112, Y(516));
		sep.opacity = aSep > 0 ? 1 : 0;

		/* 提示 1.34 */
		const aHint = at(1.34, 0.5);
		hint1.opacity = aHint;
		hint2.opacity = aHint;

		/* 按钮 1.52：悬停 0.14s / 按下 0.08s 缓动 */
		const aBtn = at(1.52, 0.5);
		hov = clamp01(hov + (hovered ? dt / 0.14 : -dt / 0.14));
		prs = clamp01(prs + (pressT >= 0 ? dt / 0.08 : -dt / 0.08));
		const he = hov * hov * (3 - 2 * hov);
		const off = 3 * he + 2 * prs;
		for (const p of parts) { p.n.position = Vec2(p.x + off, p.y - off); }
		btnShadow.opacity = aBtn * 0.9;
		btnPaper.opacity = aBtn;
		btnFace.opacity = aBtn;
		for (const e of btnEdge) { e.opacity = aBtn; }
		btnTxt.color = he > 0.5 ? C_PAPER2 : C_INK;   // 先颜色
		btnTxt.opacity = aBtn;                       // 后透明度，否则被 color 的 alpha 盖掉
		const pulse = 0.5 + 0.5 * Math.sin(time * 2.3);
		const fill = (0.40 + 0.26 * pulse) * (1 - he) + 0.82 * he;
		btnFace.color = C_VERM;
		btnFace.opacity = aBtn * fill;   // Sprite 的 color alpha 不参与混合，用 opacity 才透
		btnHint.opacity = aBtn * 0.9;

		foot.opacity = at(1.75, 0.6);

		/* 按下后留 0.10s，让下沉看得见 */
		if (pressT >= 0) {
			pressT -= dt;
			if (pressT <= 0 && !done) { done = true; opts.onStart(); }
		}
		return false;
	};
	root.schedule(tick);
	/* 建完立刻跑一次 t=0：schedule 的回调要等首次渲染之后才跑，
	   否则第一两帧会把「成品界面」露出来，然后突然跳回透明开始淡入。 */
	tick(0);

	/* ══════════ 9) 输入 ══════════ */
	const inBtn = (x: number, y: number): boolean =>
		x > BX - 10 && x < BX + BW + 10 && y > BY - 10 && y < BY + BH + 10;
	frame.input.onMouseMove((touch): void => {
		hovered = inBtn(touch.location.x, H - touch.location.y);
	});
	frame.input.onTapBegan((touch): void => {
		if (pressT >= 0) { return; }
		if (time < 0.3) { return; }
		/* 点按钮 → 按钮态；点空白 → 直接开始（整页都是入口） */
		if (inBtn(touch.location.x, H - touch.location.y)) { hovered = true; }
		pressT = 0.10;
	});
	frame.input.onTapEnded((): void => { hovered = false; });
	root.onKeyDown((key: KeyName): boolean => {
		if (key === KeyName.Space || key === KeyName.Return) {
			if (time > 0.3 && pressT < 0 && !done) { pressT = 0.10; }
			return true;
		}
		return false;
	});

	print('[Level4Start] 开始界面');
	return {
		destroy: (): void => { root.unschedule(); frame.destroy(); },
	};
}
