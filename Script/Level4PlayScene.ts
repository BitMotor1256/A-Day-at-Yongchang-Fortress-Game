// 第四关 · 游戏界面 + 完整玩法
//
// 玩法照 02-可玩原型/lv4-敌台-完整版.html 的 update() 逐段搬：常量、判定表、
// 跳的曲线、火把收支、箭的提前量全部照抄，不做「差不多」的改写。
// 画面：Script/Level4Canvas（nvg）；HUD：DrawNode + Label。
import { bindSkipP } from 'Script/SkipKey';
import { Color, DrawNode, KeyName, Label, Node, Rect, Size, Sprite, Vec2 } from 'Dora';
import { createSceneFrame } from 'Script/SceneFrame';
import { createCanvas } from 'Script/Level4Canvas';
import { playBgm, stopBgm, playLevelTrack, stopLevelTrack } from 'Script/Bgm';
import { isPaused } from 'Script/Pause';
import { Audio } from 'Dora';

const W = 1280, H = 800;
const FONT_R = 'Font/SourceHanSerifSC-Regular.ttf';
const FONT_B = 'Font/SourceHanSerifSC-SemiBold.ttf';

/* 版面 */
const PX = 112, PY = 86, PW = 1056, PH = 514;
const PW_R = PX + PW;
const GROUND = 486;
const HERO_X = 400;

/* 玩法常量（照抄完整版） */
const SPEED = 460, JUMP_V = 780, GRAV = 2050, BODY_H = 150;
const JUMP_CUT = 0.42, JUMP_CUT_VY = 260;
const TW_N = 12, TW_FIRST = 520, TW_STEP = 2440, TOWER_H = 160;
const GOAL_X = TW_FIRST + (TW_N - 1) * TW_STEP;
const TORCH_DRAIN = 0.072, AIR_DRAIN = 0.088, TOWER_GIVE = 0.25, TOWER_BURN = 22.0;
const FLY_T = 0.85, RAMP = 0.22;
const LOW_Y = GROUND - 30, HIGH_Y = GROUND - 200;

/* 色 */
const C_PAPER2 = Color(243, 234, 211, 255);
const C_SANDL = Color(227, 218, 186, 255);
const C_SANDD = Color(197, 188, 156, 255);
const C_SEAM = Color(168, 159, 127, 255);
const C_INK = Color(36, 73, 70, 255);
const C_DEEP = Color(23, 51, 48, 255);
const C_VERM = Color(163, 59, 42, 255);
const C_EMBER = Color(236, 168, 84, 255);

const clamp = (v: number, a: number, b: number): number => (v < a ? a : (v > b ? b : v));
const rgb = (c: Color.Type, a: number): Color.Type => Color(c.r, c.g, c.b, Math.round(clamp(a, 0, 1) * 255));
const Y = (v: number): number => H - v;

/* 关卡布局（照抄完整版，三条硬规矩验过，别改） */
const STONES = [
	{ x: 950, w: 56, h: 34 }, { x: 2450, w: 56, h: 34 }, { x: 4140, w: 74, h: 96 },
	{ x: 7520, w: 56, h: 34 }, { x: 9210, w: 56, h: 34 }, { x: 11090, w: 56, h: 34 },
	{ x: 14280, w: 56, h: 34 }, { x: 16160, w: 74, h: 96 }, { x: 17660, w: 56, h: 34 },
	{ x: 21230, w: 56, h: 34 }, { x: 22730, w: 56, h: 34 }, { x: 24420, w: 56, h: 34 },
];
const FOES = [
	{ x: 1503, hi: 1 }, { x: 3007, hi: 1 }, { x: 3807, hi: 1 }, { x: 4702, hi: 1 }, { x: 5322, hi: 1 }, { x: 6020, hi: 0 },
	{ x: 6587, hi: 1 }, { x: 8091, hi: 1 }, { x: 8801, hi: 1 }, { x: 9786, hi: 1 }, { x: 10676, hi: 1 }, { x: 11671, hi: 1 },
	{ x: 12381, hi: 1 }, { x: 12590, hi: 0 }, { x: 13175, hi: 1 }, { x: 14065, hi: 1 }, { x: 14870, hi: 1 }, { x: 15580, hi: 1 },
	{ x: 16755, hi: 1 }, { x: 18260, hi: 1 }, { x: 19060, hi: 1 }, { x: 19350, hi: 0 }, { x: 19954, hi: 1 }, { x: 20574, hi: 1 },
	{ x: 21840, hi: 1 }, { x: 23344, hi: 1 }, { x: 24054, hi: 1 }, { x: 25039, hi: 1 }, { x: 25929, hi: 1 }, { x: 26300, hi: 0 },
];
const PICKUP_XS: number[] = [];
for (let x = 1400; x < 25000; x += 2400) { PICKUP_XS.push(x); }

