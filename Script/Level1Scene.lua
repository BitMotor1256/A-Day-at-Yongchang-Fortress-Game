-- [ts]: Level1Scene.ts
local ____exports = {} -- 1
local ____SkipKey = require("Script.SkipKey") -- 3
local bindSkipP = ____SkipKey.bindSkipP -- 3
local ____Bgm = require("Script.Bgm") -- 4
local playBgm = ____Bgm.playBgm -- 4
local stopBgm = ____Bgm.stopBgm -- 4
local ____BrickGame = require("Script.BrickGame") -- 6
local createBrickGame = ____BrickGame.createBrickGame -- 6
local ____Dialogue = require("Script.Dialogue") -- 7
local createDialogue = ____Dialogue.createDialogue -- 7
local ____InfoDeck = require("Script.InfoDeck") -- 8
local startDeck = ____InfoDeck.startDeck -- 8
local ____Level2Scene = require("Script.Level2Scene") -- 9
local startLevel2 = ____Level2Scene.startLevel2 -- 9
local ____Nav = require("Script.Nav") -- 10
local backToTitle = ____Nav.backToTitle -- 10
local ____SceneFrame = require("Script.SceneFrame") -- 11
local createSceneFrame = ____SceneFrame.createSceneFrame -- 11
local ____Story = require("Script.Story") -- 12
local LEVEL1_INTRO = ____Story.LEVEL1_INTRO -- 12
local LEVEL1_OUTRO = ____Story.LEVEL1_OUTRO -- 12
local LEVEL1_SLIDES = ____Story.LEVEL1_SLIDES -- 12
function ____exports.startLevel1() -- 14
	local startBrick, startOutro, startEnd -- 14
	local frame = createSceneFrame() -- 15
	local root = frame.root -- 16
	local inner = frame.inner -- 17
	local input = frame.input -- 18
	local phase = 0 -- 21
	local dlg = nil -- 22
	local goNext = false -- 23
	local goTitle = false -- 24
	local deck = nil -- 25
	local game = nil -- 26
	local SCENE_IMG = "Image/StartUI/scene_lv1.png" -- 28
	local function startIntro() -- 30
		phase = 0 -- 31
		playBgm("Audio/bgm_talk.wav") -- 32
		dlg = createDialogue( -- 33
			inner, -- 33
			{ -- 33
				header = "一 · 砌墙　关前", -- 34
				headerImg = "Image/StartUI/h1.png", -- 35
				scene = SCENE_IMG, -- 36
				speaker = "王 梓", -- 37
				lines = LEVEL1_INTRO, -- 38
				fxGroups = {"ruler", "height", "seal"}, -- 39
				onFinish = function() -- 40
					if dlg ~= nil then -- 40
						dlg.destroy() -- 42
						dlg = nil -- 43
					end -- 43
					phase = 1 -- 45
					startBrick() -- 46
				end -- 40
			} -- 40
		) -- 40
	end -- 30
	startBrick = function() -- 53
		game = createBrickGame( -- 54
			inner, -- 54
			function() -- 54
				if game ~= nil then -- 54
					game.destroy() -- 56
					game = nil -- 57
				end -- 57
				stopBgm() -- 59
				startOutro() -- 60
			end, -- 54
			function() -- 61
				goTitle = true -- 63
			end -- 61
		) -- 61
	end -- 53
	local function startDeckFlow() -- 69
		phase = 4 -- 70
		deck = startDeck( -- 71
			inner, -- 71
			"一 · 砌墙　补充科普", -- 71
			LEVEL1_SLIDES, -- 71
			function() -- 71
				if deck ~= nil then -- 71
					deck.destroy() -- 73
					deck = nil -- 74
				end -- 74
				startEnd() -- 76
			end -- 71
		) -- 71
	end -- 69
	startOutro = function() -- 81
		phase = 2 -- 82
		playBgm("Audio/bgm_talk.wav") -- 83
		dlg = createDialogue( -- 84
			inner, -- 84
			{ -- 84
				header = "一 · 砌墙　关后", -- 85
				scene = SCENE_IMG, -- 86
				speaker = "王 梓", -- 87
				lines = LEVEL1_OUTRO, -- 88
				fxGroups = {"gap", "ruler", "height", "crown"}, -- 89
				tags = {height = "高 8 米　底宽 3.9 米"}, -- 90
				spots = false, -- 91
				onFinish = function() -- 92
					if dlg ~= nil then -- 92
						dlg.destroy() -- 94
						dlg = nil -- 95
					end -- 95
					startEnd() -- 97
				end -- 92
			} -- 92
		) -- 92
	end -- 81
	startEnd = function() -- 102
		phase = 3 -- 103
		goNext = true -- 104
	end -- 102
	local function skipPhase() -- 109
		if phase == 0 or phase == 2 then -- 109
			if dlg ~= nil then -- 109
				dlg.skip() -- 111
			end -- 111
		elseif phase == 1 then -- 111
			if game ~= nil then -- 111
				game.skip() -- 113
			end -- 113
		elseif phase == 4 then -- 113
			if deck ~= nil then -- 113
				deck.skip() -- 115
			end -- 115
		end -- 115
	end -- 109
	local function advance() -- 119
		if phase == 1 then -- 119
			return -- 120
		end -- 120
		if phase == 4 then -- 120
			if deck ~= nil then -- 120
				deck.next() -- 122
			end -- 122
			return -- 123
		end -- 123
		if dlg ~= nil then -- 123
			dlg.next() -- 126
		end -- 126
	end -- 119
	input:onTapped(function(touch) -- 131
		if dlg ~= nil and dlg.tapAt(touch.location.x, touch.location.y) then -- 131
			return -- 133
		end -- 133
		advance() -- 135
	end) -- 131
	bindSkipP( -- 137
		root, -- 137
		function() return 999 end, -- 137
		function() -- 137
			skipPhase() -- 137
		end -- 137
	) -- 137
	root:onKeyDown(function(key) -- 138
		if key == "Return" or key == "Space" then -- 138
			advance() -- 140
		end -- 140
	end) -- 138
	root:schedule(function(dt) -- 145
		if goNext then -- 145
			dlg = nil -- 149
			game = nil -- 150
			frame:destroy() -- 151
			print("[Level1] 关前流程走完，进第二关") -- 152
			startLevel2() -- 153
			return true -- 154
		end -- 154
		if goTitle then -- 154
			dlg = nil -- 158
			game = nil -- 159
			deck = nil -- 160
			frame:destroy() -- 161
			print("[Level1] 返回主界面") -- 162
			backToTitle() -- 163
			return true -- 164
		end -- 164
		frame:fit() -- 167
		if dlg ~= nil then -- 167
			dlg.update(dt) -- 170
		end -- 170
		if deck ~= nil then -- 170
			deck.update(dt) -- 173
		end -- 173
		if game ~= nil then -- 173
			game.update(dt) -- 176
		end -- 176
		return false -- 179
	end) -- 145
	startIntro() -- 182
	print("[Level1] 台词流程开始") -- 183
end -- 14
return ____exports -- 14