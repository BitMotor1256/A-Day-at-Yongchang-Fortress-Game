// 第五关 · 画面层（nvg 一比一重制 lv5-瓮城-完整版.html）
//
// 做法照第四关 Level4Canvas：节点 onRender + nvg，坐标只差一个 Y(v)=H-v。
// 静态文字（页眉 / 提示带）由 HTML 烘成 lv5_hdr.png / lv5_band.png 贴在上面，
// 画布让出上下两条；动态数字用 Label（见 Level5Play）。
import { Color, Node, Size, Vec2 } from 'Dora';

type NvgFn = (...args: unknown[]) => void;
type NvgModule = { [k: string]: NvgFn };
declare const require: (m: string) => unknown;
const nvg = require('nvg') as NvgModule;

export const W = 1280, H = 800;

export const HDR_T = 18, HDR_B = 68, HDR_CY = HDR_T + 25;
export const PLAY = { x: 112, y: 86, w: 1056, h: 560 };
export const PW = PLAY.x + PLAY.w;
export const BAND = { y: 660 };
export const CELL = 24, COLS = 30, ROWS = 19;
export const FW = COLS * CELL, FH = ROWS * CELL;
export const LW = 26, BW = 58, BWALK = 28;
export const FX = PLAY.x + Math.round((PLAY.w - FW) / 2);
export const PLAT = PLAY.y + PLAY.h;
export const FY = PLAT - BW - FH;
export const WALL_Y = FY + FH;

export const C = {
	paper: Color(237, 227, 200, 255),
	paper2: Color(243, 234, 211, 255),
	sand: Color(212, 203, 171, 255),
	sandL: Color(227, 218, 186, 255),
	sandD: Color(197, 188, 156, 255),
	seam: Color(168, 159, 127, 255),
	ink: Color(36, 73, 70, 255),
	deep: Color(23, 51, 48, 255),
	verm: Color(163, 59, 42, 255),
	gold: Color(176, 138, 66, 255),
	ember: Color(236, 168, 84, 255),
	shield: Color(72, 112, 78, 255),
	page: Color(216, 208, 188, 255),
};

const clamp = (v: number, a: number, b: number): number => (v < a ? a : (v > b ? b : v));
export const rgb = (c: Color.Type, a = 1): Color.Type => Color(c.r, c.g, c.b, Math.round(clamp(a, 0, 1) * 255));
export const mix = (a: Color.Type, b: Color.Type, t: number): Color.Type =>
	Color(Math.round(a.r + (b.r - a.r) * t), Math.round(a.g + (b.g - a.g) * t), Math.round(a.b + (b.b - a.b) * t), 255);
const Y = (v: number): number => H - v;

/* 网点：稀疏点阵（nvg 画几千个圆太慢） */
function halftone(x: number, y: number, w: number, h: number, col: Color.Type, a: number, r: number, step: number): void {
	nvg.FillColor!(rgb(col, a));
	for (let yy = y + step; yy < y + h; yy += step) {
		for (let xx = x + ((Math.round((yy - y) / step) % 2) * step / 2); xx < x + w; xx += step) {
			nvg.Rect!(xx, Y(yy), r, r);
		}
	}
	nvg.Fill!();
}

export type L5ViewState = {
	trans: { t: number; next: number } | undefined;
	hp: number; hpMax: number;
	hearts: number;
	wave: number; waveTotal: number;
	remain: number; total: number;
};
export type EntState = {
	buff: { atk: number; spd: number; range: number; shield: number };
	worms: { cells: { cx: number; cy: number; ox: number; oy: number }[]; k: number }[];
	rocks: { c: number; r: number; hp: number; max: number; poison: boolean }[];
	arrows: { x: number; y: number; vx: number }[];
	bullets: { x: number; y: number }[];
	sappers: { c: number; y: number }[];
	siege: { c: number; hit: number }[];
	items: { x: number; y: number; kind: string }[];
	archerX: number;
	fx: { t: string; x: number; y: number; age: number; life: number; s: number }[];
	t: number;
};

export function createL5View(parent: Node.Type, getEnts?: () => EntState): { node: Node.Type; state: L5ViewState } {
	const state: L5ViewState = { trans: undefined, hp: 24, hpMax: 24, hearts: 5, wave: 0, waveTotal: 3, remain: 30, total: 30 };
	const node = Node()!;
	node.size = Size(W, H);
	node.anchor = Vec2(0, 0);
	node.position = Vec2(0, 0);
	node.addTo(parent);
	node.onRender(((): void => {
		nvg.ApplyTransform!(node as never);
		drawAll(state, getEnts ? getEnts() : undefined);
	}) as never);
	return { node: node as unknown as Node.Type, state };
}

