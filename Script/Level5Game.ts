import { Audio } from 'Dora';
// 第五关 · 玩法逻辑（照 lv5-瓮城-完整版.html 逐段搬）
//
// 只放逻辑，不碰绘制。Level5Canvas 每帧读 S 来画。
import { CELL, COLS, ROWS, FX, FY, FW, WALL_Y, BWALK, BW, PLAT } from 'Script/Level5Canvas';

const clamp = (v: number, a: number, b: number): number => (v < a ? a : (v > b ? b : v));

/* ── 常量（照 HTML） ── */
const DROP_CHANCE = 0.12;
const DROP_PITY = 6;
const SAPPERS = { every: 9, spd: 2.4, max: 2 };
const BULLET_SPD = 250;
const SHOOT_LO = 2.6, SHOOT_HI = 5.2;
const FIRE_CD = 0.26;
const ARROW_SPD = 620;
const WAVES = [
	{ n: 30, spd: 108, rocks: 20, ref: 4.0, batch: 6, walls: 4 },
	{ n: 45, spd: 120, rocks: 26, ref: 3.4, batch: 8, walls: 7 },
	{ n: 270, spd: 132, rocks: 32, ref: 2.5, batch: 24, walls: 10 },
];
const FIRST_BATCH = 26;
const DOWN_ROWS = 2;

export type Cell = { cx: number; cy: number; ox: number; oy: number };
export type Worm = {
	cells: Cell[]; dir: number; timer: number; k: number; step: number;
	shootT?: number; chew?: number; stuck?: number; lastRow?: number;
};
export type Rock = { c: number; r: number; hp: number; max: number; poison: boolean };
export type Arrow = { x: number; y: number; dir: number; vx: number; vy: number; life: number; pierce: number; hits: number };
export type Bullet = { x: number; y: number; vx: number; vy: number; life: number };
export type Sapper = { c: number; y: number; vy: number; lastDrop: number };
/** 攻城兵：虫爬到最底行后脱落，钉在墙根持续砸墙 */
export type Siege = { c: number; hit: number };
export type Item = { x: number; y: number; vy: number; kind: string; life: number };
export type Fx = { t: string; x: number; y: number; age: number; life: number; s: number };

export type GameState = {
	wave: number; hp: number; hearts: number; kills: number; shots: number; t: number;
	worms: Worm[]; rocks: Rock[]; arrows: Arrow[]; bullets: Bullet[]; sappers: Sapper[];
	items: Item[]; fx: Fx[]; siege: Siege[];
	arch: number; cool: number[]; drag: number; dragT: number;
	archerT: number;
	dropGap: number; rockGap: number; lastKind: string;
	sapT: number; refT: number; left: number; hurtT: number;
	buff: { atk: number; spd: number; range: number; shield: number };
	buffT: { atk: number; spd: number; range: number; shield: number };
	trans: { t: number; next: number } | undefined;
	done: boolean; won: boolean; failKind: string; gateCool: number;
	siegeT: number; gateHit: number;
};

export function newGame(): GameState {
	return {
		wave: 0, hp: 24, hearts: 5, kills: 0, shots: 0, t: 0,
		worms: [], rocks: [], arrows: [], bullets: [], sappers: [], items: [], fx: [], siege: [],
		arch: 1, cool: [0], drag: -1, dragT: 0,
		archerT: FX + FW * 0.30,
		dropGap: 0, rockGap: 0, lastKind: '',
		sapT: SAPPERS.every, refT: WAVES[0]!.ref, left: 0, hurtT: 0,
		buff: { atk: 0, spd: 0, range: 0, shield: 0 },
		buffT: { atk: 0, spd: 0, range: 0, shield: 0 },
		trans: undefined, done: false, won: false, failKind: '', gateCool: 0, siegeT: 0, gateHit: 0,
	};
}

/* ── 弓手 ── */
export function archPos(S: GameState): { x: number; y: number } {
	return { x: S.archerT, y: WALL_Y + BWALK / 2 };
}
export function projectToWall(S: GameState, px: number): void {
	S.archerT = clamp(px, FX + 14, FX + FW - 14);
}

