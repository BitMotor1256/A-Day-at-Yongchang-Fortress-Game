// 第五关 · 尾声（克隆关前页骨架：字体/对白/版面一律沿用）
// 版式对齐 03-界面与版式/第四关-关前页.html：页眉 / 场景图(带「图一」角标) /
// 按句切换的朱红标注 / 对白条(打字机) / 右侧王梓表情。
//
// 场景图不是 raster 插画，是 HTML 里用内联 SVG 画的（这一关没有现成 art）。
// 导出流程：把那段 SVG 单独放进一个 1040×330 的页面 → headless 截 2 倍图 → 裁成 2080×660
// → Image/StartUI/lv5end_sc1..7.png。Dora 里当普通贴图用。
//
// 标注里有两处不能只靠方块：
//   ① 接递通报的两条虚线箭头 → 一个静态 DrawNode（画一次，不 clear）
//   ② 烽数分级 → 一张小卡片（底板 + 三行 + 脚注）
import { bindSkipP } from 'Script/SkipKey';
import { playBgm } from 'Script/Bgm';
import { Color, Director, DrawNode, KeyName, Label, Node, Rect, Size, Sprite, Vec2 } from 'Dora';
import { H, createSceneFrame } from 'Script/SceneFrame';

const W = 1280;
const S = 'Image/StartUI/';
const FONT_R = 'Font/SourceHanSerifSC-Regular.ttf';
const FONT_B = 'Font/SourceHanSerifSC-SemiBold.ttf';

const C_PAGE = Color(207, 196, 166, 255);
const C_CARD = Color(252, 247, 232, 255);
const C_INK = Color(36, 73, 70, 255);
const C_INK2 = Color(76, 99, 87, 255);
const C_VERM = Color(163, 59, 42, 255);
const C_TXT = Color(142, 46, 31, 255);
const C_MUTE = Color(126, 142, 128, 255);


/* 台词：台词本 四·敌台 01–06，改口语（文言与术语都拆成了动作和例子） */
type EndLine = { t: string; sc: number; face: string };
const LINES: EndLine[] = [
	{ t: '永昌堡到这里就逛完了。希望你喜欢。', sc: 1, face: 'wave' },
	{ t: '虽然在历史记录中，永昌堡成功防住了倭寇，但结局却是人走城空。', sc: 2, face: 'dot' },
	{ t: '这也没办法。永昌堡被围困了那么久，又失去了和外界的联系，靠仅剩的田地根本不可能长久支撑下去。', sc: 3, face: 'curvy' },
	{ t: '即便如此，倭寇终究拿永昌堡没办法。', sc: 4, face: 'dot' },
	{ t: '永昌堡是靠着人民砌的墙，抵挡住倭寇的炮火。', sc: 5, face: 'curvy' },
	{ t: '用「砻糠」的声响，让倭寇误判。', sc: 5, face: 'curvy' },
	{ t: '靠着精湛的灌溉手艺，维持田地。', sc: 5, face: 'curvy' },
	{ t: '同时也靠着「敌台」通风报信，让士兵做好战斗准备。', sc: 5, face: 'dot' },
	{ t: '最后利用一手「瓮中捉鳖」，把敌人一波接着一波地击退。', sc: 5, face: 'curvy' },
	{ t: '永昌堡守过 8 次城，没有一次败绩。现在你看见的堡，就是证明。', sc: 6, face: 'dot' },
	{ t: '好了，永昌堡一日游就到这里。希望游玩的过程不会让你感到枯燥。拜拜啦。', sc: 7, face: 'wave' },
];


