// 补生成：三关升档 1/2/3、四关落地与拾取、五关拾取
import { thread } from 'Dora';
import { defineMusic, generateMusicAsync } from 'Agent/Gen/Music';

type N = { pitch: number | string; start: number; duration: number; velocity?: number };
type Ins = 'pluck' | 'sine' | 'noise' | 'fm' | 'sub' | 'triangle' | 'bell';

const KIT: Array<{ out: string; ins: Ins; notes: N[]; bpm?: number; bars?: number; fx?: { lowPass?: number; reverb?: number } }> = [
	/* 三关升档：同一音色，音高递减 */
	{ out: 'Audio/sfx3_up1.wav', ins: 'bell', notes: [{ pitch: 'A5', start: 0, duration: 0.2, velocity: 0.6 }], fx: { reverb: 0.2 } },
	{ out: 'Audio/sfx3_up2.wav', ins: 'bell', notes: [{ pitch: 'E5', start: 0, duration: 0.3, velocity: 0.7 }], fx: { reverb: 0.25 } },
	{ out: 'Audio/sfx3_up3.wav', ins: 'bell', notes: [
		{ pitch: 'A4', start: 0, duration: 0.4, velocity: 0.75 },
		{ pitch: 'D4', start: 0.25, duration: 0.6, velocity: 0.7 },
	], bpm: 100, bars: 2, fx: { reverb: 0.3 } },
	/* 四关 */
	{ out: 'Audio/sfx4_land.wav', ins: 'noise', notes: [{ pitch: 'C2', start: 0, duration: 0.08, velocity: 0.5 }], fx: { lowPass: 0.3 } },
	{ out: 'Audio/sfx4_pickup.wav', ins: 'pluck', notes: [{ pitch: 'E5', start: 0, duration: 0.12, velocity: 0.55 }], fx: { lowPass: 0.8 } },
	/* 五关 */
	{ out: 'Audio/sfx5_pickup.wav', ins: 'bell', notes: [{ pitch: 'D5', start: 0, duration: 0.18, velocity: 0.6 }], fx: { reverb: 0.2 } },
];

export function generateExtraSfx(projectDir: string): void {
	thread((): void => {
		for (const s of KIT) {
			const def = defineMusic({
				output: s.out,
				synth: { sampleRate: 44100, polyphony: 16 },
				score: { bpm: s.bpm !== undefined ? s.bpm : 120, beatsPerBar: 4, bars: s.bars !== undefined ? s.bars : 1, tracks: [{ instrument: s.ins, notes: s.notes, volume: 0.9, role: 'melody' }] },
				effects: s.fx,
				exports: { midi: false, stems: false },
			});
			const r = generateMusicAsync(projectDir, def, {});
			print('[Sfx] ' + (r.success ? r.path : '失败 ' + r.message));
		}
	});
}