/* ── 虫 ── */
export function wormSpeed(S: GameState, w: Worm): number {
	const base = WAVES[S.wave]!.spd;
	const k = clamp(1 - w.cells.length / 24, 0, 1);
	return base * (1 + k * 0.5);
}
function makeWormCells(n: number, dir: number, row: number): Cell[] {
	n = Math.min(n, COLS - 2);
	const cells: Cell[] = [];
	for (let i = 0; i < n; i++) {
		const cx = dir > 0 ? (n - 1 - i) : (COLS - n + i);
		cells.push({ cx: cx, cy: row, ox: cx, oy: row });
	}
	return cells;
}
function makeWorm(n: number, dir: number, row: number): Worm {
	return {
		cells: makeWormCells(n, dir, row), dir: dir, timer: 0, k: 1, step: CELL / 40,
		shootT: SHOOT_LO + Math.random() * (SHOOT_HI - SHOOT_LO),
	};
}
function rockAtCell(S: GameState, c: number, r: number): Rock | undefined {
	for (const k of S.rocks) { if (k.c === c && k.r === r) { return k; } }
	return undefined;
}
function rockAt(S: GameState, c: number, r: number): boolean {
	for (const k of S.rocks) { if (k.c === c && k.r === r) { return true; } }
	return false;
}
function takenByOther(S: GameState, worm: Worm, cx: number, cy: number): boolean {
	for (const w of S.worms) {
		if (w === worm) { continue; }
		for (const c of w.cells) { if (c.cx === cx && c.cy === cy) { return true; } }
	}
	return false;
}
export function cellXY(S: GameState, w: Worm, c: Cell): { x: number; y: number } {
	const k = w.k === undefined ? 1 : w.k;
	return {
		x: FX + (c.ox + (c.cx - c.ox) * k) * CELL + CELL / 2,
		y: FY + (c.oy + (c.cy - c.oy) * k) * CELL + CELL / 2,
	};
}

function stepWorm(S: GameState, worm: Worm): void {
	const cells = worm.cells;
	if (cells.length === 0) { return; }
	const h = cells[0]!;

	if (worm.lastRow === h.cy) { worm.stuck = (worm.stuck ?? 0) + 1; }
	else { worm.lastRow = h.cy; worm.stuck = 0; }
	if ((worm.stuck ?? 0) >= 8 && h.cy < ROWS - 1) {
		worm.stuck = 0;
		let v = rockAtCell(S, h.cx, h.cy + 1);
		if (v === undefined) { v = rockAtCell(S, h.cx, h.cy + 2); }
		if (v === undefined) { v = rockAtCell(S, h.cx + worm.dir, h.cy); }
		if (v !== undefined) {
			S.rocks = S.rocks.filter(k => k !== v);
			S.fx.push({ t: '撞', x: FX + v.c * CELL + CELL / 2, y: FY + v.r * CELL, age: 0, life: 0.5, s: 26 });
		} else {
			for (const c of cells) { c.cy = Math.min(ROWS - 1, c.cy + 1); }
			worm.lastRow = h.cy;
		}
	}

	const nx = h.cx + worm.dir;
	const inField = nx >= 0 && nx < COLS;
	const rk = rockAtCell(S, nx, h.cy);
	const blocked = !inField || rk !== undefined || takenByOther(S, worm, nx, h.cy);

	if (rk !== undefined && rk.poison) {
		for (const c of cells) { c.ox = c.cx; c.oy = c.cy; }
		for (let i = cells.length - 1; i > 0; i--) { cells[i]!.cx = cells[i - 1]!.ox; cells[i]!.cy = cells[i - 1]!.oy; }
		h.cy++;
		S.fx.push({ t: '焦', x: FX + h.cx * CELL + CELL / 2, y: FY + h.cy * CELL, age: 0, life: 0.5, s: 24 });
		if (h.cy >= ROWS - 1) {
			/* 到底行：这一节脱落，钉在墙根当攻城兵 */
			S.siege.push({ c: h.cx, hit: 0 });
			S.fx.push({ t: '落', x: FX + h.cx * CELL + CELL / 2, y: WALL_Y - 8, age: 0, life: 0.5, s: 24 });
			worm.cells.shift();
		}
		return;
	}

	if (!blocked) {
		for (const c of cells) { c.ox = c.cx; c.oy = c.cy; }
		for (let i = cells.length - 1; i > 0; i--) { cells[i]!.cx = cells[i - 1]!.ox; cells[i]!.cy = cells[i - 1]!.oy; }
		h.cx = nx;
		return;
	}

	for (const c of cells) { c.ox = c.cx; c.oy = c.cy; }
	const rowBusy = (dd: number): boolean => {
		const target = h.cy + dd;
		if (target >= ROWS) { return true; }
		for (const o of S.worms) {
			if (o === worm) { continue; }
			for (const c of o.cells) { if (c.cy === target) { return true; } }
		}
		return false;
	};
	const shiftOk = (dd: number): boolean => {
		const ny = h.cy + dd;
		if (ny >= ROWS || rowBusy(dd)) { return false; }
		return !rockAt(S, h.cx, ny) && !takenByOther(S, worm, h.cx, ny);
	};
	let d = 0;
	if (shiftOk(DOWN_ROWS)) { d = DOWN_ROWS; }
	else if (shiftOk(1)) { d = 1; }
	if (d === 0) {
		if (h.cy + 1 >= ROWS - 1) {
			S.siege.push({ c: h.cx, hit: 0 });
			S.fx.push({ t: '落', x: FX + h.cx * CELL + CELL / 2, y: WALL_Y - 8, age: 0, life: 0.5, s: 24 });
			worm.cells.shift();
			return;
		}
		worm.dir = -worm.dir;
		return;
	}
	for (const c of cells) { c.cy += d; }
	worm.dir = -worm.dir;
}