function drawAll(S: L5ViewState, E: EntState | undefined): void {
	/* 只铺中间段：页眉 0–70、提示带 660–800 交给烘好的文字图 */
	nvg.BeginPath!(); nvg.Rect!(0, Y(660), W, 590); nvg.FillColor!(C.paper); nvg.Fill!();
	halftone(0, 70, W, 590, C.ink, 0.05, 1, 26);


	drawHeaderBar(S);
	drawPanel();
	drawField(S);
	if (E !== undefined) { drawEnts(E); drawFx(E.fx); drawBuffChips(E.buff); }
	drawBanner(S.trans);
	drawTape();
}

/* 页眉只画会变的血条（静态字在图里） */
function drawHeaderBar(S: L5ViewState): void {
	const BX2 = 470, BY2 = HDR_CY - 12, BW2 = 280, BH2 = 13;
	nvg.BeginPath!(); nvg.Rect!(BX2, Y(BY2 + BH2), BW2, BH2); nvg.FillColor!(rgb(C.deep, 0.25)); nvg.Fill!();
	nvg.BeginPath!(); nvg.Rect!(BX2 + 1.5, Y(BY2 + BH2 - 1.5), (BW2 - 3) * (S.hp / S.hpMax), BH2 - 3);
	nvg.FillColor!(C.ember); nvg.Fill!();
	for (let k = 4; k < S.hpMax; k += 4) {
		const tx = BX2 + (BW2 / S.hpMax) * k;
		nvg.BeginPath!(); nvg.MoveTo!(tx, Y(BY2 + 2)); nvg.LineTo!(tx, Y(BY2 + BH2 - 2));
		nvg.StrokeColor!(rgb(C.paper2, 0.85)); nvg.StrokeWidth!(1.6); nvg.Stroke!();
	}
	nvg.BeginPath!(); nvg.Rect!(BX2, Y(BY2 + BH2), BW2, BH2); nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(2); nvg.Stroke!();

	/* 玩家血：五枚方块心（亮=还剩，暗=已掉） */
	for (let i = 0; i < 5; i++) {
		const hx = 936 + i * 24, hy = HDR_CY - 9;
		const on = i < S.hearts;
		nvg.BeginPath!(); nvg.Rect!(hx, Y(hy + 18), 18, 18);
		nvg.FillColor!(on ? C.verm : rgb(C.deep, 0.16)); nvg.Fill!();
		nvg.BeginPath!(); nvg.Rect!(hx, Y(hy + 18), 18, 18);
		nvg.StrokeColor!(on ? C.deep : rgb(C.deep, 0.35)); nvg.StrokeWidth!(2); nvg.Stroke!();
		if (on) {
			nvg.BeginPath!(); nvg.Rect!(hx + 3, Y(hy + 6), 12, 3); nvg.FillColor!(rgb(C.paper2, 0.55)); nvg.Fill!();
		}
	}
}

/* 页眉两个动态数字：盖掉烘图里的静态字，数字由 Label 写 */
function drawPatches(): void {
	nvg.BeginPath!(); nvg.Rect!(790, Y(48), 136, 22); nvg.FillColor!(C.paper); nvg.Fill!();
	nvg.BeginPath!(); nvg.Rect!(930, Y(48), 160, 22); nvg.FillColor!(C.paper); nvg.Fill!();
}

function drawPanel(): void {
	nvg.BeginPath!(); nvg.Rect!(PLAY.x, Y(PLAY.y + PLAY.h), PLAY.w, PLAY.h);
	nvg.FillColor!(mix(C.sand, C.paper2, 0.5)); nvg.Fill!();
	halftone(PLAY.x, PLAY.y, PLAY.w, PLAY.h, C.ink, 0.05, 1, 22);
	nvg.BeginPath!(); nvg.Rect!(PLAY.x + 2.5, Y(PLAY.y + PLAY.h - 2.5), PLAY.w - 5, PLAY.h - 5);
	nvg.StrokeColor!(rgb(C.ink, 0.96)); nvg.StrokeWidth!(5); nvg.Stroke!();
	nvg.BeginPath!(); nvg.Rect!(PLAY.x - 3, Y(PLAY.y + PLAY.h + 3), PLAY.w + 6, PLAY.h + 6);
	nvg.StrokeColor!(rgb(C.ink, 0.16)); nvg.StrokeWidth!(1.5); nvg.Stroke!();
}

function drawTape(): void {
	for (const t of [[PLAY.x + 16, PLAY.y + 4, -0.16], [PLAY.x + PLAY.w - 120, PLAY.y + 6, 0.12]] as [number, number, number][]) {
		nvg.Save!();
		nvg.Translate!(t[0] + 44, Y(t[1]));
		nvg.Rotate!(t[2]);
		nvg.BeginPath!(); nvg.Rect!(-44, -11, 88, 22); nvg.FillColor!(rgb(C.paper2, 0.82)); nvg.Fill!();
		nvg.BeginPath!(); nvg.Rect!(-44, -11, 88, 22); nvg.StrokeColor!(rgb(C.ink, 0.10)); nvg.StrokeWidth!(1); nvg.Stroke!();
		nvg.Restore!();
	}
}