export type Level4PlayResult = {
	won: boolean; secs: number; fires: number; minTorch: number;
	passed: number; torch: number; failKind: string;
};
export type Level4PlayOpts = {
	onQuit: (this: void) => void;
	onFinish: (this: void, r: Level4PlayResult) => void;
};
export type Level4Play = { destroy: () => void };

export function createLevel4PlayScene(opts: Level4PlayOpts): Level4Play {
	playLevelTrack('Audio/lv4_music.ogg');   // 四关曲
	const frame = createSceneFrame(0.18);
	const root = frame.inner;

	/* ══════════ 状态 ══════════ */
	const S = {
		phase: 'play' as 'play' | 'lose' | 'win',
		x: 0, scroll: 0, time: 0, uiT: 0, run: 0,
		y: 0, vy: 0, onGround: true, hold: false, keyDown: false,
		torch: 1, minTorch: 1, fires: 0, prevSin: 0, failKind: 'stone', fi: 0,
		shake: 0, hit: 0, endT: 0,
		towers: [] as { i: number; x: number; lit: number; burned: boolean; pop: number }[],
		picks: [] as { x: number; taken: boolean }[],
		arrows: [] as { x: number; y: number; hi: boolean; vx: number; prevX: number }[],
		parts: [] as { x: number; y: number; vx: number; vy: number; life: number; max: number; r: number; c: Color.Type }[],
	};
	for (let i = 0; i < TW_N; i++) {
		S.towers.push({ i: i, x: TW_FIRST + i * TW_STEP, lit: 0, burned: false, pop: 0 });
	}
	for (const px of PICKUP_XS) { S.picks.push({ x: px, taken: false }); }

	const nightM = (): number => clamp((S.x - (TW_FIRST + 7 * TW_STEP - 300)) / 600, 0, 1);
	const speedNow = (): number => SPEED * (1 + RAMP * clamp(S.x / GOAL_X, 0, 1));

	/* 跑动帧号：画布每帧读它 */
	let heroFrame = 0;

	/* ══════════ 画面层 ══════════ */
	const canvas = createCanvas(root);
	canvas.node.onRender((): boolean => {
		canvas.paint({
			scroll: S.scroll, night: nightM(), flash: 0, shake: S.shake, hit: S.hit,
			hero: { x: S.x, y: S.y, torch: S.torch },
			towers: S.towers, arrows: S.arrows, picks: S.picks, parts: S.parts, time: S.uiT,
			heroFrame: heroFrame,
		});
		return false;
	});

	/* 王梓已经画进画布（Level4Canvas.drawHero），这里只留脚下影子 */
	const heroShadow = DrawNode()!;
	heroShadow.addTo(root);

	/* ══════════ HUD ══════════ */
	const hud = DrawNode()!;
	hud.addTo(root);
	const hudText = Node();
	hudText.addTo(root);

	const LS = 0.71;
	const label = (font: string, size: number, c: Color.Type, x: number, y: number, ax: number, ls: number): Label.Type => {
		const lb = Label(font + ';' + Math.round(size * 2) + ';true')!;
		lb.color = c;
		lb.anchor = Vec2(ax, 1);
		lb.scaleX = LS; lb.scaleY = LS;
		lb.position = Vec2(x, Y(y) + size);
		if (ls > 0) { lb.spacing = Math.round(ls * 2); }
		lb.addTo(hudText);
		return lb;
	};

	const HDR_CY = 18 + 25;
	const tChapter = label(FONT_B, 20, C_DEEP, 24, HDR_CY + 7, 0, 2.5);
	tChapter.text = '肆 · 敌台';
	const tSub = label(FONT_R, 12.5, rgb(C_INK, 0.72), 166, HDR_CY + 4, 0, 1);
	tSub.text = '火光传十二座';
	const tPct = label(FONT_B, 14, rgb(C_INK, 0.7), 566, HDR_CY + 4, 0, 0.4);
	tPct.text = '100%';
	const tFeng = label(FONT_B, 18, C_PAPER2, 1046, HDR_CY + 6, 0.5, 0);
	tFeng.text = '0';
	const tFengLab = label(FONT_B, 13, rgb(C_INK, 0.65), 1046 + 26, HDR_CY + 4, 0, 1);
	tFengLab.text = '烽';
	/* 火把告急的牌面文字（牌子在 hud 里画，字在这里） */

	const tSpace = label(FONT_B, 17, C_DEEP, 132 + 75, 614 + 52 + 28, 0.5, 3);
	tSpace.text = '空 格';
	const tJump = label(FONT_B, 26, C_DEEP, 132 + 172, 614 + 52 + 30, 0, 0);
	tJump.text = '跳';
	const rows = ['石堆 · 低箭', '高箭', '点台', '几烽'];
	const vals = ['小石点跳，大石按住', '站着别动', '自动引火，火把回一点', '到城楼时还亮着几座'];
	for (let i = 0; i < rows.length; i++) {
		const ry = 614 + 58 + i * 30;
		const k = label(FONT_B, 14, C_DEEP, 416, ry, 0, 1.2);
		k.text = rows[i]!;
		const v = label(FONT_R, 13, rgb(C_INK, 0.82), 526, ry, 0, 0.3);
		v.text = vals[i]!;
	}

	/* ══════════ 结算交接 ══════════ */
	let finished = false;
	const endRun = (won: boolean): void => {
		if (finished) { return; }
		finished = true;
		stopLevelTrack();
		opts.onFinish({
			won: won, secs: S.time, fires: S.fires, minTorch: S.minTorch,
			passed: S.towers.filter((t) => t.x <= S.x).length,
			torch: S.torch, failKind: S.failKind,
		});
	};
	const die = (kind: string): void => {
		if (S.phase !== 'play') { return; }
		S.phase = 'lose';
		S.endT = 0;
		S.failKind = kind;
		Audio.play('Audio/sfx4_cannon.wav');   // 撞上障碍 / 被击中
		S.shake = 1;   // 撞一下整屏抖
		S.hit = 1;     // 朱红放射线
	};
	const win = (): void => {
		if (S.phase !== 'play') { return; }
		S.phase = 'win';
		S.endT = 0;
	};

	/* ══════════ 玩法更新（照抄 update） ══════════ */
	const update = (dt: number): void => {
		if (isPaused()) { return; }   // 设置面板打开时暂停
		for (let i = S.parts.length - 1; i >= 0; i--) {
			const p = S.parts[i]!;
			p.x += p.vx * dt; p.y += p.vy * dt; p.vy -= 520 * dt; p.life -= dt;
			if (p.life <= 0) { S.parts.splice(i, 1); }
		}
		if (S.phase !== 'play') {
			/* 定格 0.45 秒再交棒：抖动 0.38 秒、放射线 0.6 秒，否则结算页一出来就盖掉了 */
			S.endT += dt;
			S.shake = Math.max(0, S.shake - dt * 1.7);
			S.hit = Math.max(0, S.hit - dt * 3.6);   // 放射线是一闪，不是慢慢散
			if (S.endT > 0.45) { endRun(S.phase === 'win'); }
			return;
		}

		S.time += dt;
		S.uiT += dt;
		S.shake = Math.max(0, S.shake - dt * 2.6);
		S.hit = Math.max(0, S.hit - dt * 1.6);

		/* 落脚扬尘 */
		if (S.onGround) {
			const sn = Math.sin(S.run * 13);
			if (S.prevSin > 0.02 && sn <= 0.02) {
				for (let i = 0; i < 3; i++) {
					S.parts.push({
						x: S.x + (Math.random() - 0.5) * 16, y: GROUND - 2,
						vx: -60 - Math.random() * 90, vy: 30 + Math.random() * 60,
						life: 0.25 + Math.random() * 0.2, max: 0.45,
						r: 1.4 + Math.random() * 1.6, c: C_SANDD,
					});
				}
			}
			S.prevSin = sn;
		}

		S.x += speedNow() * dt;
		S.run += dt;

		/* 跳跃：松手砍上升速度 */
		if (!S.onGround) {
			if (S.hold && !S.keyDown && S.vy > JUMP_CUT_VY) { S.vy *= JUMP_CUT; S.hold = false; }
			S.vy -= GRAV * dt;
			S.y += S.vy * dt;
			if (S.y <= 0) {
				S.y = 0; S.vy = 0; S.onGround = true;
			}
		}

		/* 火把：夜里多烧 25% */
		const drainMul = 1 + 0.25 * nightM();
		S.torch = Math.max(0, S.torch - (TORCH_DRAIN * drainMul + (S.onGround ? 0 : AIR_DRAIN)) * dt);
		if (S.torch < S.minTorch) { S.minTorch = S.torch; }

		/* 点台 */
		for (const t of S.towers) {
			if (!t.burned && Math.abs(S.x - t.x) < 50) {
				t.burned = true; t.lit = TOWER_BURN; t.pop = 1;
				S.torch = Math.min(1, S.torch + TOWER_GIVE * (1 + 0.35 * nightM()));
				S.fires++;
				Audio.play('Audio/sfx4_report.wav');   // 点亮烽火台
				for (let i = 0; i < 12; i++) {
					S.parts.push({
						x: t.x + (Math.random() - 0.5) * 40, y: GROUND - TOWER_H - 10 + (Math.random() - 0.5) * 20,
						vx: (Math.random() - 0.5) * 200, vy: 160 + Math.random() * 200,
						life: 0.4 + Math.random() * 0.3, max: 0.7,
						r: 2 + Math.random() * 3, c: C_EMBER,
					});
				}
			}
			if (t.lit > 0) { t.lit = Math.max(0, t.lit - dt); }
			if (t.pop > 0) { t.pop = Math.max(0, t.pop - dt * 1.6); }
		}

		/* 油壶 */
		for (const pk of S.picks) {
			if (pk.taken || Math.abs(S.x - pk.x) > 34 || S.y > 80) { continue; }
			pk.taken = true;
			Audio.play('Audio/sfx4_pickup.wav');
			S.torch = Math.min(1, S.torch + 0.15);
			/* 拾取：一圈向外甩的火星（成环，读得出「爆了一下」）+ 几粒上浮的亮片 */
			for (let i = 0; i < 14; i++) {
				const a = (i / 14) * 6.2832 + Math.random() * 0.2;
				const sp = 150 + Math.random() * 90;
				S.parts.push({
					x: pk.x, y: GROUND - 22,
					vx: Math.cos(a) * sp, vy: 40 + Math.sin(a) * sp * 0.7 + 90,
					life: 0.55 + Math.random() * 0.25, max: 0.8,
					r: 2.4 + Math.random() * 2.0, c: C_EMBER,
				});
			}
			for (let i = 0; i < 6; i++) {
				S.parts.push({
					x: pk.x + (Math.random() - 0.5) * 16, y: GROUND - 30,
					vx: (Math.random() - 0.5) * 40, vy: 120 + Math.random() * 70,
					life: 0.75 + Math.random() * 0.25, max: 1.0,
					r: 3.0 + Math.random() * 2.0, c: C_PAPER2,
				});
			}
		}

		/* 撞石 */
		for (const s of STONES) {
			if (S.x > s.x - 8 && S.x < s.x + s.w + 8 && S.y < s.h) { die('stone'); return; }
		}

		/* 箭：提前量按当前速度现算 */
		const lead = speedNow() * FLY_T;
		while (S.fi < FOES.length && S.x >= FOES[S.fi]!.x - lead) {
			const f = FOES[S.fi]!;
			S.fi++;
			S.arrows.push({
				x: PW_R + 40, prevX: PW_R + 40, y: f.hi === 1 ? HIGH_Y : LOW_Y, hi: f.hi === 1,
				vx: -((PW_R + 40) - HERO_X) / FLY_T,
			});
		}
		for (let i = S.arrows.length - 1; i >= 0; i--) {
			const a = S.arrows[i]!;
			a.prevX = a.x;
			a.x += a.vx * dt;
			if (a.prevX > HERO_X && a.x <= HERO_X) {
				const top = GROUND - S.y - BODY_H, bot = GROUND - S.y;
				if (a.y >= top && a.y <= bot) { die(a.hi ? 'high' : 'low'); return; }
			}
			if (a.x < PX - 80) { S.arrows.splice(i, 1); }
		}

		if (S.torch <= 0) { die('torch'); return; }
		if (S.x >= GOAL_X) { win(); return; }

		S.scroll = Math.max(0, S.x - HERO_X);
	};

	/* ══════════ 每帧 ══════════ */
	const tick = (dt: number): boolean => {
		update(Math.min(0.05, dt));

		/* 跑动帧：交给画布 */
		const tt = ((S.run * 13) / 6.283185307179586) % 1;
		heroFrame = S.onGround ? Math.min(3, Math.floor(tt * 4)) : 2;
		heroShadow.clear();
		heroShadow.drawEllipse(Vec2(HERO_X + 2, Y(GROUND + 4)),
			Math.max(10, 30 - S.y * 0.06), 6, rgb(C_DEEP, Math.max(0.04, 0.20 - S.y * 0.0004)));

		/* HUD */
		hud.clear();
		hud.drawRect(Rect(0, Y(1.5), W, 1.5), rgb(C_INK, 0.30));
		hud.drawRect(Rect(0, Y(H), W, 1.5), rgb(C_INK, 0.30));
		hud.drawRect(Rect(0, 0, 1.5, H), rgb(C_INK, 0.30));
		hud.drawRect(Rect(W - 1.5, 0, 1.5, H), rgb(C_INK, 0.30));

		/* 火把图标 */
		{
			const tx = 336 + 13, shaftTop = HDR_CY + 2, shaftBot = HDR_CY + 17;
			hud.drawSegment(Vec2(tx, Y(shaftBot)), Vec2(tx, Y(shaftTop)), 2.5, rgb(C_INK, 0.95));
			hud.drawRect(Rect(tx - 5, Y(shaftTop - 5 + 8), 10, 8), C_SANDL, 2, rgb(C_INK, 0.9));
			const fh = 10 + 13 * S.torch;
			const wob = Math.sin(S.uiT * 9) * 1;
			const fx = tx + wob, fy = shaftTop - 6;
			const flame: Vec2.Type[] = [
				Vec2(fx - 6, Y(fy)), Vec2(fx - 8, Y(fy - fh * 0.55)), Vec2(fx, Y(fy - fh)),
				Vec2(fx + 8, Y(fy - fh * 0.55)), Vec2(fx + 6, Y(fy)),
			];
			const fc = S.torch < 0.28 ? C_VERM : C_EMBER;
			const vv: [Vec2.Type, Color.Type][] = [];
			for (const v of flame) { vv.push([v, rgb(fc, 0.95)]); }
			hud.drawVertices(vv);
			hud.drawPolyline([flame[0]!, flame[1]!, flame[2]!, flame[3]!, flame[4]!], 2, rgb(C_INK, 0.85), true);
		}

		/* 油量条 */
		hud.drawRect(Rect(370, Y(HDR_CY + 6), 176, 11), rgb(C_DEEP, 0.18));
		hud.drawRect(Rect(370, Y(HDR_CY + 6), 176 * S.torch, 11), S.torch < 0.28 ? C_VERM : C_EMBER);
		for (let i = 1; i < 4; i++) {
			const gx = 370 + 176 * i / 4;
			hud.drawSegment(Vec2(gx, Y(HDR_CY - 3.5)), Vec2(gx, Y(HDR_CY + 3.5)), 1, rgb(C_PAPER2, 0.55));
		}
		/* 火把告急：条框呼吸 + 数字变红（照 drawTorchGauge 的 low / crit） */
		const lowTorch = S.torch < 0.28, critTorch = S.torch < 0.12;
		const pulse = 0.5 + 0.5 * Math.sin(S.uiT * (critTorch ? 12 : 7));
		hud.drawRect(Rect(370, Y(HDR_CY + 6), 176, 11), Color(0, 0, 0, 0), 1.8,
			rgb(C_INK, 0.55 + (lowTorch ? 0.4 * pulse : 0)));
		/* 十二格 */
		for (let i = 0; i < TW_N; i++) {
			const tw = S.towers[i]!;
			const px = 686 + i * 24, py = HDR_CY - 4;
			const c = tw.lit > 0 ? C_EMBER : (tw.burned ? C_SANDD : rgb(C_DEEP, 0.10));
			hud.drawRect(Rect(px, Y(py + 8), 19, 8), c);
			hud.drawRect(Rect(px, Y(py + 8), 19, 8), Color(0, 0, 0, 0), 1, rgb(C_INK, 0.35));
		}

		/* 烽章 */
		hud.drawCircle(Vec2(1046, Y(HDR_CY)), 17, C_VERM);
		hud.drawRing(Vec2(1046, Y(HDR_CY)), 15.6, 17.4, rgb(C_INK, 0.8));

		/* 提示带 */
		hud.drawRect(Rect(PX, Y(614 + 1.5), PW, 1.5), rgb(C_INK, 0.45));
		hud.drawRect(Rect(132, Y(614 + 52 + 44), 150, 44), C_PAPER2, 2, rgb(C_INK, 0.62));
		for (let i = 0; i < 4; i++) {
			hud.drawRect(Rect(400, Y(614 + 58 + i * 30 + 3), 4, 15), C_SEAM);
		}

		/* 面板墨框 + 外侧硬投影 */
		hud.drawRect(Rect(PX + PW, Y(PY + 9 + PH), 9, PH), rgb(C_DEEP, 0.28));
		hud.drawRect(Rect(PX + 9, Y(PY + PH + 9), PW, 9), rgb(C_DEEP, 0.28));
		hud.drawRect(Rect(PX, Y(PY + 3.4), PW, 3.4), C_INK);
		hud.drawRect(Rect(PX, Y(PY + PH), PW, 3.4), C_INK);
		hud.drawRect(Rect(PX, Y(PY + PH), 3.4, PH), C_INK);
		hud.drawRect(Rect(PX + PW - 3.4, Y(PY + PH), 3.4, PH), C_INK);

		/* 文字 */
		tPct.text = Math.round(S.torch * 100) + '%';
		tPct.color = S.torch < 0.28 ? C_VERM : rgb(C_INK, 0.7);
		tFeng.text = '' + S.towers.filter((t) => t.burned && t.lit > 0).length;
		const n = nightM();
		tSub.text = n > 0.5 ? '夜 · 只照得到火把一圈' : '火光传十二座';
		tSub.color = n > 0.5 ? rgb(C_VERM, 0.85) : rgb(C_INK, 0.72);
		return false;
	};
	root.schedule(tick);

	/* ══════════ 输入 ══════════ */
	const jump = (): void => {
		if (S.phase !== 'play' || !S.onGround) { return; }
		S.vy = JUMP_V;
		S.onGround = false;
		S.hold = true;
		S.keyDown = true;
	};
	bindSkipP(root, (): number => 999, (): void => { win(); });
	root.onKeyDown((key: KeyName): boolean => {
		if (key === KeyName.Space) { S.keyDown = true; jump(); return true; }
		return false;
	});
	root.onKeyUp((key: KeyName): boolean => {
		if (key === KeyName.Space) { S.keyDown = false; return true; }
		return false;
	});
	frame.input.onTapBegan((): void => { jump(); });
	frame.input.onTapEnded((): void => { S.keyDown = false; S.hold = false; });

	print('[Level4Play] 玩法就绪');
	return {
		destroy: (): void => { root.unschedule(); frame.destroy(); },
	};
}
