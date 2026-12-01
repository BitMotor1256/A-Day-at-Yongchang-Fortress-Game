// P 键快速跳过 —— 全工程唯一实现
//
// 之前每个页面各写一份，写法还不一样（有的没做「出生保护」、有的返回 void 而不是 boolean），
// 结果就是「有的页面按 P 有用、有的没用」。这里收成一个函数。
//
// 三条规矩：
//  1. **只在 P 上响应**，其它键返回 false 让上层继续处理
//  2. **出生 0.3 秒内吃掉 P** —— 切页那一下的按键不能既进本页又跳过本页
//  3. `skip()` 由调用方提供，且**必须自己负责先销毁本页**（销毁顺序错会出现「按了没反应」）
import { KeyName, Node } from 'Dora';

export const SKIP_GRACE = 0.30;

/**
 * 绑定 P 键快速跳过。
 * @param root    该页面的根节点（和它自己的 onKeyDown 可以共存）
 * @param elapsed 取本页存活秒数（各页面的 born / uiT 变量）
 * @param skip    跳过的动作：把本页推到它的「结束」状态并翻页
 */
export function bindSkipP(root: Node.Type, elapsed: () => number, skip: () => void): void {
	root.onKeyDown((key: KeyName): boolean => {
		if (key !== KeyName.P) { return false; }
		if (elapsed() < SKIP_GRACE) { return true; }   // 吃掉切页那一下
		skip();
		return true;
	});
}