function drawField(S: L5ViewState): void {
	/* 院内铺地 */
	nvg.BeginPath!(); nvg.Rect!(FX, Y(FY + FH), FW, FH);
	nvg.FillColor!(mix(C.sandL, C.paper2, 0.45)); nvg.Fill!();
	halftone(FX, FY, FW, FH, C.ink, 0.04, 1, 24);
	for (let r = 0; r <= ROWS; r++) {
		const y = FY + r * CELL;
		nvg.BeginPath!(); nvg.MoveTo!(FX, Y(y + 0.5)); nvg.LineTo!(FX + FW, Y(y + 0.5));
		nvg.StrokeColor!(rgb(C.seam, 0.45)); nvg.StrokeWidth!(1.1); nvg.Stroke!();
		for (let c = (r % 2 === 1 ? 0 : 1); c <= COLS; c += 2) {
			nvg.BeginPath!(); nvg.MoveTo!(FX + c * CELL + 0.5, Y(y)); nvg.LineTo!(FX + c * CELL + 0.5, Y(y + CELL));
			nvg.Stroke!();
		}
	}

	/* 左右墙 + 垛口 */
	for (const side of [-1, 1] as number[]) {
		const x0 = side === -1 ? FX - LW : FX + FW;
		nvg.BeginPath!(); nvg.Rect!(x0, Y(FY + FH + 4), LW, FH + 30);
		nvg.FillColor!(mix(C.sandD, C.deep, 0.26)); nvg.Fill!();
		nvg.BeginPath!(); nvg.Rect!(x0 + 3, Y(FY + FH + 2), LW - 6, FH + 24);
		nvg.FillColor!(mix(C.sandL, C.paper2, 0.55)); nvg.Fill!();
		for (let y = FY - 4; y < FY + FH + 2; y += 16) {
			nvg.BeginPath!(); nvg.MoveTo!(x0 + 3.5, Y(y)); nvg.LineTo!(x0 + LW - 3.5, Y(y));
			nvg.StrokeColor!(rgb(C.ink, 0.14)); nvg.StrokeWidth!(1); nvg.Stroke!();
		}
		for (let y = FY - 16; y < FY + FH + 2; y += 12) {
			nvg.BeginPath!(); nvg.MoveTo!(x0 + LW / 2, Y(y)); nvg.LineTo!(x0 + LW / 2, Y(y + 5));
			nvg.StrokeColor!(rgb(C.ink, 0.24)); nvg.StrokeWidth!(1.2); nvg.Stroke!();
		}
		for (let y = FY - 24; y < FY + FH + 2; y += 30) {
			const bx = side === -1 ? x0 - 7 : x0 + LW;
			nvg.BeginPath!(); nvg.Rect!(bx, Y(y + 17), 7, 17); nvg.FillColor!(mix(C.sandD, C.paper2, 0.18)); nvg.Fill!();
			nvg.BeginPath!(); nvg.Rect!(bx, Y(y + 17), 7, 17); nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(1.8); nvg.Stroke!();
		}
		nvg.BeginPath!(); nvg.Rect!(x0, Y(FY + FH + 4), LW, FH + 30);
		nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(2.6); nvg.Stroke!();
	}

	/* 上：外门 */
	const gy = FY - 26, ww = 110, wx0 = FX + FW / 2 - ww / 2;
	nvg.BeginPath!(); nvg.Rect!(FX - LW, Y(gy + 26), FW + LW * 2, 26);
	nvg.FillColor!(mix(C.sandD, C.deep, 0.26)); nvg.Fill!();
	nvg.BeginPath!(); nvg.Rect!(FX - LW, Y(gy + 26), FW + LW * 2, 26);
	nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(2.8); nvg.Stroke!();
	nvg.BeginPath!(); nvg.Rect!(wx0, Y(gy + 26), ww, 26); nvg.FillColor!(C.deep); nvg.Fill!();
	nvg.BeginPath!(); nvg.Rect!(wx0, Y(gy + 26), ww, 26); nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(2.4); nvg.Stroke!();
	for (const sgn of [-1, 1] as number[]) {
		nvg.Save!();
		nvg.Translate!(FX + FW / 2 + sgn * ww / 2, Y(gy));
		nvg.Rotate!(sgn * 0.62);
		nvg.BeginPath!(); nvg.Rect!(-4.5, 0, 9, 18); nvg.FillColor!(mix(C.deep, C.ink, 0.15)); nvg.Fill!();
		nvg.BeginPath!(); nvg.Rect!(-4.5, 0, 9, 18); nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(2); nvg.Stroke!();
		nvg.BeginPath!(); nvg.Circle!(0, 10, 1.7); nvg.FillColor!(C.gold); nvg.Fill!();
		nvg.BeginPath!(); nvg.Circle!(0, 4, 1.7); nvg.FillColor!(C.gold); nvg.Fill!();
		nvg.Restore!();
	}
	/* 天光 */
	nvg.Save!();
	nvg.BeginPath!();
	nvg.MoveTo!(wx0, Y(gy + 26)); nvg.LineTo!(wx0 + ww, Y(gy + 26));
	nvg.LineTo!(wx0 + ww + 36, Y(gy + 26 + 130)); nvg.LineTo!(wx0 - 36, Y(gy + 26 + 130));
	nvg.ClosePath!();
	nvg.FillPaint!(nvg.LinearGradient!(0, Y(gy + 26), 0, Y(gy + 26 + 130), rgb(C.ember, 0.20), rgb(C.ember, 0)));
	nvg.Fill!();
	nvg.Restore!();

	/* 下：城墙壁 + 垛口（按血量塌） */
	const by = WALL_Y;
	nvg.BeginPath!(); nvg.Rect!(FX - LW, Y(by + BW), FW + LW * 2, BW);
	nvg.FillColor!(mix(C.sandD, C.deep, 0.26)); nvg.Fill!();
	nvg.BeginPath!(); nvg.Rect!(FX - LW + 3, Y(by + BWALK - 7), FW + LW * 2 - 6, BWALK - 5);
	nvg.FillColor!(mix(C.sandL, C.paper2, 0.55)); nvg.Fill!();
	for (let x = FX - LW + 12; x < FX + FW + LW - 8; x += 16) {
		nvg.BeginPath!(); nvg.MoveTo!(x + 0.5, Y(by + 3)); nvg.LineTo!(x + 0.5, Y(by + BWALK - 2));
		nvg.StrokeColor!(rgb(C.ink, 0.14)); nvg.StrokeWidth!(1); nvg.Stroke!();
	}
	const teeth: number[] = [];
	/* 底墙垛口正好 24 个 —— 一格墙对应一颗齿 */
	const teethSpan = (FX + FW + LW - 20) - (FX - LW + 6);
	const teethStep = teethSpan / 24;
	for (let i2 = 0; i2 < 24; i2++) { teeth.push(FX - LW + 6 + i2 * teethStep); }
	const lost = Math.max(0, S.hpMax - S.hp);
	const perHP = teeth.length / S.hpMax;
	for (let i = 0; i < teeth.length; i++) {
		const x = teeth[i]!;
		if (i < lost * perHP) {
			nvg.BeginPath!(); nvg.Rect!(x, Y(by + BWALK + 15), 20, 9);
			nvg.FillColor!(mix(C.sandD, C.deep, 0.42)); nvg.Fill!();
			nvg.BeginPath!(); nvg.Rect!(x, Y(by + BWALK + 15), 20, 9);
			nvg.StrokeColor!(rgb(C.ink, 0.55)); nvg.StrokeWidth!(1.6); nvg.Stroke!();
		} else {
			nvg.BeginPath!(); nvg.Rect!(x, Y(by + BWALK + 15), 20, 15);
			nvg.FillColor!(mix(C.sandD, C.paper2, 0.18)); nvg.Fill!();
			nvg.BeginPath!(); nvg.Rect!(x, Y(by + BWALK + 15), 20, 15);
			nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(2); nvg.Stroke!();
		}
	}
	nvg.BeginPath!(); nvg.Rect!(FX - LW, Y(by + BW), FW + LW * 2, BW);
	nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(3); nvg.Stroke!();
	for (const sx of [FX + 120, FX + FW / 2, FX + FW - 120]) {
		nvg.BeginPath!(); nvg.Rect!(sx - 5, Y(by + BW + 8), 10, 8); nvg.FillColor!(C.deep); nvg.Fill!();
		nvg.BeginPath!(); nvg.Rect!(sx - 5, Y(by + BW + 8), 10, 8);
		nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(1.6); nvg.Stroke!();
	}
}

