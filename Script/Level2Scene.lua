-- [ts]: Level2Scene.ts
local ____exports = {} -- 1
local ____SkipKey = require("Script.SkipKey") -- 4
local bindSkipP = ____SkipKey.bindSkipP -- 4
local ____Dialogue = require("Script.Dialogue") -- 6
local createDialogue = ____Dialogue.createDialogue -- 6
local ____SceneFrame = require("Script.SceneFrame") -- 7
local createSceneFrame = ____SceneFrame.createSceneFrame -- 7
local ____Story = require("Script.Story") -- 8
local LEVEL2_INTRO = ____Story.LEVEL2_INTRO -- 8
local LEVEL2_SPOTS = ____Story.LEVEL2_SPOTS -- 8
local ____Level2Play = require("Script.Level2Play") -- 9
local createLevel2Play = ____Level2Play.createLevel2Play -- 9
local ____SceneFrame = require("Script.SceneFrame") -- 10
local H = ____SceneFrame.H -- 10
local ____Nav = require("Script.Nav") -- 11
local backToTitle = ____Nav.backToTitle -- 11
local ____Level2PostScene = require("Script.Level2PostScene") -- 12
local startLevel2Post = ____Level2PostScene.startLevel2Post -- 12
local ____Level3PreScene = require("Script.Level3PreScene") -- 13
local startLevel3Pre = ____Level3PreScene.startLevel3Pre -- 13
local ____Level3Play = require("Script.Level3Play") -- 14
local startLevel3 = ____Level3Play.startLevel3 -- 14
local ____Bgm = require("Script.Bgm") -- 15
local playBgm = ____Bgm.playBgm -- 15
function ____exports.startLevel2(startAt, mode) -- 19
	local startPlay -- 19
	playBgm("Audio/bgm_talk.wav") -- 20
	local frame = createSceneFrame() -- 21
	local dlg = nil -- 23
	local phase = 0 -- 24
	local play = nil -- 25
	local function startIntro() -- 27
		phase = 0 -- 28
		dlg = createDialogue( -- 29
			frame.inner, -- 29
			{ -- 29
				header = "二 · 砻糠计　关前", -- 30
				headerImg = "Image/StartUI/h2.png", -- 31
				scene = "Image/StartUI/lv2_scene.png", -- 32
				speaker = "王 梓", -- 33
				lines = LEVEL2_INTRO, -- 34
				fxGroups = {"mill", "siege", "bin", "bran"}, -- 35
				spotData = LEVEL2_SPOTS, -- 36
				caption = "城内 · 碾房与晒场（示意）", -- 37
				startAt = startAt, -- 38
				sayTall = true, -- 39
				onFinish = function() -- 40
					if dlg ~= nil then -- 40
						dlg.destroy() -- 42
						dlg = nil -- 43
					end -- 43
					startPlay() -- 45
				end -- 40
			} -- 40
		) -- 40
	end -- 27
	local function goPost() -- 53
		if phase == 3 then -- 53
			return -- 54
		end -- 54
		if play ~= nil then -- 54
			play:destroy() -- 55
			play = nil -- 55
		end -- 55
		frame:destroy() -- 56
		phase = 3 -- 57
		startLevel2Post(function() -- 58
			startLevel3Pre(function() -- 59
				startLevel3() -- 60
			end) -- 59
		end) -- 58
	end -- 53
	startPlay = function() -- 65
		phase = 1 -- 66
		local ____createLevel2Play_8 = createLevel2Play -- 67
		local ____frame_inner_7 = frame.inner -- 67
		local function ____temp_1() -- 68
			goPost() -- 68
		end -- 68
		local function ____temp_2() -- 69
			goPost() -- 69
		end -- 69
		local function ____temp_3() -- 70
			if play ~= nil then -- 70
				play:destroy() -- 71
				play = nil -- 71
			end -- 71
			frame:destroy() -- 72
			____exports.startLevel2(nil, "play") -- 73
		end -- 70
		local function ____temp_4() -- 75
			if play ~= nil then -- 75
				play:destroy() -- 76
				play = nil -- 76
			end -- 76
			frame:destroy() -- 77
			backToTitle() -- 78
		end -- 75
		local ____temp_5 = mode == "play" or mode == "panel" or mode == "pause" -- 80
		local ____temp_6 = mode == "panel" and "panel" or (mode == "pause" and "pause" or (mode == "btn" and "btn" or (mode == "hov" and "hov" or nil))) -- 81
		local ____temp_0 -- 83
		if mode == "play" then -- 83
			____temp_0 = startAt -- 83
		else -- 83
			____temp_0 = nil -- 83
		end -- 83
		play = ____createLevel2Play_8(____frame_inner_7, { -- 67
			onFinish = ____temp_1, -- 68
			onNext = ____temp_2, -- 69
			onRestart = ____temp_3, -- 70
			onQuit = ____temp_4, -- 75
			immediate = ____temp_5, -- 80
			debugView = ____temp_6, -- 81
			startAt = ____temp_0 -- 83
		}) -- 83
	end -- 65
	local function startEnd() -- 89
		phase = 2 -- 90
		print("[Level2] 一夜过去了") -- 91
		goPost() -- 92
	end -- 89
	local function skipPhase() -- 98
		if phase == 0 then -- 98
			if dlg ~= nil then -- 98
				dlg.skip() -- 100
			end -- 100
		elseif phase == 1 then -- 100
			if play ~= nil then -- 100
				play:skip() -- 102
			end -- 102
		elseif phase == 2 then -- 102
			goPost() -- 106
		end -- 106
	end -- 98
	local function advance() -- 111
		if dlg ~= nil then -- 111
			dlg.next() -- 112
		end -- 112
	end -- 111
	frame.input:onTapped(function(touch) -- 116
		if phase == 1 and play ~= nil then -- 116
			play:tapAt(touch.location.x, H - touch.location.y) -- 119
			return -- 120
		end -- 120
		if dlg ~= nil and dlg.tapAt(touch.location.x, touch.location.y) then -- 120
			return -- 123
		end -- 123
		advance() -- 125
	end) -- 116
	frame.input:onMouseMove(function(touch) -- 129
		if phase == 1 and play ~= nil then -- 129
			play:hoverAt(touch.location.x, H - touch.location.y) -- 131
		end -- 131
	end) -- 129
	frame.input:onTapBegan(function(touch) -- 136
		if phase == 1 and play ~= nil then -- 136
			play:setPointer(touch.location.x, H - touch.location.y, true) -- 138
		end -- 138
	end) -- 136
	frame.input:onTapEnded(function(touch) -- 141
		if phase == 1 and play ~= nil then -- 141
			play:setPointer(touch.location.x, H - touch.location.y, false) -- 143
		end -- 143
	end) -- 141
	frame.input:onTapMoved(function(touch) -- 148
		if phase == 1 and play ~= nil then -- 148
			local tx = touch.location.x -- 150
			local ty = H - touch.location.y -- 150
			play:hoverAt(tx, ty) -- 151
			play:dragTo(tx, ty) -- 152
		end -- 152
	end) -- 148
	bindSkipP( -- 156
		frame.input, -- 156
		function() return 999 end, -- 156
		function() -- 156
			skipPhase() -- 156
		end -- 156
	) -- 156
	frame.input:onKeyDown(function(key) -- 157
		if key == "Escape" and phase == 1 and play ~= nil and play:setPanelOpen() then -- 157
			play:tapAt(1214, 36) -- 160
			return -- 161
		end -- 161
		if key == "R" and phase == 2 then -- 161
			frame:destroy() -- 166
			____exports.startLevel2(nil, "play") -- 167
			return -- 168
		end -- 168
		local hit0 = key == "1" or key == "J" or key == "D" -- 175
		local hit1 = key == "2" or key == "K" or key == "F" -- 176
		local hit2 = key == "3" or key == "L" or key == "G" -- 177
		if hit0 or hit1 or hit2 then -- 177
			if phase == 1 and play ~= nil then -- 177
				if hit0 then -- 177
					play:hit(0) -- 180
				end -- 180
				if hit1 then -- 180
					play:hit(1) -- 181
				end -- 181
				if hit2 then -- 181
					play:hit(2) -- 182
				end -- 182
				return -- 183
			end -- 183
			if phase == 0 then -- 183
				advance() -- 185
				return -- 185
			end -- 185
			return -- 186
		end -- 186
		if key == "Space" then -- 186
			if phase == 1 and play ~= nil then -- 186
				play:hit(1) -- 190
				return -- 190
			end -- 190
			advance() -- 191
			return -- 192
		end -- 192
		if key == "Return" then -- 192
			advance() -- 195
		end -- 195
	end) -- 157
	frame.root:schedule(function(dt) -- 199
		frame:fit() -- 200
		if dlg ~= nil then -- 200
			dlg.update(dt) -- 202
		end -- 202
		if play ~= nil then -- 202
			play:update(dt) -- 205
		end -- 205
		return false -- 207
	end) -- 199
	if mode == "card" or mode == "play" or mode == "panel" or mode == "pause" or mode == "btn" or mode == "hov" then -- 199
		startPlay() -- 211
		print("[Level2] 跳过对话（调试后门）") -- 212
		return -- 213
	end -- 213
	startIntro() -- 215
	print("[Level2] 关前台词开始") -- 216
end -- 19
return ____exports -- 19