function hitGate(S: GameState): void {
	if (S.buff.shield > 0) {
		S.buff.shield--;
		S.fx.push({ t: '盾', x: FX + FW / 2, y: WALL_Y - 10, age: 0, life: 0.6, s: 30 });
	} else {
		S.hp--;
		S.failKind = 'gate';
		if (S.hp <= 0) { endRun(S, false); }
	}
	S.fx.push({ t: '破', x: FX + FW / 2, y: WALL_Y - 10, age: 0, life: 0.7, s: 30 });
}

function hitCell(S: GameState, w: Worm, ci: number, vertical: boolean): void {
	if (w.cells[ci] === undefined) { return; }
	const c = w.cells[ci]!;
	const p = cellXY(S, w, c);
	S.kills++;
	S.dropGap++;
	if (Math.random() < DROP_CHANCE || S.dropGap >= DROP_PITY) {
		S.dropGap = 0;
		const pool = ['atk', 'spd', 'range', 'shield'].filter(k => k !== S.lastKind);
		const kind = pool[Math.floor(Math.random() * pool.length)]!;
		S.lastKind = kind;
		S.items.push({ x: p.x, y: p.y, vy: 170, kind: kind, life: 10 });
	}
	if (S.rocks.length < 44 && !S.rocks.some(k => k.c === c.cx && k.r === c.cy)) {
		S.rocks.push({ c: c.cx, r: c.cy, hp: 4, max: 4, poison: false });
	}
	const tail = w.cells.slice(ci + 1);
	w.cells = w.cells.slice(0, ci);
	if (vertical && w.cells.length > 0) {
		const canUp = w.cells.every(g => g.cy >= 1) &&
			!w.cells.some(g => rockAt(S, g.cx, g.cy - 1) || takenByOther(S, w, g.cx, g.cy - 1));
		if (canUp) {
			for (const g of w.cells) { g.cy -= 1; g.oy = g.cy; g.ox = g.cx; }
			S.fx.push({ t: '退', x: p.x, y: p.y - 22, age: 0, life: 0.45, s: 20 });
		}
	}
	if (tail.length > 0) {
		S.worms.push({ cells: tail, dir: -w.dir, timer: 0, k: 0, step: w.step });
		S.fx.push({ t: '断', x: p.x, y: p.y - 10, age: 0, life: 0.5, s: 26 });
	}
	S.fx.push({ t: '啪', x: p.x, y: p.y - 6, age: 0, life: 0.36, s: 22 });
}