const ITEM_IMG: { [k: string]: unknown } = {
	atk: (nvg.CreateImage as NvgFn)(41, 41, 'Image/StartUI/ent_item_atk.png'),
	spd: (nvg.CreateImage as NvgFn)(41, 41, 'Image/StartUI/ent_item_spd.png'),
	range: (nvg.CreateImage as NvgFn)(41, 41, 'Image/StartUI/ent_item_range.png'),
	shield: (nvg.CreateImage as NvgFn)(41, 41, 'Image/StartUI/ent_item_shield.png'),
};

function drawEnts(E: EntState): void {

	/* ── 石墩：五级损伤（石1 完好 → 石5 快碎），裂纹一道道叠 ── */
	for (const k of E.rocks) {
		const x = FX + k.c * CELL + CELL / 2, y = FY + k.r * CELL + CELL / 2;
		const w = CELL * 0.70, h = CELL * 0.56;
		const left = x - w / 2, top = y - h / 2;
		const dmg = clamp((k.max === undefined ? 4 : k.max) - k.hp, 0, 3);   // 0..3 = 石1..石4（第4下就碎）
		const base = k.poison ? mix(C.deep, C.verm, 0.30) : mix(C.sandD, C.deep, 0.28 - dmg * 0.03);
		nvg.BeginPath!(); nvg.Rect!(left, Y(top + h), w, h);
		nvg.FillColor!(base); nvg.Fill!();
		nvg.BeginPath!(); nvg.Rect!(left, Y(top + h), w, h);
		nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(2); nvg.Stroke!();
		/* 顶面亮条 */
		nvg.BeginPath!(); nvg.Rect!(left + 1.5, Y(top + h * 0.30), w - 3, h * 0.22);
		nvg.FillColor!(rgb(C.paper2, k.poison ? 0.10 : 0.45)); nvg.Fill!();

		if (k.poison) {
			nvg.BeginPath!();
			nvg.MoveTo!(left + w * 0.25, Y(top + h * 0.75)); nvg.LineTo!(left + w * 0.5, Y(top + h * 0.45));
			nvg.LineTo!(left + w * 0.72, Y(top + h * 0.20));
			nvg.StrokeColor!(rgb(C.ember, 0.95)); nvg.StrokeWidth!(1.8); nvg.Stroke!();
			nvg.BeginPath!();
			nvg.MoveTo!(x, Y(top - 8)); nvg.QuadTo!(x + 5, Y(top - 2), x, Y(top + 3));
			nvg.QuadTo!(x - 5, Y(top - 2), x, Y(top - 8));
			nvg.FillColor!(rgb(C.ember, 0.9)); nvg.Fill!();
		}

		/* 四道裂纹，按损伤逐条出现（石2...石5） */
		const cracks: [number, number, number, number, number, number][] = [
			[0.30, 0.15, 0.45, 0.45, 0.35, 0.80],
			[0.72, 0.12, 0.55, 0.42, 0.68, 0.72],
			[0.20, 0.55, 0.48, 0.62, 0.62, 0.92],
			[0.58, 0.18, 0.72, 0.38, 0.50, 0.55],
		];
		for (let ci = 0; ci < dmg && ci < 4; ci++) {
			const c0 = cracks[ci]!;
			nvg.BeginPath!();
			nvg.MoveTo!(left + w * c0[0], Y(top + h * c0[1]));
			nvg.LineTo!(left + w * c0[2], Y(top + h * c0[3]));
			nvg.LineTo!(left + w * c0[4], Y(top + h * c0[5]));
			nvg.StrokeColor!(rgb(C.deep, 0.80)); nvg.StrokeWidth!(1.6); nvg.Stroke!();
		}
		/* 石4 起掉角，石5 再掉一角 */
		if (dmg >= 2) {
			nvg.BeginPath!();
			nvg.MoveTo!(left + w - 2, Y(top + 2)); nvg.LineTo!(left + w * 0.62, Y(top + 2));
			nvg.LineTo!(left + w - 2, Y(top + h * 0.42));
			nvg.ClosePath!(); nvg.FillColor!(mix(C.sandL, C.paper, 0.75)); nvg.Fill!();
			nvg.StrokeColor!(rgb(C.ink, 0.55)); nvg.StrokeWidth!(1.2); nvg.Stroke!();
		}
		if (dmg >= 3) {
			nvg.BeginPath!();
			nvg.MoveTo!(left + 2, Y(top + h - 2)); nvg.LineTo!(left + w * 0.30, Y(top + h - 2));
			nvg.LineTo!(left + 2, Y(top + h * 0.62));
			nvg.ClosePath!(); nvg.FillColor!(mix(C.sandL, C.paper, 0.75)); nvg.Fill!();
			nvg.StrokeColor!(rgb(C.ink, 0.55)); nvg.StrokeWidth!(1.2); nvg.Stroke!();
		}
	}

	/* ── 虫：先一根粗线把各节拴起来，再画节，最后叠头 ── */
	const t = E.t === undefined ? 0 : E.t;
	for (const w of E.worms) {
		if (w.cells.length === 0) { continue; }
		const kk = w.k === undefined ? 1 : w.k;
		const pts: { x: number; y: number }[] = [];
		for (const c of w.cells) {
			pts.push({
				x: FX + (c.ox + (c.cx - c.ox) * kk) * CELL + CELL / 2,
				y: FY + (c.oy + (c.cy - c.oy) * kk) * CELL + CELL / 2,
			});
		}
		if (pts.length > 1) {
			nvg.BeginPath!(); nvg.MoveTo!(pts[0]!.x, Y(pts[0]!.y));
			for (let i = 1; i < pts.length; i++) { nvg.LineTo!(pts[i]!.x, Y(pts[i]!.y)); }
			nvg.StrokeColor!(rgb(C.deep, 0.42)); nvg.StrokeWidth!(CELL * 0.40); nvg.Stroke!();
			nvg.BeginPath!(); nvg.MoveTo!(pts[0]!.x, Y(pts[0]!.y));
			for (let i = 1; i < pts.length; i++) { nvg.LineTo!(pts[i]!.x, Y(pts[i]!.y)); }
			nvg.StrokeColor!(rgb(C.paper2, 0.18)); nvg.StrokeWidth!(CELL * 0.13); nvg.Stroke!();
		}
		for (let i = pts.length - 1; i >= 0; i--) {
			const p = pts[i]!;
			const head = i === 0;
			const wob = Math.sin(t * 7 - i * 0.9) * (head ? 1.6 : 1.1);
			const yy = p.y + wob;
			/* 身：上窄下宽的倭寇剪影 */
			nvg.BeginPath!(); nvg.RoundedRect!(p.x - 7, Y(yy + 7.5), 14, 15, 3);
			nvg.FillColor!(head ? mix(C.deep, C.verm, 0.18) : C.deep); nvg.Fill!();
			nvg.BeginPath!(); nvg.RoundedRect!(p.x - 7, Y(yy + 7.5), 14, 15, 3);
			nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(1.5); nvg.Stroke!();
			/* 肩线 */
			nvg.BeginPath!(); nvg.MoveTo!(p.x - 6, Y(yy - 2)); nvg.LineTo!(p.x + 6, Y(yy - 2));
			nvg.StrokeColor!(rgb(C.paper2, 0.22)); nvg.StrokeWidth!(1.2); nvg.Stroke!();
			if (head) {
				/* 头巾 + 两根飘带 */
				nvg.BeginPath!(); nvg.Rect!(p.x - 7.5, Y(yy - 6), 15, 4);
				nvg.FillColor!(C.verm); nvg.Fill!();
				nvg.BeginPath!(); nvg.MoveTo!(p.x + 6, Y(yy - 5.5)); nvg.LineTo!(p.x + 12, Y(yy - 3));
				nvg.StrokeColor!(C.verm); nvg.StrokeWidth!(1.8); nvg.Stroke!();
				nvg.BeginPath!(); nvg.MoveTo!(p.x + 6, Y(yy - 5.5)); nvg.LineTo!(p.x + 11, Y(yy - 8));
				nvg.StrokeColor!(C.verm); nvg.StrokeWidth!(1.4); nvg.Stroke!();
			}
		}
	}

	/* ── 弓手：影子 + 白身 + 弓弧 ── */
	const ax = E.archerX, ay = WALL_Y + BWALK / 2, R = 12;
	nvg.BeginPath!(); nvg.Ellipse!(ax, Y(ay + R * 0.72), R * 0.86, R * 0.32);
	nvg.FillColor!(rgb(C.deep, 0.20)); nvg.Fill!();
	nvg.BeginPath!(); nvg.Circle!(ax, Y(ay), R); nvg.FillColor!(C.paper2); nvg.Fill!();
	nvg.BeginPath!(); nvg.Circle!(ax, Y(ay), R); nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(2.4); nvg.Stroke!();
	/* 护盾罩：有盾时在弓手头顶撑一个半圆，弧上按剩余次数排小方块 */
	if (E.buff.shield > 0) {
		const pulse = 0.5 + 0.5 * Math.sin(t * 4.2);
		const R2 = 23 + pulse * 1.5;   // 原来的 0.7 倍
		/* 罩体 */
		nvg.BeginPath!(); nvg.Arc!(ax, Y(ay), R2, 0, Math.PI, 'CW');
		nvg.LineTo!(ax - R2, Y(ay)); nvg.ClosePath!();
		nvg.FillColor!(rgb(C.shield, 0.10 + 0.05 * pulse)); nvg.Fill!();
		nvg.BeginPath!(); nvg.Arc!(ax, Y(ay), R2, 0, Math.PI, 'CW');
		nvg.StrokeColor!(rgb(C.shield, 0.65 + 0.25 * pulse)); nvg.StrokeWidth!(2.6); nvg.Stroke!();
		/* 底座一线 */
		nvg.BeginPath!(); nvg.MoveTo!(ax - R2, Y(ay)); nvg.LineTo!(ax + R2, Y(ay));
		nvg.StrokeColor!(rgb(C.shield, 0.75)); nvg.StrokeWidth!(2.4); nvg.Stroke!();
		/* 电荷：剩余次数 */
		const n2 = Math.min(5, E.buff.shield);
		for (let i = 0; i < n2; i++) {
			const ang2 = Math.PI * (0.18 + 0.64 * (i + 0.5) / n2);
			const px2 = ax + Math.cos(ang2) * (R2 + 4), py2 = Y(ay) + Math.sin(ang2) * (R2 + 4);
			nvg.BeginPath!(); nvg.Rect!(px2 - 2.5, py2 - 2.5, 5, 5);
			nvg.FillColor!(rgb(C.shield, 0.85)); nvg.Fill!();
			nvg.BeginPath!(); nvg.Rect!(px2 - 2.5, py2 - 2.5, 5, 5);
			nvg.StrokeColor!(rgb(C.ink, 0.7)); nvg.StrokeWidth!(1); nvg.Stroke!();
		}
	}

	/* 弓弧（朝上） */
	nvg.BeginPath!(); nvg.Arc!(ax, Y(ay), R - 3, -Math.PI / 2 - 1.1, -Math.PI / 2 + 1.1, 'CCW');
	nvg.StrokeColor!(C.deep); nvg.StrokeWidth!(2.2); nvg.Stroke!();

	for (const a of E.arrows) {
		nvg.BeginPath!(); nvg.MoveTo!(a.x + (a.vx === undefined ? 0 : a.vx) * 0.01, Y(a.y - 16)); nvg.LineTo!(a.x, Y(a.y + 2));
		nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(2.2); nvg.Stroke!();
		nvg.BeginPath!(); nvg.Circle!(a.x, Y(a.y + 2), 1.8); nvg.FillColor!(C.verm); nvg.Fill!();
	}
	for (const b of E.bullets) {
		nvg.BeginPath!(); nvg.Circle!(b.x, Y(b.y), 3.4); nvg.FillColor!(C.deep); nvg.Fill!();
		nvg.BeginPath!(); nvg.Circle!(b.x, Y(b.y), 3.4); nvg.StrokeColor!(C.verm); nvg.StrokeWidth!(1.4); nvg.Stroke!();
	}
	for (const g of E.siege) {
		const gx = FX + g.c * CELL + CELL / 2;
		const jitter = g.hit > 0 ? Math.sin(g.hit * 60) * 2.4 : 0;
		const gy = WALL_Y - 4 + jitter;
		/* 影子 */
		nvg.BeginPath!(); nvg.Ellipse!(gx, Y(WALL_Y - 1), 9, 3.2);
		nvg.FillColor!(rgb(C.deep, 0.22)); nvg.Fill!();
		/* 身 */
		nvg.BeginPath!(); nvg.RoundedRect!(gx - 6.5, Y(gy + 6), 13, 14, 3);
		nvg.FillColor!(C.deep); nvg.Fill!();
		nvg.BeginPath!(); nvg.RoundedRect!(gx - 6.5, Y(gy + 6), 13, 14, 3);
		nvg.StrokeColor!(C.ink); nvg.StrokeWidth!(1.5); nvg.Stroke!();
		/* 头巾 */
		nvg.BeginPath!(); nvg.Rect!(gx - 7, Y(gy - 4), 14, 4); nvg.FillColor!(C.verm); nvg.Fill!();
		/* 举起的锤（砸下去时向下） */
		const armY = g.hit > 0 ? gy - 2 : gy - 12;
		nvg.BeginPath!(); nvg.MoveTo!(gx + 5, Y(gy - 4)); nvg.LineTo!(gx + 11, Y(armY));
		nvg.StrokeColor!(C.deep); nvg.StrokeWidth!(2); nvg.Stroke!();
		nvg.BeginPath!(); nvg.Rect!(gx + 8, Y(armY + 5), 7, 5);
		nvg.FillColor!(C.ink); nvg.Fill!();
	}

	for (const sp of E.sappers) {
		const x = FX + sp.c * CELL + CELL / 2;
		nvg.BeginPath!(); nvg.Rect!(x - 4.5, Y(sp.y + 6), 9, 13); nvg.FillColor!(C.deep); nvg.Fill!();
		nvg.BeginPath!(); nvg.MoveTo!(x - 8, Y(sp.y - 9)); nvg.LineTo!(x, Y(sp.y - 16)); nvg.LineTo!(x + 8, Y(sp.y - 9));
		nvg.ClosePath!(); nvg.FillColor!(mix(C.sandD, C.deep, 0.35)); nvg.Fill!();
		nvg.BeginPath!(); nvg.Circle!(x + 11, Y(sp.y - 18), 3.2); nvg.FillColor!(C.ember); nvg.Fill!();
	}
	for (const it of E.items) {
		const img = ITEM_IMG[it.kind];
		if (img === undefined) { continue; }
		const pulse = 1 + Math.sin((E.t === undefined ? 0 : E.t) * 8) * 0.06;
		const s0 = 23.8 * pulse;
		const px = it.x - s0 / 2, py = Y(it.y + s0 / 2);
		/* nvg 的空间是 y 向上，贴图会上下颠倒 —— 局部翻一次 */
		nvg.Save!();
		nvg.Translate!(0, py + s0);
		nvg.Scale!(1, -1);
		nvg.BeginPath!(); nvg.Rect!(px, 0, s0, s0);
		nvg.FillPaint!((nvg.ImagePattern as NvgFn)(px, 0, s0, s0, 0, img, 1));
		nvg.Fill!();
		nvg.Restore!();
	}
}

