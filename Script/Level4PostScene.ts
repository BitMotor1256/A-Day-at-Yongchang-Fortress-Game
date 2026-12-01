// 第四关 · 关后科普页
// 版式对齐 03-界面与版式/第四关-关后页.html：页眉 / 场景图(带「图一」角标) /
// 按句切换的朱红标注 / 对白条(打字机) / 右侧王梓表情。
//
// 骨架和第三关那页（Level3PostScene）完全一致，三处不同：
//   ① 场景图换成 lv4_night.png（城墙夜景，九座敌台全亮）
//   ② 标注 4 组（all/count/chain/dawn）
//   ③ 台词 6 句，最长 42 字 → 正文逐字 Label 按「行×列」排位
//
// 场景图是**预渲染**的：设计稿 _bake_lv4post.html → headless 2 倍图 → lv4_night.png。
// 不要在引擎里手绘 —— 逐笔临摹等于重做一遍美术，颜色和比例必然走样。
import { bindSkipP } from 'Script/SkipKey';
import { Color, Director, KeyName, Label, Node, Size, Sprite, Vec2 } from 'Dora';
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

type PostLine = { t: string; mark: string; face: string };

/* 台词：按「先说你干了什么 → 再讲这件事的道理 → 落到史实 → 收个玩笑并转场」排 */
const LINES: PostLine[] = [
	{ t: '跑得挺快啊你。十二个，一个没落下。', mark: 'all', face: 'laugh' },
	{ t: '我爷说他小时候碰上一回。就这个架势，满墙都是火。城底下看的人，腿肚子直转筋。', mark: 'count', face: 'curvy' },
	{ t: '其实那火不是给城里看的。给对面那座看的——它瞅见这边冒烟，才跟着冒。', mark: 'chain', face: 'dot' },
	{ t: '所以断一座就完了。后面那座等着看呢，看不见，它就不冒——一串全停了。', mark: 'chain', face: 'dot' },
	{ t: '这城是嘉靖三十七年修的，修了三年呢。修好以后，倭寇真来过，但没进来。', mark: 'dawn', face: 'wave' },
	{ t: '烟传得再快，也快不过两条腿。等它传到城里，咱俩早进去了。接下来，我们去看看瓮城。', mark: 'dawn', face: 'smile' },
];

export type Level4PostOpts = { onDone: (this: void) => void };
export type Level4Post = { destroy: () => void };