function fire(S: GameState): void {
	if (S.cool[0]! > 0) { return; }
	S.cool[0] = Math.max(0.06, FIRE_CD / (1 + 0.55 * S.buff.spd));
	const a = archPos(S);
	const n = Math.min(6, 1 + S.buff.range);   /* 每层 +1 支，封顶 6 */
	const pierce = 1 + S.buff.atk * 2;
	for (let i = 0; i < n; i++) {
		const off = (i - (n - 1) / 2) * 0.42;
		S.arrows.push({ x: a.x, y: a.y, dir: 0, vx: Math.sin(off) * 300, vy: 0, life: 2.4, pierce: pierce, hits: 0 });
	}
	S.shots += n;
	Audio.play('Audio/sfx5_arrow.wav');
	S.fx.push({ t: '嗖', x: a.x, y: a.y - 12, age: 0, life: 0.3, s: 16 });
}

function resolveArrow(S: GameState, a: Arrow): 'hit' | true | false {
	/* 敌箭对射 */
	for (let i = S.bullets.length - 1; i >= 0; i--) {
		const b = S.bullets[i]!;
		if (Math.abs(a.x - b.x) < 10 && Math.abs(a.y - b.y) < 10) {
			S.bullets.splice(i, 1);
			S.fx.push({ t: '挡', x: b.x, y: b.y, age: 0, life: 0.35, s: 18 });
			return true;
		}
	}
	/* 工兵 */
	for (let i = S.sappers.length - 1; i >= 0; i--) {
		const sp = S.sappers[i]!;
		if (Math.abs(a.x - (FX + sp.c * CELL + CELL / 2)) < CELL * 0.6 && Math.abs(a.y - sp.y) < CELL * 0.6) {
			S.sappers.splice(i, 1);
			S.fx.push({ t: '啪', x: a.x, y: a.y - 8, age: 0, life: 0.4, s: 24 });
			return true;
		}
	}
	/* 石墩 */
	const ac = Math.floor((a.x - FX) / CELL), ar2 = Math.floor((a.y - FY) / CELL);
	const rk = S.rocks.find(k => k.c === ac && k.r === ar2);
	if (rk !== undefined) {
		/* 石头：按穿透结算 —— 穿透 n 相当于打 n+1 下（穿透 1 → 2 点，穿透 2 → 3 点） */
		const rockDmg = (a.pierce === undefined ? 1 : a.pierce) + 1;
		rk.hp = (rk.hp === undefined ? 3 : rk.hp) - rockDmg;
		S.fx.push({ t: '咚', x: a.x, y: a.y - 6, age: 0, life: 0.34, s: 18 });
		if (rk.hp <= 0) {
			const bx = FX + rk.c * CELL + CELL / 2, by = FY + rk.r * CELL + CELL / 2;
			S.rocks = S.rocks.filter(k => k !== rk);
			S.fx.push({ t: '碎', x: bx, y: by, age: 0, life: 0.4, s: 16 });
			S.rockGap++;
			if (Math.random() < DROP_CHANCE * 0.5 || S.rockGap >= DROP_PITY * 2) {
				S.rockGap = 0;
				const pool = ['atk', 'spd', 'range', 'shield'].filter(k => k !== S.lastKind);
				const k2 = pool[Math.floor(Math.random() * pool.length)]!;
				S.lastKind = k2;
				S.items.push({ x: bx, y: by, vy: 170, kind: k2, life: 10 });
			}
		}
		return true;
	}
	/* 攻城兵：一箭一个 */
	for (let gi = S.siege.length - 1; gi >= 0; gi--) {
		const g = S.siege[gi]!;
		const gx = FX + g.c * CELL + CELL / 2, gy = WALL_Y - 10;
		if (Math.abs(a.x - gx) < CELL * 0.6 && Math.abs(a.y - gy) < CELL * 0.8) {
			S.siege.splice(gi, 1);
			S.fx.push({ t: '啪', x: gx, y: gy - 8, age: 0, life: 0.4, s: 24 });
			return true;
		}
	}

	/* 虫身 */
	for (let wi = 0; wi < S.worms.length; wi++) {
		const w = S.worms[wi]!;
		for (let ci = 0; ci < w.cells.length; ci++) {
			const p = cellXY(S, w, w.cells[ci]!);
			if (Math.abs(a.x - p.x) > CELL * 0.55 || Math.abs(a.y - p.y) > CELL * 0.55) { continue; }
			hitCell(S, w, ci, a.dir === 0);
			return 'hit';
		}
	}
	return false;
}