/* 命中反馈：不用文字（透明图在 nvg 里会发黑），改用「爆点 + 四射短线」 */
function drawFx(fx: { t: string; x: number; y: number; age: number; life: number; s: number }[]): void {
	for (const f of fx) {
		const k = clamp(f.age / f.life, 0, 1);
		const a = 1 - k;
		const big = f.t === '又来' || f.t === '筑垒' || f.t === '破' || f.t === '中';
		const col = f.t === '盾' ? C.gold : (f.t === '破' || f.t === '中' ? C.verm : C.ink);
		const r0 = (big ? 10 : 6) + k * (big ? 26 : 16);
		/* 外环 */
		nvg.BeginPath!(); nvg.Circle!(f.x, Y(f.y), r0);
		nvg.StrokeColor!(rgb(col, 0.75 * a)); nvg.StrokeWidth!(big ? 3 : 2); nvg.Stroke!();
		/* 四射短线 */
		for (let i = 0; i < 4; i++) {
			const ang = Math.PI / 4 + i * Math.PI / 2;
			const r1 = r0 * 0.5, r2 = r0 * (1.05 + k * 0.25);
			nvg.BeginPath!();
			nvg.MoveTo!(f.x + Math.cos(ang) * r1, Y(f.y - Math.sin(ang) * r1));
			nvg.LineTo!(f.x + Math.cos(ang) * r2, Y(f.y - Math.sin(ang) * r2));
			nvg.StrokeColor!(rgb(col, 0.85 * a)); nvg.StrokeWidth!(2); nvg.Stroke!();
		}
		/* 中心点 */
		if (k < 0.5) {
			nvg.BeginPath!(); nvg.Circle!(f.x, Y(f.y), (big ? 5 : 3.5) * (1 - k * 2));
			nvg.FillColor!(rgb(col, a)); nvg.Fill!();
		}
	}
}