export function startLevel4Post(opts: Level4PostOpts): Level4Post {
	playBgm('Audio/bgm_talk.wav');   // 对话页共用
	Director.clearColor = C_PAGE;
	const frame = createSceneFrame(0.18);   // 这页没有 HUD，允许上下裁 18%
	const root = frame.inner;

	/* ── 小工具：一律「左上原点、Y 向下」 ── */
	const block = (
		p: Node.Type, x: number, y: number, w: number, h: number,
		c: Color.Type, a: number,
	): Sprite.Type => {
		const s = Sprite(S + 'white.png')!;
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
	// Dora 的 string 是 UTF-8 字节串：逐字拆必须按首字节判断长度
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
	img(root, S + 'lv2_paper.png', 0, 0, W, H + 4);   // 网点纸（全系列共用）
	block(root, 56, 44, W - 112, 1.5, C_INK, 0.55);
	const hd = label(root, FONT_B, 18, C_INK2, 56, 68, 0, 0.4);
	hd.text = '四 · 敌台　关后';

	/* ══════════ 场景图 ══════════ */
	const SC_X = 120, SC_Y = 104, SC_W = 1040, SC_H = 330;
	block(root, SC_X + 9, SC_Y + 9, SC_W, SC_H, C_INK, 0.9);   // 硬投影：必须在贴图之前
	img(root, S + 'lv4_night.png', SC_X, SC_Y, SC_W, SC_H);
	block(root, SC_X, SC_Y, SC_W, 3, C_INK, 1);
	block(root, SC_X, SC_Y + SC_H - 3, SC_W, 3, C_INK, 1);
	block(root, SC_X, SC_Y, 3, SC_H, C_INK, 1);
	block(root, SC_X + SC_W - 3, SC_Y, 3, SC_H, C_INK, 1);
	block(root, SC_X - 3, SC_Y - 3, 74, 30, C_VERM, 1);
	label(root, FONT_B, 17, C_CARD, SC_X + 14, SC_Y + 24, 0, 1.6).text = '图一';

	/* ══════════ 标注：按句切换 ══════════
	   坐标全部按「场景图内」给（和设计稿一致），函数里统一加 SC_X / SC_Y。 */
	const markKeys = ['all', 'count', 'chain', 'dawn'];
	const marks: Record<string, Node.Type[]> = { all: [], count: [], chain: [], dawn: [] };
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
	// 朱红标签：大字 + 一行小字，宽度按字数估（Dora 没有 measure）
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

	// ① 全亮：框住中间三座
	mFrame('all', 424, 36, 200, 118, 1);
	mTip('all', 640, 54, '十二座，全点着了', '一座没断');

	// ② 烽数＝人数：一张小卡，摆在右上
	mBlock('count', 682, 22, 250, 96, C_INK, 0.88);
	mBlock('count', 686, 26, 242, 88, C_CARD, 0.99);
	mFrame('count', 686, 26, 242, 88, 1);
	const ck = label(root, FONT_B, 14, C_VERM, SC_X + 702, SC_Y + 48, 0, 1.6);
	ck.text = '你点着的';
	mk('count', ck);
	const cb = label(root, FONT_R, 16, C_INK, SC_X + 702, SC_Y + 78, 0, 0.4);
	cb.text = '十二股烟，就是十二句「来了」';
	mk('count', cb);
	const cn = label(root, FONT_R, 13, Color(126, 142, 128, 255), SC_X + 702, SC_Y + 102, 0, 0.2);
	cn.text = '烧几股，就是来了多少人';
	mk('count', cn);

	// ③ 接力：两段箭头（Dora 画不了虚线，用短折线拼）
	const arrow = (k: string, x0: number, y0: number, x1: number, y1: number): void => {
		const N = 11;
		for (let i = 0; i < N; i++) {
			const t0 = i / N, t1 = (i + 0.55) / N;
			const ax = x0 + (x1 - x0) * t0, ay = y0 + (y1 - y0) * t0;
			const bx = x0 + (x1 - x0) * t1, by = y0 + (y1 - y0) * t1;
			const len = Math.sqrt((bx - ax) * (bx - ax) + (by - ay) * (by - ay));
			const ang = Math.atan2(by - ay, bx - ax);
			mBlock(k, ax, ay, len, 3, C_VERM, 0.85);
			marks[k][marks[k].length - 1]!.angle = ang * 180 / Math.PI;
		}
	};
	arrow('chain', 150, 132, 512, 96);
	arrow('chain', 528, 96, 896, 132);
	mTip('chain', 302, 250, '一句接一句', '传到城里，援兵才出得动');

	// ④ 天亮
	mFrame('dawn', 24, 16, 190, 64, 1);
	mTip('dawn', 118, 34, '这一夜守住了', '天快亮了');

	// 淡入淡出：标注 0.38s 过渡，正文 0.14s 出 / 0.20s 入
	let textA = 1;
	let fadeOut = 0;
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

	/* 正文：逐字常驻 Label + 手工换行。
	   改一整块 Label 的 text 会重建纹理、打字时字会抖（Dialogue.ts 踩过），
	   所以一个字一个 Label，打字只是切 visible。 */
	const TX_SIZE = 32, TX_STEP = TX_SIZE * 0.78 + 1, TX_LINE = TX_SIZE + 14;
	const TX_COLS = Math.floor((SAY_W - 68) / TX_STEP);
	const TX_N = TX_COLS * 3;
	const txChars: Label.Type[] = [];
	for (let i = 0; i < TX_N; i++) {
		const lb = label(root, FONT_R, TX_SIZE, C_INK, 156, 618, 0, 0.4);
		lb.visible = false;
		txChars.push(lb);
	}
	const seqLb = label(root, FONT_R, 15, Color(76, 99, 87, 190), 842, 548, 1, 0);
	const tipLb = label(root, FONT_R, 16, Color(36, 73, 70, 175), 842, 690, 1, 0);
	tipLb.text = '点击继续　P 跳过';

	const cap = label(root, FONT_R, 16, Color(76, 99, 87, 210), 756, 462, 1, 0.6);
	cap.text = '永昌堡 · 城墙上的一夜（示意）';

	block(root, 0, 700, W, 1.5, C_INK, 0.5);
	const foot = label(root, FONT_R, 13, Color(36, 73, 70, 120), 120, 742, 0, 1.2);
	foot.text = '永昌堡 · 嘉靖四十年 · 城墙 · 夜';

	/* ══════════ 王梓：表情叠着切 ══════════ */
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
		const L = LINES[i]!;
		const chars = toChars(L.t);
		textLen = Math.min(TX_N, chars.length);
		for (let n = 0; n < TX_N; n++) {
			const lb = txChars[n]!;
			if (n < textLen) {
				const col = n % TX_COLS;
				const row = Math.floor(n / TX_COLS);
				lb.text = chars[n]!;
				lb.position = Vec2(156 + col * TX_STEP, H - (618 + row * TX_LINE) + TX_SIZE);
				lb.visible = false;
			} else {
				lb.visible = false;
			}
		}
		textA = 0;
		for (let n = 0; n < textLen; n++) { txChars[n]!.opacity = 0; }
		const a = i + 1;
		seqLb.text = (a < 10 ? '0' : '') + a + ' / 0' + LINES.length;
		curMark = L.mark;
		faces['laugh']!.visible = (L.face === 'laugh');
		faces['curvy']!.visible = (L.face === 'curvy');
		faces['dot']!.visible = (L.face === 'dot');
		faces['wave']!.visible = (L.face === 'wave');
		faces['smile']!.visible = (L.face === 'smile');
		tipLb.text = (i === LINES.length - 1) ? '点击收尾　P 跳过' : '点击继续　P 跳过';
	};

	const finishTyping = (): void => {
		typing = false;
		typed = textLen;
		for (let n = 0; n < textLen; n++) { txChars[n]!.visible = true; }
	};

	const endAll = (): void => {
		if (state >= 2) { return; }
		state = 2;
		frame.destroy();
		opts.onDone();
	};

	const tap = (): void => {
		if (state !== 0) { return; }
		if (idx < 0) { showLine(0); return; }
		if (typing) { finishTyping(); return; }
		if (idx + 1 < LINES.length) { nextIdx = idx + 1; fadeOut = 0.14; return; }
		if (!done) { done = true; endAll(); }
	};

	frame.input.onTapped((): boolean => { tap(); return true; });

	showLine(0);
	state = 0;

	bindSkipP(root, (): number => born, (): void => { endAll(); });
	root.onKeyDown((key: KeyName): boolean => {
		if (key === KeyName.Space || key === KeyName.Return) { tap(); return true; }
		return false;
	});

	/* ══════════ 每帧 ══════════ */
	const update = (dt: number): void => {
		time += dt;
		born += dt;
		const bob = Math.sin(time * 1.5) * 2.4;
		const sway = typing ? Math.sin(time * 11) * 1.1 : 0;
		for (const k of ['smile', 'laugh', 'dot', 'wave', 'curvy']) {
			const sp = faces[k]!;
			if (!sp.visible) { continue; }
			sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob);
		}
		for (const k of markKeys) {
			const target = (k === curMark) ? 1 : 0;
			const step = dt / 0.38;
			if (markA[k]! < target) { markA[k] = Math.min(target, markA[k]! + step); }
			else if (markA[k]! > target) { markA[k] = Math.max(target, markA[k]! - step); }
			const a = markA[k]!;
			for (const sp of marks[k]!) {
				sp.opacity = a;
				sp.visible = a > 0.01;
			}
		}
		if (fadeOut > 0) {
			fadeOut -= dt;
			textA = Math.max(0, fadeOut / 0.14);
			for (let n = 0; n < textLen; n++) { txChars[n]!.opacity = textA; }
			if (fadeOut <= 0 && nextIdx >= 0) {
				const n2 = nextIdx;
				nextIdx = -1;
				showLine(n2);
			}
			return;
		}
		if (textA < 1) {
			textA = Math.min(1, textA + dt / 0.20);
			for (let n = 0; n < textLen; n++) { txChars[n]!.opacity = textA; }
		}
		if (!typing || idx < 0) { return; }
		typed += dt * 31;
		if (typed >= textLen) { finishTyping(); return; }
		const n = Math.floor(typed);
		for (let k = 0; k < n; k++) { txChars[k]!.visible = true; }
	};
	root.schedule((dt: number): boolean => { update(dt); return false; });

	print('[Level4Post] 关后页（贴图版）');
	return {
		destroy: (): void => { frame.destroy(); },
	};
}
