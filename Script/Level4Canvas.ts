// 第四关 · 画面层（nvg 一比一重制）
//
// 之前用 DrawNode 拼图元，做不到一比一：它没有渐变、没有裁剪、没有描边文字，
// 凹多边形的三角化还会出错。这里换成官方推荐的「节点 onRender + nvg」：
//
//   nvg.ApplyTransform(node)  →  原点在节点左下角、x 向右、y 向上
//   之后所有绘制只差一个 Y(v) = H - v，HTML 里的 canvas 调用可以逐句直译。
//
// 每个函数对应 HTML 里的同名函数，数值照抄，不再"凭感觉调"。
import { Color, Director, KeyName, Label, Node, Size, Sprite, Vec2 } from 'Dora';

type NvgFn = (...args: unknown[]) => void;
type NvgModule = { [k: string]: NvgFn };
declare const require: (m: string) => unknown;
const nvg = require('nvg') as NvgModule;

const W = 1280, H = 800;

/* ══════════ 版面（HTML 第 90–96 行） ══════════ */
export const HDR_T = 18, HDR_B = 68;
export const PLAY = { x: 112, y: 86, w: 1056, h: 514 };
export const BAND = { y: 614, h: 186 };
const PW = PLAY.x + PLAY.w;

/* ══════════ 世界 ══════════ */
export const GROUND = 486;
export const HERO_X = 400;
const TOWER_W = 122, TOWER_H = 160;

/* 色表：和 HTML 的 C 一一对应 */
const C = {
	paper: Color(237, 227, 200, 255),
	paper2: Color(243, 234, 211, 255),
	sand: Color(212, 203, 171, 255),
	sandL: Color(227, 218, 186, 255),
	sandD: Color(197, 188, 156, 255),
	seam: Color(168, 159, 127, 255),
	teal: Color(90, 121, 104, 255),
	ink: Color(36, 73, 70, 255),
	deep: Color(23, 51, 48, 255),
	verm: Color(163, 59, 42, 255),
	gold: Color(176, 138, 66, 255),
	amber: Color(214, 150, 70, 255),
	ember: Color(236, 168, 84, 255),
	night: Color(26, 40, 48, 255),
};

const clamp = (v: number, a: number, b: number): number => (v < a ? a : (v > b ? b : v));
/** HTML 的 alpha 是 0–1，Dora 的 Color 第 4 参是 0–255 */
const rgb = (c: Color.Type, a: number): Color.Type => Color(c.r, c.g, c.b, Math.round(clamp(a, 0, 1) * 255));
const mix = (a: Color.Type, b: Color.Type, t: number): Color.Type =>
	Color(a.r + (b.r - a.r) * t, a.g + (b.g - a.g) * t, a.b + (b.b - a.b) * t, 255);

/* HTML 坐标 → nvg 坐标（nvg 这里是 y 向上） */
const Y = (v: number): number => H - v;

/* ══════════ 状态形状（由 Level4Play 传进来） ══════════ */
export type Frame = {
	scroll: number;
	night: number;          // 0 = 白天，1 = 全黑
	flash: number;          // 点台的光爆
	shake: number;
	hit: number;      // 0..1，撞击的朱红放射线
	hero: { x: number; y: number; torch: number };
	towers: { i: number; x: number; lit: number; burned: boolean; pop: number }[];
	arrows: { x: number; y: number }[];
	picks: { x: number; taken: boolean }[];
	parts: { x: number; y: number; r: number; life: number; max: number; c: Color.Type }[];
	time: number;           // uiT，给火苗摆动
	heroFrame: number;      // 0..3，跑动帧
};

export type Canvas = {
	node: Node.Type;
	/** 在 onRender 里调用 */
	paint: (f: Frame) => void;
	destroy: () => void;
};

/* 山脊高度函数（HTML 的同名函数，数值一致） */
function ridgeH(u: number, seed: number): number {
	const big = Math.sin(u * 0.0029 + seed);
	const sp = 1 - Math.abs(Math.sin(u * 0.0061 + seed * 1.7));
	const det = Math.sin(u * 0.0173 + seed * 4.1);
	return clamp(0.46 + 0.26 * big + 0.34 * sp + 0.05 * det, 0.04, 1);
}

