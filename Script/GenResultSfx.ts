// 结算音：成功 / 失败（Dora 内置生成器合成，无第三方权利）
import { thread } from 'Dora';
import { defineMusic, generateMusicAsync } from 'Agent/Gen/Music';

type N = { pitch: number | string; start: number; duration: number; velocity?: number };

const KIT: Array<{ out: string; ins: 'pluck' | 'sub'; notes: N[]; bpm: number; bars: number; fx?: { lowPass?: number; reverb?: number; distortion?: number } }> = [
	/* 成功：三个上行音，收在 A4 上，轻、不庆祝 */
	{
		out: 'Audio/sfx_win.wav', ins: 'pluck', bpm: 100, bars: 2,
		notes: [
			{ pitch: 'D4', start: 0, duration: 0.3, velocity: 0.75 },
			{ pitch: 'F#4', start: 0.25, duration: 0.3, velocity: 0.8 },
			{ pitch: 'A4', start: 0.5, duration: 0.9, velocity: 0.85 },
		],
		fx: { reverb: 0.32 },
	},
	/* 失败：三个下行音，闷、低频，不刺耳 */
	{
		out: 'Audio/sfx_lose.wav', ins: 'sub', bpm: 96, bars: 2,
		notes: [
			{ pitch: 'A2', start: 0, duration: 0.4, velocity: 0.9 },
			{ pitch: 'E2', start: 0.35, duration: 0.5, velocity: 0.85 },
			{ pitch: 'C2', start: 0.75, duration: 0.9, velocity: 0.9 },
		],
		fx: { lowPass: 0.5, reverb: 0.22 },
	},
];

export function generateResultSfx(projectDir: string): void {
	thread((): void => {
		for (const s of KIT) {
			const def = defineMusic({
				output: s.out,
				synth: { sampleRate: 44100, polyphony: 16 },
				score: { bpm: s.bpm, beatsPerBar: 4, bars: s.bars, tracks: [{ instrument: s.ins, notes: s.notes, volume: 0.9, role: 'melody' }] },
				effects: s.fx,
				exports: { midi: false, stems: false },
			});
			const r = generateMusicAsync(projectDir, def, {});
			print('[Sfx] ' + (r.success ? r.path + '  ' + r.durationSeconds.toFixed(2) + 's' : '失败 ' + r.message));
		}
	});
}
