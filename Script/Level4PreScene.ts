// 第四关 · 关前页
// 版式对齐 03-界面与版式/第四关-关前页.html：页眉 / 场景图(带「图一」角标) /
// 按句切换的朱红标注 / 对白条(打字机) / 右侧王梓表情。
//
// 场景图不是 raster 插画，是 HTML 里用内联 SVG 画的（这一关没有现成 art）。
// 导出流程：把那段 SVG 单独放进一个 1040×330 的页面 → headless 截 2 倍图 → 裁成 2080×660
// → Image/StartUI/lv4_scene.png。Dora 里当普通贴图用。
//
// 标注里有两处不能只靠方块：
//   ① 接递通报的两条虚线箭头 → 一个静态 DrawNode（画一次，不 clear）
//   ② 烽数分级 → 一张小卡片（底板 + 三行 + 脚注）
import { bindSkipP } from 'Script/SkipKey';
import { Color, Director, DrawNode, KeyName, Label, Node, Rect, Size, Sprite, Vec2 } from 'Dora';
import { H, createSceneFrame } from 'Script/SceneFrame';
import { playBgm } from 'Script/Bgm';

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

type PreLine = { t: string; mark: string; face: string };

/* 台词：台词本 四·敌台 01–06，改口语（文言与术语都拆成了动作和例子） */
const LINES: PreLine[] = [
	{ t: '城墙上凸出来这些，叫敌台。一共十二座。', mark: 'turret', face: 'wave' },
	{ t: '它们是空心的。人能进去，兵器也能存进去。凸出去，才看得见两边。', mark: 'hollow', face: 'dot' },
	{ t: '传消息全靠它们。白天烧烟，夜里举火，一座接一座。', mark: 'smoke', face: 'curvy' },
	{ t: '这规矩叫「接递通报」。我这儿冒烟，你看见，你再冒。', mark: 'relay', face: 'dot' },
	{ t: '烽数还分等级。一二百人点一烽，一万人点五烽，烧几股烟，就是来了多少人。', mark: 'grade', face: 'dot' },
	{ t: '敌人真到的那天，抢的就是这一串烟的时间。来体验一下吧。', mark: '', face: 'wave' },
];