export type Level5EndOpts = { onNext: (this: void) => void };
export function startLevel5End(opts: Level5EndOpts, startAt?: number): EndScene {
	const onDone = opts.onNext;
	Director.clearColor = C_PAGE;
	const frame = createSceneFrame(0.18);
	const root = frame.inner;

	/* ── 小工具：一律「左上原点、Y 向下」 ── */
	const block = (
		p: Node.Type, x: number, y: number, w: number, h: number,
		c: Color.Type, a: number,
	): Sprite.Type => {
		const s = Sprite('Image/StartUI/white.png')!;
		s.size = Size(w, h);
		s.anchor = Vec2(0, 1);
		s.color = c;
		s.opacity = a;
		s.position = Vec2(x, H - y);
		s.addTo(p);
		return s;
	};
	const img = (p: Node.Type, f: string, x: number, y: number, w: number, h: number): Sprite.Type => {
		const s = Sprite(f)!;
		s.size = Size(w, h);
		s.anchor = Vec2(0, 1);
		s.position = Vec2(x, H - y);
		s.addTo(p);
		return s;
	};
	const toChars = (str: string): string[] => {
		const out: string[] = [];
		let i = 0;
		while (i < str.length) {
			const c = str.charCodeAt(i);
			let n = 1;
			if (c >= 0xF0) { n = 4; }
			else if (c >= 0xE0) { n = 3; }
			else if (c >= 0xC0) { n = 2; }
			out.push(str.substr(i, n));
			i += n;
		}
		return out;
	};
	const label = (
		p: Node.Type, font: string, size: number, c: Color.Type,
		x: number, y: number, ax: number, ls: number,
	): Label.Type => {
		const lb = Label(font + ';' + Math.round(size * 2) + ';true')!;
		lb.color = c;
		lb.anchor = Vec2(ax, 1);
		lb.scaleX = 0.5;
		lb.scaleY = 0.5;
		lb.position = Vec2(x, H - y + size);
		if (ls > 0) { lb.spacing = Math.round(ls * 2); }
		lb.addTo(p);
		return lb;
	};

	playBgm('Audio/bgm_talk.wav');   // 对话/主界面共用

	/* ══════════ 纸底 + 页眉 ══════════ */
	img(root, S + 'lv2_paper.png', 0, 0, W, H + 4);
	block(root, 56, 44, W - 112, 1.5, C_INK, 0.55);
	const hd = label(root, FONT_B, 18, C_INK2, 56, 68, 0, 0.4);
	hd.text = '尾　声';

	/* ══════════ 场景图 ══════════ */
	const SC_X = 120, SC_Y = 104, SC_W = 1040, SC_H = 330;
	block(root, SC_X + 9, SC_Y + 9, SC_W, SC_H, C_INK, 0.9);
	const scImg: Sprite.Type[] = [];
	for (let i = 0; i < 7; i++) {
		const sp = img(root, S + 'lv5end_sc' + (i + 1) + '.png', SC_X, SC_Y, SC_W, SC_H);
		sp.opacity = i === 0 ? 1 : 0;
		scImg.push(sp);
	}
	block(root, SC_X, SC_Y, SC_W, 3, C_INK, 1);
	block(root, SC_X, SC_Y + SC_H - 3, SC_W, 3, C_INK, 1);
	block(root, SC_X, SC_Y, 3, SC_H, C_INK, 1);
	block(root, SC_X + SC_W - 3, SC_Y, 3, SC_H, C_INK, 1);
	block(root, SC_X - 3, SC_Y - 3, 74, 30, C_VERM, 1);
	label(root, FONT_B, 17, C_CARD, SC_X + 14, SC_Y + 24, 0, 1.6).text = '图一';

	/* ══════════ 标注 ══════════ */
	const markKeys = ['yard', 'opengate', 'three', 'archers'];
	const marks: Record<string, Node.Type[]> = { yard: [], opengate: [], three: [], archers: [] };
	const mk = (k: string, n: Node.Type): void => { marks[k].push(n); };

	const mBlock = (k: string, x: number, y: number, w: number, h: number, c: Color.Type, al: number): Sprite.Type => {
		const sp = block(root, SC_X + x, SC_Y + y, w, h, c, al);
		mk(k, sp);
		return sp;
	};
	const mFrame = (k: string, x: number, y: number, w: number, h: number, al: number): void => {
		mBlock(k, x, y, w, 3, C_VERM, al);
		mBlock(k, x, y + h - 3, w, 3, C_VERM, al);
		mBlock(k, x, y, 3, h, C_VERM, al);
		mBlock(k, x + w - 3, y, 3, h, C_VERM, al);
	};
	const mTip = (k: string, x: number, y: number, str: string, sub: string): void => {
		const mainW = toChars(str).length * 23;
		const subW = sub.length > 0 ? toChars(sub).length * 16 + 12 : 0;
		const w = 18 + mainW + subW + 18;
		mBlock(k, x - 4, y - 4, w + 8, 50, C_INK, 0.88);
		mBlock(k, x, y, w, 42, C_CARD, 0.99);
		mFrame(k, x, y, w, 42, 1);
		const lb = label(root, FONT_B, 22, C_TXT, SC_X + x + 16, SC_Y + y + 32, 0, 0.4);
		lb.text = str;
		mk(k, lb);
		if (sub.length > 0) {
			const sb = label(root, FONT_R, 15, Color(76, 99, 87, 230), SC_X + x + 16 + mainW + 12, SC_Y + y + 31, 0, 0.2);
			sb.text = sub;
			mk(k, sb);
		}
	};

	// ① 瓮城：框住那个小院
	mFrame('yard', 424, 158, 192, 152, 1);
	mTip('yard', 640, 196, '瓮城', '主城门外围出来的小院');

	// ② 外门：框住门洞 + 一条虚线指过去
	mFrame('opengate', 490, 262, 60, 44, 1);
	const opDn = DrawNode()!;
	opDn.addTo(root);
	const dashLine = (x0: number, y0: number, x1: number, y1: number): void => {
		const dx = x1 - x0, dy = y1 - y0;
		const len = Math.sqrt(dx * dx + dy * dy);
		const ux = dx / len, uy = dy / len;
		const seg = 8, gap = 6;
		for (let d = 0; d + seg < len; d += seg + gap) {
			opDn.drawSegment(
				Vec2(SC_X + x0 + ux * d, H - (SC_Y + y0 + uy * d)),
				Vec2(SC_X + x0 + ux * (d + seg), H - (SC_Y + y0 + uy * (d + seg))),
				1.2, Color(163, 59, 42, 235),
			);
		}
		const ang = Math.atan2(uy, ux) + Math.PI;
		for (const sg of [-1, 1]) {
			const a2 = ang + sg * 0.42;
			opDn.drawSegment(
				Vec2(SC_X + x1, H - (SC_Y + y1)),
				Vec2(SC_X + x1 + Math.cos(a2) * 11, H - (SC_Y + y1 + Math.sin(a2) * 11)),
				1.2, Color(163, 59, 42, 235),
			);
		}
	};
	dashLine(492, 278, 372, 292);
	mk('opengate', opDn);
	mTip('opengate', 300, 262, '外门不关死', '放他们进来');

	// ③ 三面是墙 + 主城门
	mFrame('three', 424, 158, 26, 152, 1);
	mFrame('three', 590, 158, 26, 152, 1);
	mFrame('three', 424, 276, 192, 30, 1);
	mFrame('three', 494, 110, 52, 60, 1);
	mTip('three', 646, 112, '三面是墙', '主城门还关着');

	// ④ 箭从三面下来
	const arDn = DrawNode()!;
	arDn.addTo(root);
	const arrowTo = (x0: number, y0: number, x1: number, y1: number): void => {
		const dx = x1 - x0, dy = y1 - y0;
		const len = Math.sqrt(dx * dx + dy * dy);
		const ux = dx / len, uy = dy / len;
		const seg = 9, gap = 6;
		for (let d = 0; d + seg < len; d += seg + gap) {
			arDn.drawSegment(
				Vec2(SC_X + x0 + ux * d, H - (SC_Y + y0 + uy * d)),
				Vec2(SC_X + x0 + ux * (d + seg), H - (SC_Y + y0 + uy * (d + seg))),
				1.2, Color(163, 59, 42, 235),
			);
		}
		const ang = Math.atan2(uy, ux) + Math.PI;
		for (const sg of [-1, 1]) {
			const a2 = ang + sg * 0.42;
			arDn.drawSegment(
				Vec2(SC_X + x1, H - (SC_Y + y1)),
				Vec2(SC_X + x1 + Math.cos(a2) * 11, H - (SC_Y + y1 + Math.sin(a2) * 11)),
				1.2, Color(163, 59, 42, 235),
			);
		}
	};
	arrowTo(440, 190, 512, 226);
	arrowTo(600, 214, 528, 228);
	arrowTo(520, 288, 520, 236);
	mk('archers', arDn);
	mTip('archers', 126, 228, '箭从三面下来', '退不出去');

	// 淡入淡出：HTML 里正文换句是 .14s 淡出 + .2s 淡入，标注是 .38s 过渡。
	// 原来是直接切 visible，硬邦邦地跳，所以「后面几页看着没有动效」。
	let textA = 1;               // 正文不透明度
	let fadeOut = 0;             // >0 = 正在淡出，归零后换句
	let nextIdx = -1;
	let curMark = '';
	const markA: Record<string, number> = {};

	for (const k of markKeys) {
		markA[k] = 0;
		for (const sp of marks[k]) { sp.visible = false; sp.opacity = 0; }
	}

	/* ══════════ 对白条 ══════════ */
	const SAY_X = 120, SAY_Y = 530, SAY_W = 744, SAY_H = 172;
	block(root, SAY_X + 7, SAY_Y + 7, SAY_W, SAY_H, C_INK, 0.94);
	block(root, SAY_X, SAY_Y, SAY_W, SAY_H, C_CARD, 1);
	block(root, SAY_X, SAY_Y, SAY_W, 2.5, C_INK, 1);
	block(root, SAY_X, SAY_Y + SAY_H - 2.5, SAY_W, 2.5, C_INK, 1);
	block(root, SAY_X, SAY_Y, 2.5, SAY_H, C_INK, 1);
	block(root, SAY_X + SAY_W - 2.5, SAY_Y, 2.5, SAY_H, C_INK, 1);

	block(root, 136, 509, 96, 34, C_VERM, 1);
	label(root, FONT_B, 17, C_CARD, 184, 535, 0.5, 4.2).text = '王 梓';

	const TX_SIZE = 32, TX_STEP = TX_SIZE * 0.78 + 1, TX_LINE = TX_SIZE + 14;
	const TX_COLS = Math.floor((SAY_W - 68) / TX_STEP);
	const TX_N = TX_COLS * 3;
	const txChars: Label.Type[] = [];
	for (let i = 0; i < TX_N; i++) {
		const lb = label(root, FONT_R, TX_SIZE, C_INK, 156, 610, 0, 0.4);
		lb.visible = false;
		txChars.push(lb);
	}
	const seqLb = label(root, FONT_R, 15, Color(76, 99, 87, 190), 842, 548, 1, 0);
	const tipLb = label(root, FONT_R, 16, Color(36, 73, 70, 175), 842, 690, 1, 0);
	tipLb.text = '点击继续　P 跳过';

	const cap = label(root, FONT_R, 16, Color(76, 99, 87, 210), 756, 462, 1, 0.6);
	cap.text = '永昌堡 · 嘉靖三十八年建成（全景示意）';

	block(root, 0, 700, W, 1.5, C_INK, 0.5);
	const foot = label(root, FONT_R, 13, Color(36, 73, 70, 120), 120, 742, 0, 1.2);
	foot.text = '永昌堡 · 嘉靖四十年 · 五月';

	/* ══════════ 王梓 ══════════ */
	const WZ_X = 1030, WZ_Y = 404, WZ_W = 250, WZ_H = 344;
	const faces: Record<string, Sprite.Type> = {};
	for (const n of ['smile', 'laugh', 'dot', 'wave', 'curvy']) {
		const sp = img(root, S + 'face_' + n + '.png', WZ_X, WZ_Y, WZ_W, WZ_H);
		sp.visible = false;
		faces[n] = sp;
	}

	/* ══════════ 台词推进 ══════════ */
	let idx = -1;
	let typed = 0;
	let textLen = 0;
	let typing = false;
	let done = false;
	let state = 0;
	let time = 0;
	let born = 0;

	const showLine = (i: number): void => {
		idx = i;
		typed = 0;
		typing = true;
		const L = LINES[i];
		const chars = toChars(L.t);
		textLen = Math.min(TX_N, chars.length);
		for (let n = 0; n < TX_N; n++) {
			const lb = txChars[n];
			if (n < textLen) {
				const col = n % TX_COLS;
				const row = Math.floor(n / TX_COLS);
				lb.text = chars[n];
				lb.position = Vec2(156 + col * TX_STEP, H - (610 + row * TX_LINE) + TX_SIZE);
				lb.visible = false;
			} else {
				lb.visible = false;
			}
		}
		for (let z = 0; z < 7; z++) { scImg[z]!.opacity = (z + 1 === L.sc) ? 1 : 0; }
		textA = 0;             // 新的一句从透明淡进来
		for (let n = 0; n < textLen; n++) { txChars[n].opacity = 0; }
		const a = i + 1;
		seqLb.text = (a < 10 ? '0' : '') + a + ' / ' + LINES.length.toString();
		curMark = '';
		for (const k in faces) { faces[k].visible = (k === L.face); }
		tipLb.text = (i === LINES.length - 1) ? '点击结束　P 跳过' : '点击继续　P 跳过';
	};

	const finishTyping = (): void => {
		typing = false;
		typed = textLen;
		for (let n = 0; n < textLen; n++) { txChars[n].visible = true; }
	};


	let cardT = -1;
	const showCard = (): void => {
		state = 1;
		cardT = 0;
		cardRoot.visible = true;
		for (const n of txChars) { n.opacity = 0; }
		seqLb.opacity = 0; tipLb.opacity = 0;
	};

	const endAll = (): void => {
		if (state >= 2) { return; }
		state = 2;
		frame.destroy();
		onDone();
	};

	const tap = (): void => {
		if (state === 1) {
			if (cardT > 1.9) { endAll(); }
			return;
		}
		if (state !== 0) { return; }
		if (idx < 0) { showLine(0); return; }
		if (typing) { finishTyping(); return; }
		if (idx + 1 < LINES.length) { nextIdx = idx + 1; fadeOut = 0.14; return; }
		/* 最后一句 → 浮出结束卡（不是直接收场） */
		if (!done) { done = true; showCard(); }
	};

	frame.input.onTapped((): boolean => { tap(); return true; });

	showLine(startAt !== undefined ? startAt : 0);
	state = 0;

	bindSkipP(root, (): number => born, (): void => { endAll(); });
	root.onKeyDown((key: KeyName): boolean => {
		if (key === KeyName.Space || key === KeyName.Return) { tap(); return true; }
		return false;
	});

	const update = (dt: number): void => {
		/* 结束卡：整卡淡入 + 上浮 14px */
		if (cardT >= 0) {
			cardT += dt;
			const v = cardT / 0.72;
			const t2 = v < 0 ? 0 : (v > 1 ? 1 : v);
			const a = t2 * t2 * (3 - 2 * t2);
			cardBg.opacity = a;
			cardBg.position = Vec2(0, H + (1 - a) * 14);
			/* 按钮三态：常态 / 悬停 / 按下（按下额外下沉 2px） */
			const aBtn2 = cardT > 1.30 ? Math.min(1, (cardT - 1.30) / 0.42) : 0;
			const isPress = pressA > 0.5;
			const isHot = hotTarget > 0.5;
			btnNormal.opacity = (isPress || isHot) ? 0 : aBtn2;
			btnHover.opacity = (isHot && !isPress) ? aBtn2 : 0;
			btnPress.opacity = isPress ? aBtn2 : 0;
			const dy = isPress ? 2 : 0;
			btnNormal.position = Vec2(BTN.x, H - BTN.y + dy);
			btnHover.position = Vec2(BTN.x, H - BTN.y + dy);
			btnPress.position = Vec2(BTN.x, H - BTN.y + dy);
		}

		time += dt;
		born += dt;
		const bob = Math.sin(time * 1.5) * 2.4;
		const sway = typing ? Math.sin(time * 11) * 1.1 : 0;
		for (const k in faces) {
			const sp = faces[k];
			if (!sp.visible) { continue; }
			sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob);
		}
		// 标注淡入淡出（HTML 的 .fx transition: opacity .38s）
		for (const k of markKeys) {
			const target = 0;   // 尾声不带标注
			const step = dt / 0.38;
			if (markA[k] < target) { markA[k] = Math.min(target, markA[k] + step); }
			else if (markA[k] > target) { markA[k] = Math.max(target, markA[k] - step); }
			const a = markA[k];
			for (const sp of marks[k]) {
				sp.opacity = a;
				sp.visible = a > 0.01;
			}
		}

		// 正文淡出 → 换句
		if (fadeOut > 0) {
			fadeOut -= dt;
			textA = Math.max(0, fadeOut / 0.14);
			for (let n = 0; n < textLen; n++) { txChars[n].opacity = textA; }
			if (fadeOut <= 0 && nextIdx >= 0) {
				const n = nextIdx;
				nextIdx = -1;
				showLine(n);
			}
			return;
		}
		// 正文淡入
		if (textA < 1) {
			textA = Math.min(1, textA + dt / 0.20);
			for (let n = 0; n < textLen; n++) { txChars[n].opacity = textA; }
		}

		if (!typing || idx < 0) { return; }
		typed += dt * 31;
		if (typed >= textLen) { finishTyping(); return; }
		const n = Math.floor(typed);
		for (let k = 0; k < n; k++) { txChars[k].visible = true; }
	};
	root.schedule((dt: number): boolean => { update(dt); return false; });
	/* ══════════ 结束卡：七个透明图层（由 结尾页.html?split=xxx 烘出） ══════════ */
	const cardRoot = Node()!;
	cardRoot.addTo(root);
	cardRoot.visible = false;
	const cardBg = img(cardRoot, S + 'lv5end_cardfull.png', 0, 0, W, H);
	cardBg.opacity = 0;
	/* 按钮「悬停/按下」：按钮是烘在图里的，用一层薄色叠上去做反馈 */
	const BTN = { x: 581, y: 486, w: 118, h: 56 };
	const btnNormal = img(cardRoot, S + 'lv5btn_normal.png', BTN.x, BTN.y, 120, 62);
	const btnHover = img(cardRoot, S + 'lv5btn_hover.png', BTN.x, BTN.y, 120, 62);
	const btnPress = img(cardRoot, S + 'lv5btn_press.png', BTN.x, BTN.y, 120, 62);
	btnHover.opacity = 0; btnPress.opacity = 0;
	let hotTarget = 0; let pressA = 0;
	const inBtn = (px: number, py: number): boolean =>
		px > BTN.x - 4 && px < BTN.x + BTN.w + 4 && py > BTN.y - 4 && py < BTN.y + BTN.h + 4;



	/* 悬停 / 按下：命中按钮才有反馈；点按钮才收场 */
	frame.input.onMouseMove((t): void => {
		const py = H - t.location.y;
		hotTarget = (cardT > 1.3 && inBtn(t.location.x, py)) ? 1 : 0;
	});
	frame.input.onTapBegan((t): void => {
		const py = H - t.location.y;
		if (cardT > 1.3 && inBtn(t.location.x, py)) { pressA = 1; }
	});
	frame.input.onTapEnded((): void => { pressA = 0; });

	return {
		root: root,
		close: (): void => { frame.destroy(); },
		isDone: (): boolean => state === 2,
	};
}

export type EndScene = {
	root: Node.Type;
	close: () => void;
	isDone: () => boolean;
};
