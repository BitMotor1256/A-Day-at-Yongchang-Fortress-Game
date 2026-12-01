-- [ts]: Level5Play.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 6
local Color = ____Dora.Color -- 6
local Label = ____Dora.Label -- 6
local Size = ____Dora.Size -- 6
local Sprite = ____Dora.Sprite -- 6
local Vec2 = ____Dora.Vec2 -- 6
local ____SkipKey = require("Script.SkipKey") -- 7
local bindSkipP = ____SkipKey.bindSkipP -- 7
local ____Bgm = require("Script.Bgm") -- 8
local playLevelTrack = ____Bgm.playLevelTrack -- 8
local stopLevelTrack = ____Bgm.stopLevelTrack -- 8
local tickBgm = ____Bgm.tickBgm -- 8
local ____SceneFrame = require("Script.SceneFrame") -- 9
local createSceneFrame = ____SceneFrame.createSceneFrame -- 9
local ____Level5Canvas = require("Script.Level5Canvas") -- 10
local createL5View = ____Level5Canvas.createL5View -- 10
local BUFF_X = ____Level5Canvas.BUFF_X -- 10
local BUFF_Y = ____Level5Canvas.BUFF_Y -- 10
local BUFF_W = ____Level5Canvas.BUFF_W -- 10
local ____Level5Game = require("Script.Level5Game") -- 11
local newGame = ____Level5Game.newGame -- 11
local startWave0 = ____Level5Game.startWave0 -- 11
local step = ____Level5Game.step -- 11
local remainCount = ____Level5Game.remainCount -- 11
local waveTotal = ____Level5Game.waveTotal -- 11
local waveCount = ____Level5Game.waveCount -- 11
local archPos = ____Level5Game.archPos -- 11
local projectToWall = ____Level5Game.projectToWall -- 11
local ____Pause = require("Script.Pause") -- 12
local isPaused = ____Pause.isPaused -- 12
function ____exports.startLevel5Play(opts) -- 17
	local frame = createSceneFrame(0.18) -- 18
	local root = frame.inner -- 19
	local function img(f, y, h, w) -- 22
		if w == nil then -- 22
			w = 1280 -- 22
		end -- 22
		local sp = Sprite("Image/StartUI/" .. f) -- 23
		sp.size = Size(w, h) -- 24
		sp.anchor = Vec2(0, 0) -- 25
		sp.position = Vec2(0, 800 - y - h) -- 26
		sp:addTo(root) -- 27
	end -- 22
	img("lv5_hdr.png", 0, 70) -- 29
	img("lv5_band.png", 660, 140) -- 30
	local G = newGame() -- 32
	local view = createL5View( -- 33
		root, -- 33
		function() return { -- 33
			worms = G.worms, -- 34
			rocks = G.rocks, -- 35
			arrows = G.arrows, -- 36
			bullets = G.bullets, -- 37
			sappers = G.sappers, -- 38
			siege = G.siege, -- 39
			items = G.items, -- 40
			archerX = G.archerT, -- 41
			fx = G.fx, -- 42
			t = G.t, -- 43
			buff = G.buff -- 44
		} end -- 44
	) -- 44
	local S = view.state -- 46
	startWave0(G) -- 48
	local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 51
	local function mkLabel(size, col) -- 52
		local lb = Label(((FONT_B .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 53
		lb.color = col -- 54
		lb.anchor = Vec2(0.5, 1) -- 55
		lb.scaleX = 0.71 -- 56
		lb.scaleY = 0.71 -- 56
		lb.opacity = 0 -- 57
		lb.visible = true -- 58
		lb:addTo(root) -- 59
		return lb -- 60
	end -- 52
	local fxPool = {} -- 62
	do -- 62
		local i = 0 -- 63
		while i < 10 do -- 63
			fxPool[#fxPool + 1] = mkLabel( -- 63
				13, -- 63
				Color(36, 73, 70, 255) -- 63
			) -- 63
			i = i + 1 -- 63
		end -- 63
	end -- 63
	local buffLb = {} -- 64
	do -- 64
		local i = 0 -- 65
		while i < 4 do -- 65
			buffLb[#buffLb + 1] = mkLabel( -- 65
				11, -- 65
				Color(36, 73, 70, 255) -- 65
			) -- 65
			i = i + 1 -- 65
		end -- 65
	end -- 65
	local life = 0 -- 67
	local reported = false -- 68
	root:schedule(function(dt) -- 69
		if isPaused() then -- 69
			return false -- 70
		end -- 70
		life = life + dt -- 71
		step(G, dt) -- 72
		S.hp = G.hp -- 73
		S.hearts = G.hearts -- 73
		S.wave = G.wave -- 73
		S.waveTotal = waveCount() -- 73
		S.remain = remainCount(G) -- 74
		S.total = waveTotal(G) -- 74
		S.trans = G.trans -- 75
		local kinds = {"atk", "spd", "range", "shield"} -- 77
		local shown = 0 -- 78
		do -- 78
			local i = 0 -- 79
			while i < 4 do -- 79
				do -- 79
					local n = G.buff[kinds[i + 1]] -- 80
					local lb = buffLb[i + 1] -- 81
					if n <= 0 then -- 81
						lb.opacity = 0 -- 82
						goto __continue13 -- 82
					end -- 82
					lb.text = "×" .. tostring(n) -- 83
					lb.position = Vec2(BUFF_X + shown * 58 + BUFF_W - 8, 800 - (BUFF_Y + 7)) -- 84
					lb.opacity = 0.9 -- 85
					shown = shown + 1 -- 86
				end -- 86
				::__continue13:: -- 86
				i = i + 1 -- 79
			end -- 79
		end -- 79
		tickBgm(dt) -- 89
		if G.done and not reported then -- 89
			reported = true -- 92
			stopLevelTrack() -- 93
			opts.onFinish({ -- 94
				won = G.won, -- 94
				kills = G.kills, -- 94
				shots = G.shots, -- 94
				waves = G.wave + 1, -- 94
				hpLeft = G.hp, -- 94
				failKind = G.failKind -- 94
			}) -- 94
		end -- 94
		return false -- 96
	end) -- 69
	playLevelTrack("Audio/lv5_music.ogg") -- 100
	local held = false -- 103
	frame.input:onMouseMove(function(t) -- 104
		if held then -- 104
			projectToWall(G, t.location.x) -- 105
		end -- 105
	end) -- 104
	frame.input:onTapBegan(function(t) -- 107
		held = true -- 108
		G.drag = 0 -- 109
		projectToWall(G, t.location.x) -- 110
	end) -- 107
	frame.input:onTapEnded(function() -- 112
		held = false -- 113
		G.drag = -1 -- 114
	end) -- 112
	bindSkipP( -- 117
		frame.input, -- 117
		function() return G.t end, -- 117
		function() -- 117
			if G.done then -- 117
				return -- 118
			end -- 118
			G.won = true -- 119
			G.done = true -- 120
		end -- 117
	) -- 117
	root:onKeyDown(function(key) -- 123
		if key == "Escape" then -- 123
			stopLevelTrack() -- 124
			opts.onExit() -- 124
			return true -- 124
		end -- 124
		if key == "Left" then -- 124
			projectToWall( -- 125
				G, -- 125
				archPos(G).x - 16 -- 125
			) -- 125
			return true -- 125
		end -- 125
		if key == "Right" then -- 125
			projectToWall( -- 126
				G, -- 126
				archPos(G).x + 16 -- 126
			) -- 126
			return true -- 126
		end -- 126
		return false -- 127
	end) -- 123
	print("[Level5Play] 玩法接线完成") -- 130
	return {destroy = function() -- 131
		root:unschedule() -- 131
		frame:destroy() -- 131
	end} -- 131
end -- 17
return ____exports -- 17