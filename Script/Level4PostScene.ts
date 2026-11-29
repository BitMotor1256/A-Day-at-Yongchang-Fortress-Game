// 第四关 · 关后页（照 03-界面与版式/第四关-关后页.html）
//
// 一页纸卡：页眉 → 夜景（十二座全亮）→ 分句标注 → 对白条 → 立绘。
// 场景是静态矢量图，画在 onRender 的 nvg 里（y 向上，所以统一过 Y()）。
// 标注和对白用 DrawNode + Label 叠在上面（层级在画布之后，盖得住）。
import { Color, DrawNode, KeyName, Label, Node, Rect, Size, Sprite, Vec2 } from 'Dora';
import { H, createSceneFrame } from 'Script/SceneFrame';

type NvgFn = (...args: unknown[]) => void;
type NvgModule = { [k: string]: NvgFn };
declare const require: (m: string) => unknown;
const nvg = require('nvg') as NvgModule;

const W = 1280;
const S = 'Image/StartUI/';
const FONT_R = 'Font/SourceHanSerifSC-Regular.ttf';
const FONT_B = 'Font/SourceHanSerifSC-SemiBold.ttf';

/* 色 */
const C_PAPER = Color(233, 223, 196, 255);
const C_CARD = Color(252, 247, 232, 255);
const C_INK = Color(36, 73, 70, 255);
const C_INK2 = Color(76, 99, 87, 255);
const C_MUTE = Color(126, 142, 128, 255);
const C_VERM = Color(163, 59, 42, 255);

/* 版面（和 HTML 一致） */
const SC = { x: 120, y: 104, w: 1040, h: 330 };
const SAY = { x: 120, y: 530, w: 744, h: 172 };
const HDR_LINE_Y = 44;

const clamp = (v: number, a: number, b: number): number => (v < a ? a : (v > b ? b : v));
const rgb = (c: Color.Type, a: number): Color.Type => Color(c.r, c.g, c.b, Math.round(clamp(a, 0, 1) * 255));
const mixC = (a: Color.Type, b: Color.Type, t: number): Color.Type =>
	Color(a.r + (b.r - a.r) * t, a.g + (b.g - a.g) * t, a.b + (b.b - a.b) * t, 255);
const Y = (v: number): number => H - v;

/* ══════════ 台词（和 HTML 同一条） ══════════ */
type Line = { t: string; fx: string; face: string };
const LINES: Line[] = [
	{ t: '跑得挺快啊你。十二个，一个没落下。', fx: 'all', face: 'laugh' },
	{ t: '我爷说他小时候碰上一回。就这个架势，满墙都是火。城底下看的人，腿肚子直转筋。', fx: 'count', face: 'curvy' },
	{ t: '其实那火不是给城里看的。给对面那座看的——它瞅见这边冒烟，才跟着冒。', fx: 'chain', face: 'dot' },
	{ t: '所以断一座就完了。后面那座等着看呢，看不见，它就不冒——一串全停了。', fx: 'chain', face: 'dot' },
	{ t: '这城是嘉靖三十七年修的，修了三年呢。修好以后，倭寇真来过，但没进来。', fx: 'dawn', face: 'wave' },
	{ t: '烟传得再快，也快不过两条腿。等它传到城里，咱俩早进去了。接下来，我们去看看瓮城。', fx: 'dawn', face: 'smile' },
];

/* 十二座敌台（远景 6 + 近景 3，和 HTML 的 XS 表一致） */
const XS = [140, 232, 324, 420, 520, 620, 716, 808, 900];
const NEAR = [false, false, false, true, true, true, false, false, false];

export type Level4PostOpts = { onDone: (this: void) => void };
export type Level4Post = { destroy: () => void };

