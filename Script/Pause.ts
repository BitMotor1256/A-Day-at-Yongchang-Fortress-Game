// 全局暂停开关
//
// 引擎没有「暂停整个游戏循环」的接口（Audio.setPauseAllCurrent 只停音频），
// 所以用一个共享标记：各玩法的 update 开头问一句 isPaused()，为真就本帧不推进。
export function isPaused(): boolean { return paused; }
export function setPaused(v: boolean): void { paused = v; }

let paused = false;
