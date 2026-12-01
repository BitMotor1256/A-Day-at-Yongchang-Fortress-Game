-- [ts]: Bgm.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 7
local Audio = ____Dora.Audio -- 7
local MENU = "Audio/bgm_menu.ogg" -- 9
local menuOn = false -- 11
--- 菜单 / 主界面 / 关前 / 关后 / 尾声：同一首，切页不断
function ____exports.playBgm(_path) -- 14
	if menuOn then -- 14
		return -- 15
	end -- 15
	menuOn = true -- 16
	Audio:playStream(MENU, true, 1.2) -- 17
end -- 14
function ____exports.stopBgm() -- 20
	menuOn = false -- 21
	Audio:stopStream(1) -- 22
end -- 20
--- 进关卡：换成本关曲子
function ____exports.playLevelTrack(path) -- 26
	menuOn = false -- 27
	Audio:playStream(path, true, 1.2) -- 28
end -- 26
--- 出关卡 / 进结算：停掉关卡曲子（记账同步清掉）
function ____exports.stopLevelTrack() -- 32
	menuOn = false -- 33
	Audio:stopStream(1) -- 34
end -- 32
function ____exports.hardStopBgm() -- 37
	menuOn = false -- 38
	Audio:stopStream(0) -- 39
end -- 37
function ____exports.tickBgm(_dt) -- 42
	return 1 -- 42
end -- 42
function ____exports.bgmVolume() -- 44
	return 1 -- 44
end -- 44
return ____exports -- 44