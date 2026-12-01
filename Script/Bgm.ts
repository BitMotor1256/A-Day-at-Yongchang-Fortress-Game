// 背景音乐：菜单一首 + 关卡各一首
//
// 关键点：引擎没有「查询当前流在播什么」的接口，所以这里自己记账。
// 之前出过一个 bug：关卡里直接调 Audio.stopStream()，但没有通知这里，
// menuOn 还是 true，于是回到关后页 playBgm() 直接 return —— 没声音。
// 所以关卡侧的起停统一走 playLevelTrack / stopLevelTrack，两边共用同一本账。
import { Audio } from 'Dora';

const MENU = 'Audio/bgm_menu.ogg';

let menuOn = false;      // 菜单曲在播

/** 菜单 / 主界面 / 关前 / 关后 / 尾声：同一首，切页不断 */
export function playBgm(_path?: string): void {
	if (menuOn) { return; }
	menuOn = true;
	Audio.playStream(MENU, true, 1.2);
}

export function stopBgm(): void {
	menuOn = false;
	Audio.stopStream(1.0);
}

/** 进关卡：换成本关曲子 */
export function playLevelTrack(path: string): void {
	menuOn = false;
	Audio.playStream(path, true, 1.2);
}

/** 出关卡 / 进结算：停掉关卡曲子（记账同步清掉） */
export function stopLevelTrack(): void {
	menuOn = false;
	Audio.stopStream(1.0);
}

export function hardStopBgm(): void {
	menuOn = false;
	Audio.stopStream(0);
}

export function tickBgm(_dt: number): number { return 1; }

export function bgmVolume(): number { return 1; }
