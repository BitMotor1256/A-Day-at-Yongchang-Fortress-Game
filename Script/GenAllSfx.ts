// 1–5 关音效总表（Dora 内置生成器，输出 WAV）
//
// 音效 = 极短的一份谱。这里按关卡的动词拆：
//   一关 砌墙：放砖 / 转块 / 嵌合 / 缺口滑过 / 收工
//   二关 砻糠：敲 / 命中 / 空 / 连击
//   三关 引流：掘 / 水到 / 闸开 / 断流
//   四关 敌台：梆子 / 炮 / 逼近 / 报信
//   五关 瓮城：见 GenLv5Sfx.ts（已生成）
import { thread } from 'Dora';
import { defineMusic, generateMusicAsync } from 'Agent/Gen/Music';

type N = { pitch: number | string; start: number; duration: number; velocity?: number };
type Ins = 'pluck' | 'sine' | 'noise' | 'fm' | 'sub' | 'triangle' | 'bell';

const KIT: Array<{ out: string; ins: Ins; notes: N[]; bpm?: number; bars?: number; fx?: { lowPass?: number; distortion?: number; reverb?: number } }> = [
	/* ── 一关 砌墙 ── */
	{ out: 'Audio/sfx1_place.wav', ins: 'pluck', notes: [{ pitch: 'D3', start: 0, duration: 0.12, velocity: 0.8 }], fx: { lowPass: 0.6 } },
	{ out: 'Audio/sfx1_turn.wav', ins: 'triangle', notes: [{ pitch: 'A4', start: 0, duration: 0.07, velocity: 0.45 }] },
	{ out: 'Audio/sfx1_fit.wav', ins: 'sub', notes: [{ pitch: 'G2', start: 0, duration: 0.18, velocity: 0.9 }], fx: { lowPass: 0.5 } },
	{ out: 'Audio/sfx1_miss.wav', ins: 'noise', notes: [{ pitch: 'C3', start: 0, duration: 0.06, velocity: 0.35 }], fx: { lowPass: 0.35 } },
	{ out: 'Audio/sfx1_clear.wav', ins: 'pluck', notes: [
		{ pitch: 'D4', start: 0, duration: 0.25, velocity: 0.7 },
		{ pitch: 'A4', start: 0.2, duration: 0.6, velocity: 0.8 },
	], bpm: 100, bars: 2, fx: { reverb: 0.3 } },

	/* ── 二关 砻糠 ── */
	{ out: 'Audio/sfx2_tap.wav', ins: 'pluck', notes: [{ pitch: 'F4', start: 0, duration: 0.08, velocity: 0.7 }] },
	{ out: 'Audio/sfx2_hit.wav', ins: 'fm', notes: [{ pitch: 'D4', start: 0, duration: 0.12, velocity: 0.85 }], fx: { lowPass: 0.7 } },
	{ out: 'Audio/sfx2_miss.wav', ins: 'sine', notes: [{ pitch: 'F3', start: 0, duration: 0.10, velocity: 0.3 }] },
	{ out: 'Audio/sfx2_combo.wav', ins: 'bell', notes: [
		{ pitch: 'A4', start: 0, duration: 0.1, velocity: 0.6 },
		{ pitch: 'D5', start: 0.1, duration: 0.3, velocity: 0.7 },
	], bpm: 120, bars: 1, fx: { reverb: 0.25 } },

	/* ── 三关 引流 ── */
	{ out: 'Audio/sfx3_dig.wav', ins: 'noise', notes: [{ pitch: 'G2', start: 0, duration: 0.14, velocity: 0.6 }], fx: { lowPass: 0.3 } },
	{ out: 'Audio/sfx3_water.wav', ins: 'noise', notes: [{ pitch: 'C4', start: 0, duration: 0.6, velocity: 0.35 }], fx: { lowPass: 0.75, reverb: 0.4 } },
	{ out: 'Audio/sfx3_gate.wav', ins: 'sub', notes: [{ pitch: 'F2', start: 0, duration: 0.3, velocity: 0.85 }], fx: { lowPass: 0.45 } },
	{ out: 'Audio/sfx3_dry.wav', ins: 'sine', notes: [
		{ pitch: 'D3', start: 0, duration: 0.3, velocity: 0.5 },
		{ pitch: 'A2', start: 0.25, duration: 0.6, velocity: 0.45 },
	], bpm: 90, bars: 2 },

	/* ── 四关 敌台 ── */
	{ out: 'Audio/sfx4_wood.wav', ins: 'pluck', notes: [{ pitch: 'C3', start: 0, duration: 0.10, velocity: 0.8 }], fx: { lowPass: 0.45 } },
	{ out: 'Audio/sfx4_cannon.wav', ins: 'noise', notes: [{ pitch: 'C2', start: 0, duration: 0.28, velocity: 0.95 }], fx: { lowPass: 0.35, distortion: 0.4, reverb: 0.2 } },
	{ out: 'Audio/sfx4_approach.wav', ins: 'sub', notes: [{ pitch: 'A1', start: 0, duration: 0.5, velocity: 0.6 }], fx: { lowPass: 0.4 } },
	{ out: 'Audio/sfx4_report.wav', ins: 'bell', notes: [{ pitch: 'E5', start: 0, duration: 0.5, velocity: 0.55 }], fx: { reverb: 0.45 } },
];

export function generateAllSfx(projectDir: string): void {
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
			print('[Sfx] ' + (r.success ? r.path + '  ' + r.durationSeconds.toFixed(2) + 's' : '失败 ' + r.message));
		}
		print('[Sfx] 全关卡完成');
	});
}