export function createCanvas(parent: Node.Type): Canvas {
	/* 王梓四帧：nvg 贴图必须给明确尺寸（CreateImage(w,h,path)），0,0 读不到文件尺寸 */
	/* 告急牌上的字：ffmpeg 烘成 PNG（路径里的冒号要转义，否则 fontconfig 失败、全是豆腐） */
	const warnImg = (nvg.CreateImage as NvgFn)(260, 52, 'Image/StartUI/warn_plate.png');
	const heroImgs: unknown[] = [];
	for (let i = 0; i < 4; i++) {
		heroImgs.push((nvg.CreateImage as NvgFn)(144, 138, 'Image/wz_run/d' + i + '.png'));
	}
	const node = Node();
	node.size = Size(W, H);
	node.anchor = Vec2(0, 0);
	node.position = Vec2(0, 0);
	node.addTo(parent);

	/* ── 通用助手：全部用 HTML 坐标（y 向下）书写，内部换一次 Y() ── */
	const rect = (x: number, y: number, w: number, h: number, c: Color.Type): void => {
		nvg.BeginPath(); nvg.Rect(x, Y(y + h), w, h); nvg.FillColor(c); nvg.Fill();
	};
	const strokeRect = (x: number, y: number, w: number, h: number, c: Color.Type, lw: number): void => {
		nvg.BeginPath(); nvg.Rect(x, Y(y + h), w, h); nvg.StrokeColor(c); nvg.StrokeWidth(lw); nvg.Stroke();
	};
	const circle = (x: number, y: number, r: number, c: Color.Type): void => {
		nvg.BeginPath(); nvg.Circle(x, Y(y), r); nvg.FillColor(c); nvg.Fill();
	};
	const ring = (x: number, y: number, r0: number, r1: number, c: Color.Type): void => {
		nvg.BeginPath(); nvg.Circle(x, Y(y), r0); nvg.StrokeColor(c); nvg.StrokeWidth(r1 - r0); nvg.Stroke();
	};
	const ellipse = (x: number, y: number, rx: number, ry: number, c: Color.Type): void => {
		nvg.BeginPath(); nvg.Ellipse(x, Y(y), rx, ry); nvg.FillColor(c); nvg.Fill();
	};
	const line = (x1: number, y1: number, x2: number, y2: number, c: Color.Type, lw: number): void => {
		nvg.BeginPath(); nvg.MoveTo(x1, Y(y1)); nvg.LineTo(x2, Y(y2));
		nvg.StrokeColor(c); nvg.StrokeWidth(lw); nvg.Stroke();
	};
	/* 文字：nvg 的坐标系被翻转了一次，字会上下颠倒；局部再翻一次扳回来 */
	const text = (s: string, x: number, y: number, size: number, c: Color.Type, bold: boolean, ls: number, align: string): void => {
		nvg.Save();
		nvg.Translate(x, Y(y));
		nvg.Scale(1, -1);
		nvg.FontFace(bold ? 'Font/SourceHanSerifSC-SemiBold.ttf' : 'Font/SourceHanSerifSC-Regular.ttf');
		nvg.FontSize(size);
		nvg.TextAlign(align === 'center' ? 'Center' : (align === 'right' ? 'Right' : 'Left'), 'Baseline');
		nvg.TextLetterSpacing(ls);
		nvg.FillColor(c);
		nvg.Text(0, 0, s);
		nvg.TextLetterSpacing(0);
		nvg.Restore();
	};
	const poly = (pts: [number, number][], c: Color.Type): void => {
		nvg.BeginPath();
		for (let i = 0; i < pts.length; i++) {
			const p = pts[i]!;
			if (i === 0) { nvg.MoveTo(p[0], Y(p[1])); } else { nvg.LineTo(p[0], Y(p[1])); }
		}
		nvg.ClosePath(); nvg.FillColor(c); nvg.Fill();
	};
	const polyline = (pts: [number, number][], lw: number, c: Color.Type, closed: boolean): void => {
		nvg.BeginPath();
		for (let i = 0; i < pts.length; i++) {
			const p = pts[i]!;
			if (i === 0) { nvg.MoveTo(p[0], Y(p[1])); } else { nvg.LineTo(p[0], Y(p[1])); }
		}
		if (closed) { nvg.ClosePath(); }
		nvg.StrokeColor(c); nvg.StrokeWidth(lw); nvg.LineJoin('Round'); nvg.Stroke();
	};
	/* 网点：漫画阴影的基本手段 */
	const halftone = (x: number, y: number, w: number, h: number, c: Color.Type, a: number, r0: number, r1: number, step: number): void => {
		for (let yy = y; yy < y + h; yy += step) {
			const k = (yy - y) / Math.max(1, h);
			const rr = r0 + (r1 - r0) * k;
			if (rr <= 0.25) { continue; }
			for (let xx = x; xx < x + w; xx += step) { circle(xx + step / 2, yy + step / 2, rr, rgb(c, a)); }
		}
	};

	/* ══════════ drawSky ══════════ */
	const drawSky = (f: Frame): void => {
		const n = f.night;
		/* 黄昏：上淡下暖，再被夜色压一档（HTML 是三段线性渐变） */
		const g = nvg.LinearGradient(0, Y(PLAY.y), 0, Y(GROUND),
			mix(C.paper2, C.night, n * 0.55), mix(mix(C.sand, C.gold, 0.30), C.night, n * 0.38));
		nvg.BeginPath(); nvg.Rect(PLAY.x, Y(GROUND), PLAY.w, GROUND - PLAY.y);
		nvg.FillPaint(g); nvg.Fill();

		/* 日 / 月 */
		const sunX = 920 - f.scroll * 0.04, sunY = 210 - n * 70;
		if (sunX > PLAY.x - 120) {
			circle(sunX, sunY, 62, rgb(C.paper2, 0.16 * (1 - n * 0.6)));
			circle(sunX, sunY, 26, rgb(mix(C.paper2, C.gold, 0.22), 0.96 - n * 0.35));
			ring(sunX, sunY, 25, 2, rgb(C.ink, 0.26));
		}

		/* 远山两层 */
		for (let L = 0; L < 2; L++) {
			const baseY = 380 + L * 46;
			const amp = 120 - L * 40;
			const cc = L === 0
				? mix(mix(C.sandD, C.teal, 0.16), C.night, n * 0.5)
				: mix(mix(C.sandD, C.deep, 0.10), C.night, n * 0.45);
			const ridge: [number, number][] = [];
			for (let x = PLAY.x; x <= PW; x += 8) {
				const u = x + f.scroll * (0.10 + L * 0.08);
				ridge.push([x, baseY - ridgeH(u, L * 2.3) * amp]);
			}
			nvg.BeginPath();
			nvg.MoveTo(PLAY.x, Y(baseY));
			for (const p of ridge) { nvg.LineTo(p[0], Y(p[1])); }
			nvg.LineTo(PW, Y(GROUND)); nvg.LineTo(PLAY.x, Y(GROUND)); nvg.ClosePath();
			nvg.FillColor(rgb(cc, 0.92)); nvg.Fill();
			nvg.StrokeColor(rgb(C.ink, L === 0 ? 0.34 : 0.55));
			nvg.StrokeWidth(L === 0 ? 2.2 : 3); nvg.Stroke();
		}

		/* 远景敌台剪影（视差 0.35） */
		{
			const par = 0.35, stepW = 620, base = GROUND - 92;
			const off = (f.scroll * par) % stepW;
			const cSil = rgb(mix(C.sandD, C.ink, 0.22), 0.75);
			for (let i = -1; i < 4; i++) {
				const x = PLAY.x + i * stepW - off + 120;
				if (x < PLAY.x - 120 || x > PW + 120) { continue; }
				const w = 46, hh = 54;
				poly([[x + 5, base], [x - 2, base - hh], [x + w + 2, base - hh], [x + w - 5, base]], cSil);
				rect(x + 4, base - hh - 8, 14, 9, cSil);
				rect(x + 26, base - hh - 8, 14, 9, cSil);
			}
		}

		/* 星 */
		if (n > 0.25) {
			const sa = Math.min(1, (n - 0.25) / 0.5);
			for (let i = 0; i < 46; i++) {
				const sx0 = ((i * 137.5 + 40 - f.scroll * 0.04) % (PLAY.w + 80) + PLAY.w + 80) % (PLAY.w + 80);
				const sy0 = PLAY.y + 18 + ((i * 71) % 190);
				circle(PLAY.x + sx0, sy0, (i % 5 === 0) ? 1.7 : 1.0, rgb(C.paper2, 0.9 * sa));
			}
		}

		/* 云 */
		for (let i = 0; i < 3; i++) {
			const cx = ((i * 520 - f.scroll * 0.05) % 1500 + 1500) % 1500 - 200;
			if (cx < PLAY.x - 200 || cx > PW + 200) { continue; }
			ellipse(cx, 150 + i * 34, 120, 13, rgb(C.paper2, 0.45));
			ellipse(cx + 70, 146 + i * 34, 78, 9, rgb(C.paper2, 0.40));
		}
	};

	/* ══════════ drawRoad ══════════ */
	const drawRoad = (f: Frame): void => {
		rect(PLAY.x, GROUND, PLAY.w, PLAY.y + PLAY.h - GROUND, mix(C.sandL, C.night, f.night * 0.34));
		for (let y = GROUND + 34; y < PLAY.y + PLAY.h; y += 34) {
			line(PLAY.x, y, PW, y, rgb(C.seam, 0.5), 1.6);
		}
		for (let r = 0, y = GROUND + 34; y < PLAY.y + PLAY.h; y += 34, r++) {
			const o = ((r * 46) - (f.scroll % 92));
			for (let x = PLAY.x + o - 92; x < PW; x += 92) {
				line(x, y, x, y + 34, rgb(C.seam, 0.34), 1.4);
			}
		}
		line(PLAY.x, GROUND, PW, GROUND, rgb(C.ink, 0.92), 5);
		halftone(PLAY.x, GROUND + 4, PLAY.w, 46, C.deep, 0.10, 1.6, 0.4, 12);
	};

	/* ══════════ drawTowers ══════════ */
	const drawTowers = (f: Frame): void => {
		const n = f.night;
		for (const t of f.towers) {
			const x = t.x - f.scroll;
			if (x < PLAY.x - 200 || x > PW + 200) { continue; }
			const top = GROUND - TOWER_H, w = TOWER_W;

			/* 台身梯形 */
			poly([[x + 8, GROUND], [x - 6, top + 16], [x + w + 6, top + 16], [x + w - 8, GROUND]],
				mix(C.sandL, C.night, n * 0.32));
			polyline([[x + 8, GROUND], [x - 6, top + 16], [x + w + 6, top + 16], [x + w - 8, GROUND]], 4, rgb(C.ink, 0.95), true);

			/* 火焰：画在女儿墙之前，垛口才能挡住火根 */
			/* 点着了 */
			if (t.lit > 0) {
				const fade = Math.min(1, t.lit / 2.4);
				const fx = x + w / 2, fy = top - 26;
				circle(fx, fy, 150 * 0.5, rgb(C.ember, 0.10 * fade));
				circle(fx, fy, 150 * 0.3, rgb(C.amber, 0.16 * fade));
				const fl = 12 + Math.sin(f.time * 11 + t.i) * 4;
				nvg.BeginPath();
				nvg.MoveTo(fx - 12, Y(fy + 18));
				nvg.QuadTo(fx - 14, Y(fy - fl), fx, Y(fy - fl * 2.1));
				nvg.QuadTo(fx + 14, Y(fy - fl), fx + 12, Y(fy + 18));
				nvg.ClosePath();
				nvg.FillColor(rgb(C.ember, 0.96)); nvg.Fill();
				nvg.StrokeColor(rgb(C.ink, 0.9)); nvg.StrokeWidth(3); nvg.Stroke();
			}

			/* 女儿墙 + 三垛口 */
			const capC = mix(C.sandL, C.paper2, 0.5);
			rect(x - 6, top, w + 12, 18, capC);
			strokeRect(x - 6, top, w + 12, 18, rgb(C.ink, 0.95), 4);
			for (let i = 0; i < 3; i++) {
				rect(x + 2 + i * 40, top - 16, 26, 18, capC);
				strokeRect(x + 2 + i * 40, top - 16, 26, 18, rgb(C.ink, 0.95), 3.4);
			}

			/* 右侧网点阴影 */
			halftone(x + w * 0.52, top + 20, w * 0.5, GROUND - top - 22, C.deep, 0.13, 1.8, 0.5, 11);

			/* 门洞：矩形 + 半圆拱 */
			nvg.BeginPath();
			nvg.MoveTo(x + w / 2 - 16, Y(GROUND));
			nvg.LineTo(x + w / 2 - 16, Y(GROUND - 34));
			nvg.QuadTo(x + w / 2, Y(GROUND - 58), x + w / 2 + 16, Y(GROUND - 34));
			nvg.LineTo(x + w / 2 + 16, Y(GROUND));
			nvg.ClosePath();
			nvg.FillColor(rgb(C.deep, 0.9)); nvg.Fill();
			nvg.StrokeColor(rgb(C.ink, 0.95)); nvg.StrokeWidth(3); nvg.Stroke();

			/* 点火冲击星 */
			if (t.pop > 0) {
				const R0 = 46 + (1 - t.pop) * 40;
				nvg.BeginPath();
				for (let k = 0; k < 16; k++) {
					const a = (k / 16) * Math.PI * 2;
					const rr = (k % 2 === 0) ? R0 : R0 * 0.42;
					const px = x + w / 2 + Math.cos(a) * rr, py = top - 20 + Math.sin(a) * rr * 0.86;
					if (k === 0) { nvg.MoveTo(px, Y(py)); } else { nvg.LineTo(px, Y(py)); }
				}
				nvg.ClosePath();
				nvg.FillColor(rgb(C.ember, t.pop * 0.55)); nvg.Fill();
			}
		}

		/* 终点旗 */
		const gx = 520 + 11 * 2440 + 40 - f.scroll;
		if (gx < PW + 120 && gx > PLAY.x - 120) {
			line(gx, GROUND, gx, GROUND - 250, C.ink, 4);
			poly([[gx, GROUND - 250], [gx + 96, GROUND - 232], [gx, GROUND - 206]], C.verm);
			polyline([[gx, GROUND - 250], [gx + 96, GROUND - 232], [gx, GROUND - 206]], 3.4, rgb(C.ink, 0.95), true);
		}
	};

	/* ══════════ 石堆 / 箭 / 油壶 / 粒子 ══════════ */
	const drawProps = (f: Frame): void => {
		for (const s of STONES) {
			const x = s.x - f.scroll;
			if (x < PLAY.x - 120 || x > PW + 120) { continue; }
			const y = GROUND;
			poly([[x, y], [x + s.w * 0.2, y - s.h * 0.8], [x + s.w * 0.5, y - s.h],
				[x + s.w * 0.82, y - s.h * 0.7], [x + s.w, y]], C.sandD);
			polyline([[x, y], [x + s.w * 0.2, y - s.h * 0.8], [x + s.w * 0.5, y - s.h],
				[x + s.w * 0.82, y - s.h * 0.7], [x + s.w, y]], 4, rgb(C.ink, 0.95), true);
			halftone(x + s.w * 0.5, y - s.h * 0.8, s.w * 0.5, s.h * 0.8, C.deep, 0.18, 1.5, 0.4, 9);
		}

		for (const a of f.arrows) {
			if (a.x > PW + 60) { continue; }
			nvg.BeginPath();
			for (let i = 0; i < 3; i++) {
				nvg.MoveTo(a.x + 60 + i * 16, Y(a.y - 8 + i * 8));
				nvg.LineTo(a.x + 136 + i * 16, Y(a.y - 8 + i * 8));
			}
			nvg.StrokeColor(rgb(C.ink, 0.30)); nvg.StrokeWidth(2); nvg.Stroke();
			line(a.x + 62, a.y, a.x + 8, a.y, rgb(C.ink, 0.98), 5);
			poly([[a.x - 2, a.y], [a.x + 18, a.y - 9], [a.x + 18, a.y + 9]], C.verm);
			polyline([[a.x - 2, a.y], [a.x + 18, a.y - 9], [a.x + 18, a.y + 9]], 3, rgb(C.ink, 0.95), true);
			line(a.x + 52, a.y - 7, a.x + 68, a.y, rgb(C.paper2, 0.95), 3.4);
			line(a.x + 52, a.y + 7, a.x + 68, a.y, rgb(C.paper2, 0.95), 3.4);
		}

		for (const pk of f.picks) {
			if (pk.taken) { continue; }
			const x = pk.x - f.scroll;
			if (x < PLAY.x - 60 || x > PW + 60) { continue; }
			const bob = Math.sin(f.time * 2.2 + pk.x * 0.01) * 3;
			const by = GROUND - 4 + bob;
			circle(x, by - 22, 22, rgb(C.ember, 0.10));
			ellipse(x, GROUND + 3, 13, 4, rgb(C.deep, 0.16));
			poly([[x - 10, by], [x - 15, by - 18], [x - 6, by - 25], [x + 6, by - 25], [x + 15, by - 18], [x + 10, by]], mix(C.gold, C.sandD, 0.35));
			polyline([[x - 10, by], [x - 15, by - 18], [x - 6, by - 25], [x + 6, by - 25], [x + 15, by - 18], [x + 10, by]], 3.4, rgb(C.ink, 0.98), true);
			rect(x - 5, by - 29, 10, 4, rgb(C.deep, 0.85));
			circle(x, by - 34, 3.5, rgb(C.ember, 0.95));
		}

		for (const p of f.parts) {
			const k = clamp(p.life / p.max, 0, 1);
			circle(p.x - f.scroll, p.y, p.r * (0.6 + k * 0.6), rgb(p.c, k * 0.9));
		}
	};

	/* ══════════ 夜色：只有火把照得到一圈 ══════════ */
	const drawNight = (f: Frame): void => {
		const n = f.night;
		if (n <= 0.01) { return; }
		const R0 = (300 + 340 * f.flash) * (0.55 + 0.45 * n);
		const cx = f.hero.x - f.scroll + 26, cy = GROUND - f.hero.y - 110;
		/* 用径向渐变做「中间亮、四周黑」，比叠一圈半透明环干净 */
		const g = nvg.RadialGradient(cx, Y(cy), R0, R0 * 2.6,
			Color(26, 40, 48, 0), Color(26, 40, 48, Math.round(235 * n)));
		nvg.BeginPath();
		nvg.Rect(PLAY.x, Y(PLAY.y + PLAY.h), PLAY.w, PLAY.h);
		nvg.FillPaint(g); nvg.Fill();
	}

	/* ══════════ 王梓 ══════════
	   nvg 这边是 y 向上，贴图会上下颠倒；局部 Translate 到底边再 Scale(1,-1) 扳回来。
	   注意：这个倒挂在**图片**上没问题，在**文字**上会让字形退化成一坨（见内存里的记录）。 */
	const drawHero = (f: Frame): void => {
		const img = heroImgs[clamp(Math.floor(f.heroFrame), 0, 3)];
		if (img === undefined) { return; }
		const x = f.hero.x - f.scroll - 72;      // 贴图宽 144，人物在中线
		const footY = GROUND - f.hero.y + 4;     // 脚底
		nvg.Save();
		nvg.Translate(x, Y(footY));
		nvg.Scale(1, -1);
		nvg.BeginPath();
		nvg.Rect(0, -138, 144, 138);
		const pat = (nvg.ImagePattern as NvgFn)(0, -138, 144, 138, 0, img, 1);
		nvg.FillPaint(pat);
		nvg.Fill();
		nvg.Restore();
	};

	/* 撞击：朱红放射线（漫画里的「砰」） */
	const drawHit = (f: Frame): void => {
		if (f.hit <= 0.01) { return; }
		const cx = f.hero.x - f.scroll, cy = GROUND - 90;
		nvg.BeginPath();
		for (let i = 0; i < 26; i++) {
			const a = (i / 26) * Math.PI * 2;
			const r0 = 70 + (1 - f.hit) * 90, r1 = 330 + (1 - f.hit) * 340;
			nvg.MoveTo(cx + Math.cos(a) * r0, Y(cy + Math.sin(a) * r0));
			nvg.LineTo(cx + Math.cos(a) * r1, Y(cy + Math.sin(a) * r1));
		}
		nvg.StrokeColor(Color(163, 59, 42, Math.round(200 * f.hit)));
		nvg.StrokeWidth(5); nvg.Stroke();
	};

	/* 火把告急的牌面：和角色一样，画进画布（HUD 那层画不出来，这条路径是通的） */
	const drawWarnPlate = (f: Frame): void => {
		if (f.hero.torch >= 0.28) { return; }
		const crit = f.hero.torch < 0.12;
		const pulse = 0.5 + 0.5 * Math.sin(f.time * (crit ? 12 : 7));
		const w = 260, h = 52;
		const x0 = PLAY.x + PLAY.w / 2 - w / 2, y0 = PLAY.y + 20;
		/* 硬投影 */
		rect(x0 + 7, y0 + 7, w, h, rgb(C.deep, 0.30));

		/* 朱红描边（会呼吸） */
		strokeRect(x0, y0, w, h, rgb(C.verm, 0.8 + 0.2 * pulse), 4.5);
		/* 牌面 + 字：一张烘好的图（纸底已烘进去，避免 nvg 把透明画出黑底） */
		nvg.Save();
		nvg.Translate(x0, Y(y0 + h));
		nvg.Scale(1, -1);
		nvg.BeginPath();
		nvg.Rect(0, -h, w, h);
		nvg.FillPaint((nvg.ImagePattern as NvgFn)(0, -h, w, h, 0, warnImg, 1));
		nvg.Fill();
		nvg.Restore();
	};

	/* ══════════ 一帧 ══════════ */
	const paint = (f: Frame): void => {
		nvg.ApplyTransform(node);
		/* 面板裁剪：HTML 用 ctx.clip()，nvg 用 Scissor，同样是一比一 */
		nvg.Save();
		nvg.Scissor(PLAY.x, Y(PLAY.y + PLAY.h), PLAY.w, PLAY.h);
		/* 撞击抖动：整体平移，裁剪框不动（画面在里面震）；幅度 shake² × 26 */
		if (f.shake > 0.01) {
			const sh = f.shake * f.shake * 26;
			nvg.Translate((Math.random() - 0.5) * sh, (Math.random() - 0.5) * sh);
		}
		drawSky(f);
		drawRoad(f);
		drawTowers(f);
		drawProps(f);
		drawHero(f);
		drawHit(f);
		drawNight(f);
		drawWarnPlate(f);
		nvg.Restore();
	};

	return {
		node: node,
		paint: (f: Frame): void => { paint(f); },
		destroy: (): void => { node.removeFromParent(); },
	};
}

/* 石堆表（和 HTML 一致） */
const STONES = [
	{ x: 950, w: 56, h: 34 }, { x: 2450, w: 56, h: 34 }, { x: 4140, w: 74, h: 96 },
	{ x: 7520, w: 56, h: 34 }, { x: 9210, w: 56, h: 34 }, { x: 11090, w: 56, h: 34 },
	{ x: 14280, w: 56, h: 34 }, { x: 16160, w: 74, h: 96 }, { x: 17660, w: 56, h: 34 },
	{ x: 21230, w: 56, h: 34 }, { x: 22730, w: 56, h: 34 }, { x: 24420, w: 56, h: 34 },
];