function spawnWave(S: GameState): void {
	const w = WAVES[S.wave]!;
	S.worms = [];
	S.rocks = [];
	let guard = 0;
	while (S.rocks.length < w.rocks && guard++ < 400) {
		const c = 1 + Math.floor(Math.random() * (COLS - 2));
		const r = 4 + Math.floor(Math.random() * (ROWS - 6));
		if (S.rocks.some(k => k.c === c && k.r === r)) { continue; }
		S.rocks.push({ c: c, r: r, hp: 4, max: 4, poison: false });
	}
	const first = Math.min(FIRST_BATCH, w.n);
	S.left = w.n - first;
	const n1 = Math.ceil(first / 2), n2 = first - n1;
	S.worms.push(makeWorm(n1, 1, 1));
	if (n2 > 0) { S.worms.push(makeWorm(n2, 1, 2)); }
}

export function startWave0(S: GameState): void {
	spawnWave(S);
	S.refT = WAVES[0]!.ref;
}

function resetWaveState(S: GameState): void {
	S.rocks = []; S.sappers = []; S.bullets = []; S.items = []; S.siege = []; S.siegeT = 0; S.gateHit = 0;
	S.buff = { atk: 0, spd: 0, range: 0, shield: 0 };
	S.buffT = { atk: 0, spd: 0, range: 0, shield: 0 };
	S.dropGap = 0; S.rockGap = 0; S.lastKind = '';
	S.sapT = SAPPERS.every; S.refT = WAVES[S.wave]!.ref;
	S.left = WAVES[S.wave]!.n; S.hurtT = 0;
}

function endRun(S: GameState, won: boolean): void {
	if (S.done) { return; }
	S.done = true; S.won = won;
}

