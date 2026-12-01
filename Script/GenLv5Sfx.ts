// 第五关音效生成（用 Dora 内置音乐生成器出短 WAV）
//
// 音效就是"极短的一份谱"：一两个音符、一两拍，导出 .wav（Audio.play 只吃 WAV）。
// 一次生成整套，产物在 Audio/ 下。
import { thread } from 'Dora';
import { defineMusic, generateMusicAsync } from 'Agent/Gen/Music';

type N = { pitch: number | string; start: number; duration: number; velocity?: number };

/** 单发：一个音，最短 */
const one = (pitch: number | string, vel = 0.9, dur = 0.12): N[] => ([{ pitch, start: 0, duration: dur, velocity: vel }]);

const SHOTS: Array<{ out: string; ins: 'pluck' | 'sine' | 'noise' | 'fm' | 'sub'; notes: N[]; bpm: number; bars: number; fx?: { lowPass?: number; distortion?: number; reverb?: number } }> = [
	// 放箭：细、短、高频
	{ out: 'Audio/sfx_arrow.wav', ins: 'pluck', notes: one('A5', 0.55, 0.10), bpm: 120, bars: 1, fx: { lowPass: 0.9 } },
	// 玩家射箭（五关实际播放的这条）：弓弦释放，两个音，比 sfx_arrow 稍低、带一点尾音
	{ out: 'Audio/sfx5_arrow.wav', ins: 'pluck', notes: [
		{ pitch: 'G5', start: 0, duration: 0.07, velocity: 0.7 },
		{ pitch: 'D5', start: 0.05, duration: 0.14, velocity: 0.45 },
	], bpm: 120, bars: 1, fx: { lowPass: 0.85 } },
	// 命中：比放箭更低更闷
	{ out: 'Audio/sfx_hit.wav', ins: 'pluck', notes: one('E4', 0.8, 0.09), bpm: 120, bars: 1, fx: { lowPass: 0.55 } },
	// 落石（敌人被清）：一记低音
	{ out: 'Audio/sfx_kill.wav', ins: 'sub', notes: one('C2', 0.95, 0.16), bpm: 120, bars: 1, fx: { lowPass: 0.45 } },
	// 砸墙：更低更长，带一点噪
	{ out: 'Audio/sfx_wallhit.wav', ins: 'noise', notes: one('C2', 0.7, 0.10), bpm: 120, bars: 1, fx: { lowPass: 0.4, distortion: 0.25 } },
	// 破城：三个下行音
	{ out: 'Audio/sfx_break.wav', ins: 'sub', notes: [
		{ pitch: 'A2', start: 0, duration: 0.4, velocity: 0.95 },
		{ pitch: 'E2', start: 0.35, duration: 0.5, velocity: 0.9 },
		{ pitch: 'C2', start: 0.75, duration: 1.0, velocity: 0.95 },
	], bpm: 100, bars: 2, fx: { lowPass: 0.5, distortion: 0.3, reverb: 0.3 } },
	// 守住：三个上行音
	{ out: 'Audio/sfx_win.wav', ins: 'pluck', notes: [
		{ pitch: 'D4', start: 0, duration: 0.3, velocity: 0.75 },
		{ pitch: 'F#4', start: 0.25, duration: 0.3, velocity: 0.8 },
		{ pitch: 'A4', start: 0.5, duration: 0.9, velocity: 0.85 },
	], bpm: 100, bars: 2, fx: { reverb: 0.35 } },
];

export function generateLv5Sfx(projectDir: string): void {
	thread((): void => {
		for (const s of SHOTS) {
			const def = defineMusic({
				output: s.out,
				synth: { sampleRate: 44100, polyphony: 16 },
				score: {
					bpm: s.bpm,
					beatsPerBar: 4,
					bars: s.bars,
					tracks: [{ instrument: s.ins, notes: s.notes, volume: 0.9, role: 'melody' }],
				},
				effects: s.fx,
				exports: { midi: false, stems: false },
			});
			const r = generateMusicAsync(projectDir, def, {});
			if (r.success) {
				print('[Sfx] ' + r.path + '  ' + r.durationSeconds.toFixed(2) + 's');
			} else {
				print('[Sfx] 失败 ' + r.message);
			}
		}
		print('[Sfx] 全部完成');
	});
}
