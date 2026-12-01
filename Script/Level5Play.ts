// 第五关 · 游戏界面（画面 + 玩法接线）
//
// 画面：Level5Canvas（nvg 几何 + 两张烘好的文字图）
// 逻辑：Level5Game（照 HTML 逐段搬）
// 这个文件只做三件事：建视图、每帧 step、把输入交给玩法。
import { Audio, Color, KeyName, Label, Size, Sprite, Vec2 } from 'Dora';
import { bindSkipP } from 'Script/SkipKey';
import { playLevelTrack, stopLevelTrack, hardStopBgm, tickBgm } from 'Script/Bgm';
import { createSceneFrame } from 'Script/SceneFrame';
import { createL5View, BUFF_X, BUFF_Y, BUFF_W, FX, FW, WALL_Y, BWALK } from 'Script/Level5Canvas';
import { newGame, startWave0, step, remainCount, waveTotal, waveCount, archPos, projectToWall, type GameState } from 'Script/Level5Game';
import { isPaused } from 'Script/Pause';

export type Level5PlayOpts = { onFinish: (this: void, r: { won: boolean; kills: number; shots: number; waves: number; hpLeft: number; failKind: string }) => void; onExit: (this: void) => void };
export type Level5Play = { destroy: () => void };

export function startLevel5Play(opts: Level5PlayOpts): Level5Play {
	const frame = createSceneFrame(0.18);
	const root = frame.inner;

	/* 文字层（烘好的图）先加，nvg 画布让出这两条 */
const img = (f: string, y: number, h: number, w = 1280): void => {
		const sp = Sprite('Image/StartUI/' + f)!;
		sp.size = Size(w, h);
		sp.anchor = Vec2(0, 0);
		sp.position = Vec2(0, 800 - y - h);
		sp.addTo(root);
	};
	img('lv5_hdr.png', 0, 70);   // 只贴左半段（印章/关名/副题），右侧数字交给 Label
	img('lv5_band.png', 660, 140);

	const G: GameState = newGame();
	const view = createL5View(root, () => ({
		worms: G.worms,
		rocks: G.rocks,
		arrows: G.arrows,
		bullets: G.bullets,
		sappers: G.sappers,
		siege: G.siege,
		items: G.items,
		archerX: G.archerT,
		fx: G.fx,
		t: G.t,
		buff: G.buff,
	}));
	const S = view.state;

	startWave0(G);

	/* ── 文字池：泛用（特效字 / 增益数字）—— nvg 文字不通，文字一律用 Label ── */
	const FONT_B = 'Font/SourceHanSerifSC-SemiBold.ttf';
	const mkLabel = (size: number, col: Color.Type): Label.Type => {
		const lb = Label(FONT_B + ';' + Math.round(size * 2) + ';true')!;
		lb.color = col;
		lb.anchor = Vec2(0.5, 1);
		lb.scaleX = 0.71; lb.scaleY = 0.71;
		lb.opacity = 0;
		lb.visible = true;
		lb.addTo(root);
		return lb;
	};
	const fxPool: Label.Type[] = [];
	for (let i = 0; i < 10; i++) { fxPool.push(mkLabel(13, Color(36, 73, 70, 255))); }
	const buffLb: Label.Type[] = [];
	for (let i = 0; i < 4; i++) { buffLb.push(mkLabel(11, Color(36, 73, 70, 255))); }

	let life = 0;
	let reported = false;
	root.schedule((dt: number): boolean => {
		if (isPaused()) { return false; }   // 设置面板打开时暂停
		life += dt;
		step(G, dt);
		S.hp = G.hp; S.hearts = G.hearts; S.wave = G.wave; S.waveTotal = waveCount();
		S.remain = remainCount(G); S.total = waveTotal(G);
		S.trans = G.trans;
		/* 增益数字 */
		const kinds: ['atk', 'spd', 'range', 'shield'] = ['atk', 'spd', 'range', 'shield'];
		let shown = 0;
		for (let i = 0; i < 4; i++) {
			const n = G.buff[kinds[i]!];
			const lb = buffLb[i]!;
			if (n <= 0) { lb.opacity = 0; continue; }
			lb.text = '×' + n;
			lb.position = Vec2(BUFF_X + shown * 58 + BUFF_W - 8, 800 - (BUFF_Y + 7));
			lb.opacity = 0.9;
			shown++;
		}

		tickBgm(dt);

		if (G.done && !reported) {
			reported = true;
			stopLevelTrack();
			opts.onFinish({ won: G.won, kills: G.kills, shots: G.shots, waves: G.wave + 1, hpLeft: G.hp, failKind: G.failKind });
		}
		return false;
	});

	/* BGM：进关渐入，结束渐出（开始/结算界面不出声） */
	playLevelTrack('Audio/lv5_music.ogg');   // 五关曲

	/* 输入：按住鼠标拖动弓手（按住即连射） */
	let held = false;
	frame.input.onMouseMove((t): void => {
		if (held) { projectToWall(G, t.location.x); }
	});
	frame.input.onTapBegan((t): void => {
		held = true;
		G.drag = 0;
		projectToWall(G, t.location.x);
	});
	frame.input.onTapEnded((): void => {
		held = false;
		G.drag = -1;
	});
	/* P：快速过关（统一实现，含 0.3 秒出生保护） */
	bindSkipP(frame.input, (): number => G.t, (): void => {
		if (G.done) { return; }
		G.won = true;
		G.done = true;
	});

	root.onKeyDown((key: KeyName): boolean => {
		if (key === KeyName.Escape) { stopLevelTrack(); opts.onExit(); return true; }
		if (key === KeyName.Left) { projectToWall(G, archPos(G).x - 16); return true; }
		if (key === KeyName.Right) { projectToWall(G, archPos(G).x + 16); return true; }
		return false;
	});

	print('[Level5Play] 玩法接线完成');
	return { destroy: (): void => { root.unschedule(); frame.destroy(); } };
}
