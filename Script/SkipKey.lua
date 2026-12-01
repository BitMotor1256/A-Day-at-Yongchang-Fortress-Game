-- [ts]: SkipKey.ts
local ____exports = {} -- 1
____exports.SKIP_GRACE = 0.3 -- 12
--- 绑定 P 键快速跳过。
-- 
-- @param root 该页面的根节点（和它自己的 onKeyDown 可以共存）
-- @param elapsed 取本页存活秒数（各页面的 born / uiT 变量）
-- @param skip 跳过的动作：把本页推到它的「结束」状态并翻页
function ____exports.bindSkipP(root, elapsed, skip) -- 20
	root:onKeyDown(function(key) -- 21
		if key ~= "P" then -- 21
			return false -- 22
		end -- 22
		if elapsed() < ____exports.SKIP_GRACE then -- 22
			return true -- 23
		end -- 23
		skip() -- 24
		return true -- 25
	end) -- 21
end -- 20
return ____exports -- 20