export const BUFF_X = PLAY.x + 14, BUFF_Y = PLAY.y + 16, BUFF_W = 52, BUFF_H = 24;
/* 增益牌：HTML 烘的 20 张（攻/速/范/盾 × 层数 1-5），不透明，直接贴 */
const BUFF_IMG: { [k: string]: unknown[] } = {};
for (const k of ['atk', 'spd', 'range', 'shield']) {
	const arr: unknown[] = [];
	for (let n = 1; n <= 5; n++) {
		arr.push((nvg.CreateImage as NvgFn)(Math.round(BUFF_W * 1.72), Math.round(BUFF_H * 1.72),
			'Image/StartUI/ent_buff_' + k + '_' + n + '.png'));
	}
	BUFF_IMG[k] = arr;
}
/** 画一张不透明贴图（nvg 空间 y 向上，需要局部翻转） */
function imgAt(img: unknown, x: number, y: number, w: number, h: number, a = 1): void {
	const py = Y(y + h);
	nvg.Save!();
	nvg.Translate!(0, py + h);
	nvg.Scale!(1, -1);
	nvg.BeginPath!(); nvg.Rect!(x, 0, w, h);
	nvg.FillPaint!((nvg.ImagePattern as NvgFn)(x, 0, w, h, 0, img, a));
	nvg.Fill!();
	nvg.Restore!();
}