export function startLevel4Post(opts: Level4PostOpts): Level4Post {
	const frame = createSceneFrame(0.18);
	const root = frame.inner;

	/* ══════════ 纸底 ══════════ */
	const bg = Sprite(S + 'white.png')!;
	bg.size = Size(W, H + 4);
	bg.anchor = Vec2(0, 1);
	bg.color = C_PAPER;
	bg.position = Vec2(0, H);
	bg.addTo(root);

	/* ══════════ 场景：静态 nvg ══════════ */
	const stage = Node();
	stage.size = Size(W, H);
	stage.anchor = Vec2(0, 0);
	stage.position = Vec2(0, 0);
	stage.addTo(root);

	let lineIdx = 0;
	stage.onRender((): boolean => {
		nvg.ApplyTransform(stage);
		/* 只画面板内的场景，外侧不画 */
		nvg.BeginPath();
		nvg.Rect(SC.x, Y(SC.y + SC.h), SC.w, SC.h);
		nvg.FillColor(Color(42, 63, 60, 255));
		nvg.Fill();

		/* 天：上暗下稍亮 */
		nvg.BeginPath();
		nvg.Rect(SC.x, Y(SC.y + SC.h), SC.w, SC.h);
		nvg.FillPaint(nvg.LinearGradient(0, Y(SC.y), 0, Y(SC.y + SC.h),
			Color(38, 56, 58, 255), Color(74, 91, 80, 255)));
		nvg.Fill();

		/* 星 */
		const stars = [[88, 42], [174, 26], [266, 52], [352, 30], [470, 20], [596, 38], [702, 22], [820, 46], [934, 28]];
		for (let i = 0; i < stars.length; i++) {
			const p = stars[i]!;
			nvg.BeginPath();
			nvg.Circle(SC.x + p[0]! * 0 + (p[0] ?? 0), 0, 0);
			nvg.Circle(p[0]!, Y(SC.y + p[1]!), (i % 3 === 0) ? 1.6 : 1.1);
			nvg.FillColor(Color(239, 231, 208, Math.round(150 + (i % 3) * 40)));
			nvg.Fill();
		}

		/* 远山 */
		nvg.BeginPath();
		nvg.MoveTo(SC.x, Y(SC.y + 150));
		nvg.QuadTo(SC.x + 260, Y(SC.y + 130), SC.x + 520, Y(SC.y + 144));
		nvg.QuadTo(SC.x + 780, Y(SC.y + 138), SC.x + SC.w, Y(SC.y + 150));
		nvg.LineTo(SC.x + SC.w, Y(SC.y + 196));
		nvg.LineTo(SC.x, Y(SC.y + 196));
		nvg.ClosePath();
		nvg.FillColor(Color(43, 62, 60, 235)); nvg.Fill();

		/* 城墙走道 */
		nvg.BeginPath();
		nvg.Rect(SC.x, Y(SC.y + 330), SC.w, 134);
		nvg.FillColor(Color(58, 74, 68, 255)); nvg.Fill();
		for (let y = 232; y < 330; y += 36) {
			nvg.BeginPath();
			nvg.MoveTo(SC.x, Y(SC.y + y)); nvg.LineTo(SC.x + SC.w, Y(SC.y + y));
			nvg.StrokeColor(Color(29, 44, 42, 90)); nvg.StrokeWidth(1); nvg.Stroke();
		}
		/* 走道上沿一道重线 */
		nvg.BeginPath();
		nvg.Rect(SC.x, Y(SC.y + 196), SC.w, 4);
		nvg.FillColor(Color(24, 36, 34, 180)); nvg.Fill();

		/* 女儿墙 */
		nvg.BeginPath();
		nvg.Rect(SC.x, Y(SC.y + 196), SC.w, 12);
		nvg.FillColor(Color(55, 69, 63, 255)); nvg.Fill();
		for (let x = 4; x < SC.w - 40; x += 66) {
			if (x > 400 && x < 640) { continue; }   // 中间留给三座近台
			nvg.BeginPath();
			nvg.Rect(SC.x + x, Y(SC.y + 184), 34, 12);
			nvg.FillColor(Color(63, 78, 71, 255)); nvg.Fill();
			nvg.StrokeColor(Color(24, 36, 34, 180)); nvg.StrokeWidth(1.2); nvg.Stroke();
		}

		/* 敌台 */
		for (let i = 0; i < XS.length; i++) {
			const x = SC.x + (XS[i] ?? 0);
			const near = NEAR[i] === true;
			const w = near ? 92 : 60, h = near ? 78 : 52;
			const top = SC.y + 196 - h;
			/* 台身 */
			nvg.BeginPath();
			nvg.MoveTo(x - w / 2 + 6, Y(SC.y + 196));
			nvg.LineTo(x - w / 2, Y(top + 12));
			nvg.LineTo(x + w / 2, Y(top + 12));
			nvg.LineTo(x + w / 2 - 6, Y(SC.y + 196));
			nvg.ClosePath();
			nvg.FillColor(Color(67, 82, 75, 255)); nvg.Fill();
			nvg.StrokeColor(Color(24, 36, 34, 215)); nvg.StrokeWidth(near ? 1.8 : 1.4); nvg.Stroke();
			/* 女儿墙 */
			nvg.BeginPath();
			nvg.Rect(x - w / 2, Y(top + 12), w, 12);
			nvg.FillColor(Color(75, 90, 82, 255)); nvg.Fill();
			nvg.StrokeColor(Color(24, 36, 34, 215)); nvg.Stroke();
			/* 火光晕 */
			const gr = near ? 46 : 34;
			nvg.BeginPath();
			nvg.Circle(x, Y(top - 6), gr);
			nvg.FillPaint(nvg.RadialGradient(x, Y(top - 6), 0, gr,
				Color(236, 180, 90, 140), Color(236, 180, 90, 0)));
			nvg.Fill();
			/* 火苗 */
			const fh = near ? 22 : 15;
			nvg.BeginPath();
			nvg.MoveTo(x - 7, Y(top + 2));
			nvg.QuadTo(x - 9, Y(top - fh * 0.6), x, Y(top - fh));
			nvg.QuadTo(x + 9, Y(top - fh * 0.6), x + 7, Y(top + 2));
			nvg.ClosePath();
			nvg.FillColor(Color(236, 180, 90, 242)); nvg.Fill();
			nvg.StrokeColor(Color(24, 36, 34, 200)); nvg.StrokeWidth(1.2); nvg.Stroke();
		}

		/* 烟：一排 */
		const smokes = [[140, 150, 88], [232, 150, 84], [324, 150, 88], [420, 118, 56], [520, 96, 34], [620, 118, 56], [716, 150, 88], [808, 150, 84], [900, 150, 88]];
		for (let i = 0; i < smokes.length; i++) {
			const sm = smokes[i]!;
			nvg.BeginPath();
			nvg.MoveTo(SC.x + (sm[0] ?? 0), Y(SC.y + (sm[1] ?? 0)));
			nvg.QuadTo(SC.x + (sm[0] ?? 0) - 14, Y(SC.y + ((sm[1] ?? 0) + (sm[2] ?? 0)) / 2), SC.x + (sm[0] ?? 0), Y(SC.y + (sm[2] ?? 0)));
			nvg.StrokeColor(Color(142, 146, 130, 88));
			nvg.StrokeWidth(i === 4 ? 7 : 6); nvg.Stroke();
		}

		/* 标注标签（烘图，局部翻一次） */
		const img = tagImgs[fxKey];
		const sz = tagSize[fxKey];
		const spec0 = FXS[fxKey];
		if (img !== undefined && sz !== undefined && spec0 !== undefined) {
			const tw = sz[0]!, th = sz[1]!;
			const tx0 = Math.min(spec0.tag[0]!, SC.x + SC.w - tw - 8);
			const ty0 = spec0.tag[1]!;
			nvg.Save();
			nvg.Translate(tx0, Y(ty0 + th));
			nvg.Scale(1, -1);
			nvg.BeginPath();
			nvg.Rect(0, -th, tw, th);
			nvg.FillPaint((nvg.ImagePattern as NvgFn)(0, -th, tw, th, 0, img, 1));
			nvg.Fill();
			nvg.Restore();
			/* 朱红描边 */
			nvg.BeginPath();
			nvg.Rect(tx0, Y(ty0 + th), tw, th);
			nvg.StrokeColor(Color(163, 59, 42, 200)); nvg.StrokeWidth(2); nvg.Stroke();
		}
		return false;
	});

	/* ══════════ 页眉 ══════════ */
	const hd = DrawNode()!;
	hd.addTo(root);
	hd.drawSegment(Vec2(56, Y(HDR_LINE_Y)), Vec2(W - 56, Y(HDR_LINE_Y)), 0.8, rgb(C_INK, 0.55));
	/* 印章「肆」 */
	hd.drawRect(Rect(56, Y(22 + 30), 30, 30), C_VERM);
	hd.drawRect(Rect(56, Y(22 + 30), 30, 30), Color(0, 0, 0, 0), 2, rgb(Color(23, 51, 48, 255), 0.9));

	const LS = 0.71;
	const mkLabel = (font: string, size: number, c: Color.Type, x: number, y: number, ax: number, ls: number): Label.Type => {
		const lb = Label(font + ';' + Math.round(size * 2) + ';true')!;
		lb.color = c;
		lb.anchor = Vec2(ax, 1);
		lb.scaleX = LS; lb.scaleY = LS;
		lb.position = Vec2(x, Y(y) + size);
		if (ls > 0) { lb.spacing = Math.round(ls * 2); }
		lb.addTo(root);
		return lb;
	};

	const sealTxt = mkLabel(FONT_B, 17, C_CARD, 71, 43, 0.5, 0);
	sealTxt.text = '肆';
	const hdl = mkLabel(FONT_R, 18, C_INK2, 96, 42, 0, 0.4);
	hdl.text = '四 · 敌台　关后';

	/* ══════════ 场景框 + 标注 ══════════ */
	const frameDn = DrawNode()!;
	frameDn.addTo(root);
	/* 硬投影 + 墨框 */
	frameDn.drawRect(Rect(SC.x + 9, Y(SC.y + 9 + SC.h), SC.w, SC.h), rgb(Color(36, 73, 70, 255), 0.9));
	frameDn.drawRect(Rect(SC.x, Y(SC.y + SC.h), SC.w, SC.h), Color(0, 0, 0, 0), 3, C_INK);
	/* 图一 角标 */
	frameDn.drawRect(Rect(SC.x - 1, Y(SC.y + 26), 76, 26), C_VERM);

	const tagTxt = mkLabel(FONT_B, 15, C_CARD, SC.x + 37, SC.y + 21, 0.5, 2.7);
	tagTxt.text = '图一';

	/* 标注标签：Label 在画布区域会被盖住，改烘成图贴进画布 */
	const tagImgs: { [k: string]: unknown } = {
		all: (nvg.CreateImage as NvgFn)(236, 40, 'Image/StartUI/tag_all.png'),
		count: (nvg.CreateImage as NvgFn)(180, 40, 'Image/StartUI/tag_count.png'),
		chain: (nvg.CreateImage as NvgFn)(168, 40, 'Image/StartUI/tag_chain.png'),
		dawn: (nvg.CreateImage as NvgFn)(168, 40, 'Image/StartUI/tag_dawn.png'),
	};
	const tagSize: { [k: string]: [number, number] } = {
		all: [236, 40], count: [180, 40], chain: [168, 40], dawn: [168, 40],
	};
	let fxKey = 'all';   // 当前标注（画布每帧读）

	/* 标注层（随句切换） */
	const fxDn = DrawNode()!;
	fxDn.addTo(root);
	const fxTag = mkLabel(FONT_B, 21, Color(142, 46, 31, 255), 0, 0, 0, 0);
	const fxSmall = mkLabel(FONT_R, 15, rgb(C_INK2, 0.9), 0, 0, 0, 0);
	fxTag.text = '';
	fxSmall.text = '';

	/* 标注配置：和 HTML 的位置一一对应 */
	type FxSpec = { box?: [number, number, number, number]; tag: [number, number]; small: string };
	const FXS: { [k: string]: FxSpec } = {
		all: { box: [SC.x + 424, SC.y + 86, 200, 118], tag: [SC.x + 640, SC.y + 54], small: '烟一直没断' },
		count: { tag: [SC.x + 686, SC.y + 46], small: '你点着的 / 十二股烟' },
		chain: { tag: [SC.x + 302, SC.y + 268], small: '传到城里，援兵才出得动' },
		dawn: { tag: [SC.x + 120, SC.y + 54], small: '天快亮了' },
	};

	/* ══════════ 底部说明 + 立绘 ══════════ */
	const cap = mkLabel(FONT_R, 16, rgb(C_INK2, 0.82), 0, 0, 0, 0.4);
	cap.text = '永昌堡 · 城墙上的一夜';
	cap.position = Vec2(W - 286 - 300, Y(462) + 16);

	const wzShadow = DrawNode()!;
	wzShadow.addTo(root);
	const wzW = 250, wzH = Math.round(wzW * 900 / 655), wzX = W - 14 - wzW, wzBot = H - 18;
	wzShadow.drawEllipse(Vec2(wzX + wzW / 2, Y(wzBot + 6)), 84, 12, rgb(C_INK, 0.10));
	const faceImgs: { [k: string]: Sprite.Type } = {};
	for (const k of ['laugh', 'curvy', 'dot', 'wave', 'smile', 'dizzy']) {
		const sp = Sprite(S + 'face_' + k + '.png')!;
		sp.size = Size(wzW, wzH);
		sp.anchor = Vec2(0, 1);
		sp.position = Vec2(wzX, Y(wzBot - wzH));
		sp.visible = false;
		sp.addTo(root);
		faceImgs[k] = sp;
	}

	/* ══════════ 对白条 ══════════ */
	const sayDn = DrawNode()!;
	sayDn.addTo(root);
	sayDn.drawRect(Rect(SAY.x + 7, Y(SAY.y + 7 + SAY.h), SAY.w, SAY.h), rgb(C_INK, 0.94));
	sayDn.drawRect(Rect(SAY.x, Y(SAY.y + SAY.h), SAY.w, SAY.h), C_CARD);
	sayDn.drawRect(Rect(SAY.x, Y(SAY.y + SAY.h), SAY.w, SAY.h), Color(0, 0, 0, 0), 2.5, C_INK);
	/* 姓名牌 */
	sayDn.drawRect(Rect(SAY.x + 16, Y(SAY.y - 21 + 34), 96, 34), C_VERM);
	sayDn.drawRect(Rect(SAY.x + 16, Y(SAY.y - 21 + 34), 96, 34), Color(0, 0, 0, 0), 2.5, C_INK);

	const pill = mkLabel(FONT_B, 15, C_CARD, SAY.x + 16 + 48, SAY.y + 6, 0.5, 4.2);
	pill.text = '王 梓';

	const body = mkLabel(FONT_R, 31, C_INK, SAY.x + 34, SAY.y + 44, 0, 0.3);
	body.text = '';
	const seqLb = mkLabel(FONT_R, 15, rgb(C_INK2, 0.75), SAY.x + SAY.w - 22, SAY.y + 30, 1, 0);
	seqLb.text = '01 / 06';
	const tipLb = mkLabel(FONT_R, 16, rgb(C_INK, 0.68), SAY.x + SAY.w - 22, SAY.y + SAY.h - 26, 1, 0);
	tipLb.text = '点击继续';

	/* ══════════ 打字机 ══════════ */
	let typing = false, shown = 0, cur = '';
	let born = 0;   // 存活时间，吃掉切页那一下按键
	let acc = 0;

	const enterLine = (i: number): void => {
		lineIdx = i;
		cur = LINES[i]!.t;
		shown = 0;
		acc = 0;
		typing = true;
		body.text = '';
		seqLb.text = (i + 1 < 10 ? '0' : '') + (i + 1) + ' / 0' + LINES.length;
		tipLb.text = (i === LINES.length - 1) ? '点击重新开始' : '点击继续';
		/* 表情 */
		const want = LINES[i]!.face;
		faceImgs['laugh']!.visible = want === 'laugh';
		faceImgs['curvy']!.visible = want === 'curvy';
		faceImgs['dot']!.visible = want === 'dot';
		faceImgs['wave']!.visible = want === 'wave';
		faceImgs['smile']!.visible = want === 'smile';
		faceImgs['dizzy']!.visible = want === 'dizzy';
		/* 标注 */
		const spec = FXS[LINES[i]!.fx];
		fxDn.clear();
		fxKey = LINES[i]!.fx;
		fxSmall.text = '';   // 小字同理，先不显示
		if (spec !== undefined) {
			const b = spec.box;
			if (b !== undefined) {
				fxDn.drawRect(Rect(b[0]!, Y(b[1]! + b[3]!), b[2]!, b[3]!), Color(0, 0, 0, 0), 3, C_VERM);
			}
			fxTag.position = Vec2(spec.tag[0]!, Y(spec.tag[1]!) + 21);
			fxSmall.position = Vec2(spec.tag[0]!, Y(spec.tag[1]! + 26) + 15);
		}
		if (LINES[i]!.fx === 'chain') {
			/* 两段虚线箭头 */
			const y0 = SC.y + 132, y1 = SC.y + 96;
			for (let k = 0; k < 12; k++) {
				const t0 = k / 12, t1 = (k + 0.5) / 12;
				const ax = SC.x + 150 + (512 - 150) * t0, ay = y0 + (y1 - y0) * t0;
				const bx = SC.x + 150 + (512 - 150) * t1, by = y0 + (y1 - y0) * t1;
				fxDn.drawSegment(Vec2(ax, Y(ay)), Vec2(bx, Y(by)), 1.3, rgb(C_VERM, 0.8));
			}
			for (let k = 0; k < 12; k++) {
				const t0 = k / 12, t1 = (k + 0.5) / 12;
				const ax = SC.x + 528 + (896 - 528) * t0, ay = y1 + (y0 - y1) * t0 * 0.4;
				const bx = SC.x + 528 + (896 - 528) * t1, by = y1 + (y0 - y1) * t1 * 0.4;
				fxDn.drawSegment(Vec2(ax, Y(ay)), Vec2(bx, Y(by)), 1.3, rgb(C_VERM, 0.8));
			}
		}
	};

	/* ══════════ 每帧 ══════════ */
	const tick = (dt: number): boolean => {
		const d = Math.min(0.05, dt);
		born += d;
		if (typing) {
			acc += d;
			const n = Math.floor(acc * (1 / 0.026));
			if (n !== shown) {
				shown = n;
				const chars = [...cur];
				body.text = chars.slice(0, shown).join('');
				if (shown >= chars.length) { typing = false; }
			}
		}
		fxTag.opacity = typing ? clamp(shown / 6, 0, 1) : 1;
		fxSmall.opacity = fxTag.opacity;
		return false;
	};
	root.schedule(tick);

	/* ══════════ 交互 ══════════ */
	let finished = false;
	const finish = (): void => {
		if (finished) { return; }
		finished = true;
		root.unschedule();
		frame.destroy();      // 必须先销毁，否则本页盖在标题页上面
		opts.onDone();
	};
	const advance = (): void => {
		if (finished) { return; }
		if (typing) { typing = false; body.text = cur; return; }
		if (lineIdx + 1 < LINES.length) { enterLine(lineIdx + 1); return; }
		finish();
	};
	frame.input.onTapBegan((): void => { advance(); });
	root.onKeyDown((key: KeyName): boolean => {
		if (born < 0.25) { return true; }   // 切页那一下的按键不处理
		if (key === KeyName.Space || key === KeyName.Return) { advance(); return true; }
		if (key === KeyName.P) { finish(); return true; }   // P：整页跳过
		return false;
	});

	enterLine(0);
	tick(0);
	print('[Level4Post] 关后页');
	return {
		destroy: (): void => { root.unschedule(); frame.destroy(); },
	};
}