/* ══════════ 主循环 ══════════ */
export function step(S: GameState, dt: number): void {
	if (S.done) { return; }
	S.t += dt;

	if (S.trans !== undefined) {
		S.trans.t += dt;
		if (S.trans.t >= 1.8) {
			S.wave = S.trans.next;
			S.trans = undefined;
			resetWaveState(S);
			spawnWave(S);
		}
		return;
	}

	if (S.cool[0]! > 0) { S.cool[0] = S.cool[0]! - dt; }
	if (S.drag >= 0) { fire(S); }

	/* 攻城兵：全场共用一个 1 秒节拍，一下掉 1 格墙 */
	for (const g of S.siege) { if (g.hit > 0) { g.hit -= dt; } }
	if (S.gateHit > 0) { S.gateHit -= dt; }
	if (S.siege.length > 0) {
		S.siegeT += dt;
		if (S.siegeT >= 1) {
			S.siegeT -= 1;
			hitGate(S);
			S.gateHit = 0.32;
			for (const g of S.siege) { g.hit = 0.28; }
		}
	} else {
		S.siegeT = 0;
	}

	/* 敌箭 */
	const axn = archPos(S);
	for (const w of S.worms) {
		if (w.cells.length === 0) { continue; }
		if (w.cells[0]!.cy >= ROWS - 1) { continue; }
		if (w.shootT === undefined) { w.shootT = SHOOT_LO + Math.random() * (SHOOT_HI - SHOOT_LO); }
		w.shootT -= dt;
		if (w.shootT <= 0) {
			w.shootT = SHOOT_LO + Math.random() * (SHOOT_HI - SHOOT_LO);
			const hx = FX + w.cells[0]!.cx * CELL + CELL / 2;
			const hy = FY + w.cells[0]!.cy * CELL + CELL / 2;
			const dx = axn.x - hx, dy = (WALL_Y + BWALK / 2) - hy;
			const len = Math.max(1, Math.sqrt(dx * dx + dy * dy));
			S.bullets.push({ x: hx, y: hy, vx: dx / len * BULLET_SPD, vy: dy / len * BULLET_SPD, life: 6 });
		}
	}
	for (let i = S.bullets.length - 1; i >= 0; i--) {
		const b = S.bullets[i]!;
		b.x += b.vx * dt; b.y += b.vy * dt; b.life -= dt;
		if (Math.abs(b.x - axn.x) < 16 && Math.abs(b.y - (WALL_Y + BWALK / 2)) < 16) {
			S.bullets.splice(i, 1);
			/* 有盾先扣盾（盾挡一切伤害），盾没了才扣血 */
			if (S.buff.shield > 0) {
				S.buff.shield--;
				S.fx.push({ t: '盾', x: axn.x, y: WALL_Y - 6, age: 0, life: 0.5, s: 26 });
				continue;
			}
			if (S.hurtT <= 0) {
				S.hearts--;
				S.hurtT = 0.8;
				S.failKind = 'shoot';
				S.fx.push({ t: '中', x: axn.x, y: WALL_Y - 10, age: 0, life: 0.7, s: 30 });
				if (S.hearts <= 0) { endRun(S, false); }
			}
			continue;
		}
		if (b.life <= 0 || b.y > WALL_Y + BW + 10 || b.x < FX - 40 || b.x > FX + FW + 40) {
			S.bullets.splice(i, 1);
		}
	}
	if (S.hurtT > 0) { S.hurtT -= dt; }

	/* 工兵 */
	S.sapT -= dt;
	if (S.sapT <= 0 && S.sappers.length < SAPPERS.max) {
		S.sapT = SAPPERS.every;
		S.sappers.push({ c: 2 + Math.floor(Math.random() * (COLS - 4)), y: FY + 6, vy: CELL * SAPPERS.spd, lastDrop: 0 });
	}
	for (let i = S.sappers.length - 1; i >= 0; i--) {
		const sp = S.sappers[i]!;
		sp.y += sp.vy * dt;
		const row = Math.floor((sp.y - FY) / CELL);
		if (row >= 0 && row < ROWS && row !== sp.lastDrop) {
			sp.lastDrop = row;
			if (!S.rocks.some(k => k.c === sp.c && k.r === row)) {
				S.rocks.push({ c: sp.c, r: row, hp: 5, max: 5, poison: true });
			}
		}
		if (sp.y > WALL_Y) { S.sappers.splice(i, 1); }
	}

	/* 补兵 */
	let onField = 0;
	for (const w of S.worms) { onField += w.cells.length; }
	if (onField < 5 && S.left > 0) { S.refT = 0; }
	S.refT -= dt;
	if (S.refT <= 0 && S.left > 0) {
		const W = WAVES[S.wave]!;
		S.refT = W.ref;
		if (S.worms.length < 5) {
			const n = Math.min(S.left, W.batch);
			S.left -= n;
			const row = 1 + (S.worms.length % 3);
			S.worms.push(makeWorm(n, (S.worms.length % 2 === 1) ? -1 : 1, row));
			S.fx.push({ t: '又来', x: FX + FW / 2, y: FY + 46, age: 0, life: 1.0, s: 30 });
			let placed = 0, guard2 = 0;
			while (placed < (W.walls === undefined ? 4 : W.walls) && guard2++ < 60) {
				const rc = 1 + Math.floor(Math.random() * (COLS - 2));
				const rr = ROWS - 1 - Math.floor(Math.random() * 6);
				if (S.rocks.some(k => k.c === rc && k.r === rr)) { continue; }
				if (S.worms.some(w2 => w2.cells.some(c2 => c2.cx === rc && c2.cy === rr))) { continue; }
				S.rocks.push({ c: rc, r: rr, hp: 4, max: 4, poison: false });
				placed++;
			}
		}
	}

	/* 虫推进 */
	for (const w of S.worms.slice()) {
		w.step = CELL / wormSpeed(S, w);
		w.timer += dt;
		let guard = 0;
		while (w.timer >= w.step && guard++ < 8) {
			w.timer -= w.step;
			stepWorm(S, w);
			if (S.done) { return; }
			if (S.worms.indexOf(w) < 0) { break; }
		}
		if (S.worms.indexOf(w) >= 0) { w.k = clamp(w.timer / w.step, 0, 1); }
	}

	/* 箭：按「不超过半格」切小步推进，一步一判（照原型），避免一帧跨格漏判；
	   打中虫身记为 'hit' 并累计穿透，穿透用完才消失 */
	for (let i = S.arrows.length - 1; i >= 0; i--) {
		const a = S.arrows[i]!;
		const sub = Math.max(1, Math.ceil(ARROW_SPD * dt / (CELL * 0.5)));
		const ddt = dt / sub;
		let used = false;
		for (let st = 0; st < sub && !used; st++) {
			a.x += a.dir * ARROW_SPD * ddt + (a.vx === undefined ? 0 : a.vx) * ddt;
			if (a.dir === 0) { a.y -= ARROW_SPD * ddt; } else { a.y += (a.vy === undefined ? 0 : a.vy) * ddt; }
			const r = resolveArrow(S, a);
			if (r === 'hit') {
				a.hits = (a.hits === undefined ? 0 : a.hits) + 1;
				if (a.hits >= (a.pierce === undefined ? 1 : a.pierce)) { used = true; }
			} else if (r === true) { used = true; }
		}
		a.life -= dt;
		const out = a.x < FX - 46 || a.x > FX + FW + 46 || a.y < FY - 30 || a.y > WALL_Y + BW + 12 || a.life <= 0;
		if (used || out) { S.arrows.splice(i, 1); }
	}

	/* 道具：往下掉，落到墙头走道就停住；弓手走到跟前才吃（照原型） */
	for (let i = S.items.length - 1; i >= 0; i--) {
		const it = S.items[i]!;
		it.life -= dt;
		if (it.y < WALL_Y + BWALK / 2) { it.y = Math.min(WALL_Y + BWALK / 2, it.y + it.vy * dt); }
		const near = Math.abs(it.x - axn.x) < 30 && it.y > WALL_Y - 6;
		if (near) {
			const key = it.kind as 'atk' | 'spd' | 'range' | 'shield';
			S.buff[key] = Math.min(5, S.buff[key] + 1);
			if (it.kind !== 'shield') { S.buffT[key] = 5; }
			S.fx.push({ t: '得', x: it.x, y: it.y - 20, age: 0, life: 0.6, s: 26 });
			Audio.play('Audio/sfx5_pickup.wav');
			S.items.splice(i, 1);
			continue;
		}
		if (it.life <= 0) { S.items.splice(i, 1); }
	}

	/* 增益计时 */
	for (const k of ['atk', 'spd', 'range'] as ('atk' | 'spd' | 'range')[]) {
		if (S.buffT[k] > 0) {
			S.buffT[k] -= dt;
			if (S.buffT[k] <= 0) { S.buff[k] = 0; }
		}
	}

	/* 特效老化 */
	for (let i = S.fx.length - 1; i >= 0; i--) {
		const f = S.fx[i]!;
		f.age += dt;
		f.y -= dt * 16;
		if (f.age >= f.life) { S.fx.splice(i, 1); }
	}

	/* 过关判定：清空且没有余量 */
	S.worms = S.worms.filter(w => w.cells.length > 0);
	if (S.worms.length === 0 && S.siege.length === 0 && S.left <= 0 && !S.trans && !S.done) {
		if (S.wave >= WAVES.length - 1) { endRun(S, true); }
		else { S.trans = { t: 0, next: S.wave + 1 }; S.bullets = []; S.sappers = []; }
	}
}

export function remainCount(S: GameState): number {
	let n = S.left;
	for (const w of S.worms) { n += w.cells.length; }
	return n;
}
export function waveTotal(S: GameState): number { return WAVES[S.wave]!.n; }
export function waveCount(): number { return WAVES.length; }