function drawBuffChips(buff: { atk: number; spd: number; range: number; shield: number }): void {
	let shown = 0;
	for (const k of ['atk', 'spd', 'range', 'shield'] as ('atk' | 'spd' | 'range' | 'shield')[]) {
		const n = buff[k];
		if (n <= 0) { continue; }
		const arr = BUFF_IMG[k];
		const img = arr === undefined ? undefined : arr[Math.min(5, n) - 1];
		if (img !== undefined) {
			imgAt(img, BUFF_X + shown * 58, BUFF_Y, BUFF_W, BUFF_H);
		}
		shown++;
	}
}

/* 过场字幕：三张烘好的纸带，按 trans 的时间做淡入淡出 + 上浮 */
const BANNER_IMG: unknown[] = [
	(nvg.CreateImage as NvgFn)(Math.round(460 * 1.72), Math.round(96 * 1.72), 'Image/StartUI/ent_banner0.png'),
	(nvg.CreateImage as NvgFn)(Math.round(460 * 1.72), Math.round(96 * 1.72), 'Image/StartUI/ent_banner1.png'),
	(nvg.CreateImage as NvgFn)(Math.round(460 * 1.72), Math.round(96 * 1.72), 'Image/StartUI/ent_banner2.png'),
];
function drawBanner(trans: { t: number; next: number } | undefined): void {
	if (trans === undefined) { return; }
	const T2 = trans.t;
	const inA = clamp((T2 - 0.10) / 0.30, 0, 1);
	const outA = T2 > 1.40 ? clamp((1.80 - T2) / 0.40, 0, 1) : 1;
	const a = inA * outA;
	if (a <= 0.01) { return; }
	const rise = (1 - inA) * 26;
	/* 压暗 */
	nvg.BeginPath!(); nvg.Rect!(PLAY.x, Y(PLAY.y + PLAY.h), PLAY.w, PLAY.h);
	nvg.FillColor!(rgb(C.paper, 0.55 * a)); nvg.Fill!();
	const img = BANNER_IMG[Math.min(2, trans.next)];
	if (img === undefined) { return; }
	const bw = 460, bh = 96;
	const bx = PLAY.x + (PLAY.w - bw) / 2;
	const by = PLAY.y + PLAY.h * 0.52 - bh / 2 + rise;
	imgAt(img, bx, by, bw, bh, a);
}