export function startLevel4Pre(onDone: () => void, startAt?: number): PreLineScene {
	playBgm('Audio/bgm_talk.wav');   // 对话页共用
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

	/* ══════════ 纸底 + 页眉 ══════════ */
	img(root, S + 'lv2_paper.png', 0, 0, W, H + 4);
	block(root, 56, 44, W - 112, 1.5, C_INK, 0.55);
	const hd = label(root, FONT_B, 18, C_INK2, 56, 68, 0, 0.4);
	hd.text = '四 · 敌台　关前';

	/* ══════════ 场景图 ══════════ */
	const SC_X = 120, SC_Y = 104, SC_W = 1040, SC_H = 330;
	block(root, SC_X + 9, SC_Y + 9, SC_W, SC_H, C_INK, 0.9);
	img(root, S + 'lv4_scene.png', SC_X, SC_Y, SC_W, SC_H);
	block(root, SC_X, SC_Y, SC_W, 3, C_INK, 1);
	block(root, SC_X, SC_Y + SC_H - 3, SC_W, 3, C_INK, 1);
	block(root, SC_X, SC_Y, 3, SC_H, C_INK, 1);
	block(root, SC_X + SC_W - 3, SC_Y, 3, SC_H, C_INK, 1);
	block(root, SC_X - 3, SC_Y - 3, 74, 30, C_VERM, 1);
	label(root, FONT_B, 17, C_CARD, SC_X + 14, SC_Y + 24, 0, 1.6).text = '图一';

	/* ══════════ 标注 ══════════ */
	const markKeys = ['turret', 'hollow', 'smoke', 'relay', 'grade'];
	const marks: Record<string, Node.Type[]> = { turret: [], hollow: [], smoke: [], relay: [], grade: [] };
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

	// ① 敌台：框住中间那座
	mFrame('turret', 440, 92, 182, 108, 1);
	mTip('turret', 196, 92, '敌台', '凸出去，才看得见两边');

	// ② 空心：门洞 + 上层
	mFrame('hollow', 502, 162, 56, 38, 1);
	mFrame('hollow', 466, 104, 128, 44, 1);
	mTip('hollow', 214, 192, '门里能进人', '上头那层存兵器');

	// ③ 昼烟夜火：框住烟柱
	mFrame('smoke', 486, 8, 106, 96, 1);
	mTip('smoke', 604, 26, '白天烧烟', '夜里举火');

	// ④ 接递通报：两条虚线箭头（静态 DrawNode，画一次不 clear）
	//    HTML 是 SVG path + marker，这里用「沿直线撒短段 + 两条斜线做箭头」逼近
	const relayDn = DrawNode()!;
	relayDn.addTo(root);
	const dashLine = (x0: number, y0: number, x1: number, y1: number): void => {
		const dx = x1 - x0, dy = y1 - y0;
		const len = Math.sqrt(dx * dx + dy * dy);
		const ux = dx / len, uy = dy / len;
		const seg = 8, gap = 6;
		for (let d = 0; d + seg < len; d += seg + gap) {
			relayDn.drawSegment(
				Vec2(SC_X + x0 + ux * d, H - (SC_Y + y0 + uy * d)),
				Vec2(SC_X + x0 + ux * (d + seg), H - (SC_Y + y0 + uy * (d + seg))),
				1.2, Color(163, 59, 42, 235),
			);
		}
		// 箭头：末端两条斜线
		const ax = x1, ay = y1;
		for (const s of [-1, 1]) {
			const ang = Math.atan2(uy, ux) + Math.PI + s * 0.42;
			relayDn.drawSegment(
				Vec2(SC_X + ax, H - (SC_Y + ay)),
				Vec2(SC_X + ax + Math.cos(ang) * 11, H - (SC_Y + ay + Math.sin(ang) * 11)),
				1.2, Color(163, 59, 42, 235),
			);
		}
	};
	dashLine(206, 148, 452, 130);
	dashLine(608, 130, 838, 146);
	mk('relay', relayDn);
	mTip('relay', 322, 242, '一座接一座', '我冒烟，你看见，你再冒');

	// ⑤ 烽数分级：一张小卡（底板 + 三行 + 脚注）
	const CX = 672, CY = 22, CW = 268, CH = 140;
	mBlock('grade', CX + 4, CY + 4, CW, CH, C_INK, 0.28);
	mBlock('grade', CX, CY, CW, CH, C_CARD, 0.98);
	mFrame('grade', CX, CY, CW, CH, 1);
	const gk = label(root, FONT_B, 13, C_VERM, SC_X + CX + 14, SC_Y + CY + 24, 0, 2.8);
	gk.text = '烽 数';
	mk('grade', gk);
	const rows: [string, string][] = [['一', '一二百人'], ['三', '数千人'], ['五', '上万人']];
	for (let i = 0; i < 3; i++) {
		const ry = CY + 36 + i * 24;
		const n = label(root, FONT_B, 16, C_VERM, SC_X + CX + 16, SC_Y + ry + 16, 0, 0.4);
		n.text = rows[i][0];
		mk('grade', n);
		const u = label(root, FONT_R, 15, C_INK, SC_X + CX + 42, SC_Y + ry + 16, 0, 0.4);
		u.text = '烽';
		mk('grade', u);
		const v = label(root, FONT_R, 15, C_INK, SC_X + CX + 72, SC_Y + ry + 16, 0, 0.2);
		v.text = rows[i][1];
		mk('grade', v);
	}
	mBlock('grade', CX + 14, CY + 118, CW - 28, 1, C_INK, 0.16);
	const fn = label(root, FONT_R, 11.5, C_MUTE, SC_X + CX + 14, SC_Y + CY + 132, 0, 0.2);
	fn.text = '烧几股烟，就是来了多少人';
	mk('grade', fn);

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
	cap.text = '永昌堡 · 城墙与敌台（示意）';

	block(root, 0, 700, W, 1.5, C_INK, 0.5);
	const foot = label(root, FONT_R, 13, Color(36, 73, 70, 120), 120, 742, 0, 1.2);
	foot.text = '永昌堡 · 嘉靖四十年 · 五月 · 夜尽';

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
		textA = 0;             // 新的一句从透明淡进来
		for (let n = 0; n < textLen; n++) { txChars[n].opacity = 0; }
		const a = i + 1;
		seqLb.text = (a < 10 ? '0' : '') + a + ' / ' + LINES.length.toString();
		curMark = L.mark;      // 标注的显隐交给淡入淡出（见 update）
		for (const k in faces) { faces[k].visible = (k === L.face); }
		tipLb.text = (i === LINES.length - 1) ? '点击开始　P 跳过' : '点击继续　P 跳过';
	};

	const finishTyping = (): void => {
		typing = false;
		typed = textLen;
		for (let n = 0; n < textLen; n++) { txChars[n].visible = true; }
	};

	const endAll = (): void => {
		if (state >= 2) { return; }
		state = 2;
		frame.destroy();
		onDone();
	};

	const tap = (): void => {
		if (state !== 0) { return; }
		if (idx < 0) { showLine(0); return; }
		if (typing) { finishTyping(); return; }
		if (idx + 1 < LINES.length) { nextIdx = idx + 1; fadeOut = 0.14; return; }
		if (!done) { done = true; endAll(); }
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
			const target = (k === curMark) ? 1 : 0;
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

	return {
		root: root,
		close: (): void => { frame.destroy(); },
		isDone: (): boolean => state === 2,
	};
}

export type PreLineScene = {
	root: Node.Type;
	close: () => void;
	isDone: () => boolean;
};
