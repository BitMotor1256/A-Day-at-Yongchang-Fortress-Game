-- [ts]: Level4PlayScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ArraySplice = ____lualib.__TS__ArraySplice -- 1
local ____exports = {} -- 1
local ____SkipKey = require("Script.SkipKey") -- 6
local bindSkipP = ____SkipKey.bindSkipP -- 6
local ____Dora = require("Dora") -- 7
local Color = ____Dora.Color -- 7
local DrawNode = ____Dora.DrawNode -- 7
local Label = ____Dora.Label -- 7
local Node = ____Dora.Node -- 7
local Rect = ____Dora.Rect -- 7
local Vec2 = ____Dora.Vec2 -- 7
local ____SceneFrame = require("Script.SceneFrame") -- 8
local createSceneFrame = ____SceneFrame.createSceneFrame -- 8
local ____Level4Canvas = require("Script.Level4Canvas") -- 9
local createCanvas = ____Level4Canvas.createCanvas -- 9
local ____Bgm = require("Script.Bgm") -- 10
local playLevelTrack = ____Bgm.playLevelTrack -- 10
local stopLevelTrack = ____Bgm.stopLevelTrack -- 10
local ____Pause = require("Script.Pause") -- 11
local isPaused = ____Pause.isPaused -- 11
local ____Dora = require("Dora") -- 12
local Audio = ____Dora.Audio -- 12
local W = 1280 -- 14
local H = 800 -- 14
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 15
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 16
local PX = 112 -- 19
local PY = 86 -- 19
local PW = 1056 -- 19
local PH = 514 -- 19
local PW_R = PX + PW -- 20
local GROUND = 486 -- 21
local HERO_X = 400 -- 22
local SPEED = 460 -- 25
local JUMP_V = 780 -- 25
local GRAV = 2050 -- 25
local BODY_H = 150 -- 25
local JUMP_CUT = 0.42 -- 26
local JUMP_CUT_VY = 260 -- 26
local TW_N = 12 -- 27
local TW_FIRST = 520 -- 27
local TW_STEP = 2440 -- 27
local TOWER_H = 160 -- 27
local GOAL_X = TW_FIRST + (TW_N - 1) * TW_STEP -- 28
local TORCH_DRAIN = 0.072 -- 29
local AIR_DRAIN = 0.088 -- 29
local TOWER_GIVE = 0.25 -- 29
local TOWER_BURN = 22 -- 29
local FLY_T = 0.85 -- 30
local RAMP = 0.22 -- 30
local LOW_Y = GROUND - 30 -- 31
local HIGH_Y = GROUND - 200 -- 31
local C_PAPER2 = Color(243, 234, 211, 255) -- 34
local C_SANDL = Color(227, 218, 186, 255) -- 35
local C_SANDD = Color(197, 188, 156, 255) -- 36
local C_SEAM = Color(168, 159, 127, 255) -- 37
local C_INK = Color(36, 73, 70, 255) -- 38
local C_DEEP = Color(23, 51, 48, 255) -- 39
local C_VERM = Color(163, 59, 42, 255) -- 40
local C_EMBER = Color(236, 168, 84, 255) -- 41
local function clamp(v, a, b) -- 43
	return v < a and a or (v > b and b or v) -- 43
end -- 43
local function rgb(c, a) -- 44
	return Color( -- 44
		c.r, -- 44
		c.g, -- 44
		c.b, -- 44
		math.floor(clamp(a, 0, 1) * 255 + 0.5) -- 44
	) -- 44
end -- 44
local function Y(v) -- 45
	return H - v -- 45
end -- 45
local STONES = { -- 48
	{x = 950, w = 56, h = 34}, -- 49
	{x = 2450, w = 56, h = 34}, -- 49
	{x = 4140, w = 74, h = 96}, -- 49
	{x = 7520, w = 56, h = 34}, -- 50
	{x = 9210, w = 56, h = 34}, -- 50
	{x = 11090, w = 56, h = 34}, -- 50
	{x = 14280, w = 56, h = 34}, -- 51
	{x = 16160, w = 74, h = 96}, -- 51
	{x = 17660, w = 56, h = 34}, -- 51
	{x = 21230, w = 56, h = 34}, -- 52
	{x = 22730, w = 56, h = 34}, -- 52
	{x = 24420, w = 56, h = 34} -- 52
} -- 52
local FOES = { -- 54
	{x = 1503, hi = 1}, -- 55
	{x = 3007, hi = 1}, -- 55
	{x = 3807, hi = 1}, -- 55
	{x = 4702, hi = 1}, -- 55
	{x = 5322, hi = 1}, -- 55
	{x = 6020, hi = 0}, -- 55
	{x = 6587, hi = 1}, -- 56
	{x = 8091, hi = 1}, -- 56
	{x = 8801, hi = 1}, -- 56
	{x = 9786, hi = 1}, -- 56
	{x = 10676, hi = 1}, -- 56
	{x = 11671, hi = 1}, -- 56
	{x = 12381, hi = 1}, -- 57
	{x = 12590, hi = 0}, -- 57
	{x = 13175, hi = 1}, -- 57
	{x = 14065, hi = 1}, -- 57
	{x = 14870, hi = 1}, -- 57
	{x = 15580, hi = 1}, -- 57
	{x = 16755, hi = 1}, -- 58
	{x = 18260, hi = 1}, -- 58
	{x = 19060, hi = 1}, -- 58
	{x = 19350, hi = 0}, -- 58
	{x = 19954, hi = 1}, -- 58
	{x = 20574, hi = 1}, -- 58
	{x = 21840, hi = 1}, -- 59
	{x = 23344, hi = 1}, -- 59
	{x = 24054, hi = 1}, -- 59
	{x = 25039, hi = 1}, -- 59
	{x = 25929, hi = 1}, -- 59
	{x = 26300, hi = 0} -- 59
} -- 59
local PICKUP_XS = {} -- 61
do -- 61
	local x = 1400 -- 62
	while x < 25000 do -- 62
		PICKUP_XS[#PICKUP_XS + 1] = x -- 62
		x = x + 2400 -- 62
	end -- 62
end -- 62
function ____exports.createLevel4PlayScene(opts) -- 74
	playLevelTrack("Audio/lv4_music.ogg") -- 75
	local frame = createSceneFrame(0.18) -- 76
	local root = frame.inner -- 77
	local S = { -- 80
		phase = "play", -- 81
		x = 0, -- 82
		scroll = 0, -- 82
		time = 0, -- 82
		uiT = 0, -- 82
		run = 0, -- 82
		y = 0, -- 83
		vy = 0, -- 83
		onGround = true, -- 83
		hold = false, -- 83
		keyDown = false, -- 83
		torch = 1, -- 84
		minTorch = 1, -- 84
		fires = 0, -- 84
		prevSin = 0, -- 84
		failKind = "stone", -- 84
		fi = 0, -- 84
		shake = 0, -- 85
		hit = 0, -- 85
		endT = 0, -- 85
		towers = {}, -- 86
		picks = {}, -- 87
		arrows = {}, -- 88
		parts = {} -- 89
	} -- 89
	do -- 89
		local i = 0 -- 91
		while i < TW_N do -- 91
			local ____S_towers_0 = S.towers -- 91
			____S_towers_0[#____S_towers_0 + 1] = { -- 92
				i = i, -- 92
				x = TW_FIRST + i * TW_STEP, -- 92
				lit = 0, -- 92
				burned = false, -- 92
				pop = 0 -- 92
			} -- 92
			i = i + 1 -- 91
		end -- 91
	end -- 91
	for ____, px in ipairs(PICKUP_XS) do -- 94
		local ____S_picks_1 = S.picks -- 94
		____S_picks_1[#____S_picks_1 + 1] = {x = px, taken = false} -- 94
	end -- 94
	local function nightM() -- 96
		return clamp((S.x - (TW_FIRST + 7 * TW_STEP - 300)) / 600, 0, 1) -- 96
	end -- 96
	local function speedNow() -- 97
		return SPEED * (1 + RAMP * clamp(S.x / GOAL_X, 0, 1)) -- 97
	end -- 97
	local heroFrame = 0 -- 100
	local canvas = createCanvas(root) -- 103
	canvas.node:onRender(function() -- 104
		canvas:paint({ -- 105
			scroll = S.scroll, -- 106
			night = nightM(), -- 106
			flash = 0, -- 106
			shake = S.shake, -- 106
			hit = S.hit, -- 106
			hero = {x = S.x, y = S.y, torch = S.torch}, -- 107
			towers = S.towers, -- 108
			arrows = S.arrows, -- 108
			picks = S.picks, -- 108
			parts = S.parts, -- 108
			time = S.uiT, -- 108
			heroFrame = heroFrame -- 109
		}) -- 109
		return false -- 111
	end) -- 104
	local heroShadow = DrawNode() -- 115
	heroShadow:addTo(root) -- 116
	local hud = DrawNode() -- 119
	hud:addTo(root) -- 120
	local hudText = Node() -- 121
	hudText:addTo(root) -- 122
	local LS = 0.71 -- 124
	local function label(font, size, c, x, y, ax, ls) -- 125
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 126
		lb.color = c -- 127
		lb.anchor = Vec2(ax, 1) -- 128
		lb.scaleX = LS -- 129
		lb.scaleY = LS -- 129
		lb.position = Vec2( -- 130
			x, -- 130
			Y(y) + size -- 130
		) -- 130
		if ls > 0 then -- 130
			lb.spacing = math.floor(ls * 2 + 0.5) -- 131
		end -- 131
		lb:addTo(hudText) -- 132
		return lb -- 133
	end -- 125
	local HDR_CY = 18 + 25 -- 136
	local tChapter = label( -- 137
		FONT_B, -- 137
		20, -- 137
		C_DEEP, -- 137
		24, -- 137
		HDR_CY + 7, -- 137
		0, -- 137
		2.5 -- 137
	) -- 137
	tChapter.text = "肆 · 敌台" -- 138
	local tSub = label( -- 139
		FONT_R, -- 139
		12.5, -- 139
		rgb(C_INK, 0.72), -- 139
		166, -- 139
		HDR_CY + 4, -- 139
		0, -- 139
		1 -- 139
	) -- 139
	tSub.text = "火光传十二座" -- 140
	local tPct = label( -- 141
		FONT_B, -- 141
		14, -- 141
		rgb(C_INK, 0.7), -- 141
		566, -- 141
		HDR_CY + 4, -- 141
		0, -- 141
		0.4 -- 141
	) -- 141
	tPct.text = "100%" -- 142
	local tFeng = label( -- 143
		FONT_B, -- 143
		18, -- 143
		C_PAPER2, -- 143
		1046, -- 143
		HDR_CY + 6, -- 143
		0.5, -- 143
		0 -- 143
	) -- 143
	tFeng.text = "0" -- 144
	local tFengLab = label( -- 145
		FONT_B, -- 145
		13, -- 145
		rgb(C_INK, 0.65), -- 145
		1046 + 26, -- 145
		HDR_CY + 4, -- 145
		0, -- 145
		1 -- 145
	) -- 145
	tFengLab.text = "烽" -- 146
	local tSpace = label( -- 149
		FONT_B, -- 149
		17, -- 149
		C_DEEP, -- 149
		132 + 75, -- 149
		614 + 52 + 28, -- 149
		0.5, -- 149
		3 -- 149
	) -- 149
	tSpace.text = "空 格" -- 150
	local tJump = label( -- 151
		FONT_B, -- 151
		26, -- 151
		C_DEEP, -- 151
		132 + 172, -- 151
		614 + 52 + 30, -- 151
		0, -- 151
		0 -- 151
	) -- 151
	tJump.text = "跳" -- 152
	local rows = {"石堆 · 低箭", "高箭", "点台", "几烽"} -- 153
	local vals = {"小石点跳，大石按住", "站着别动", "自动引火，火把回一点", "到城楼时还亮着几座"} -- 154
	do -- 154
		local i = 0 -- 155
		while i < #rows do -- 155
			local ry = 614 + 58 + i * 30 -- 156
			local k = label( -- 157
				FONT_B, -- 157
				14, -- 157
				C_DEEP, -- 157
				416, -- 157
				ry, -- 157
				0, -- 157
				1.2 -- 157
			) -- 157
			k.text = rows[i + 1] -- 158
			local v = label( -- 159
				FONT_R, -- 159
				13, -- 159
				rgb(C_INK, 0.82), -- 159
				526, -- 159
				ry, -- 159
				0, -- 159
				0.3 -- 159
			) -- 159
			v.text = vals[i + 1] -- 160
			i = i + 1 -- 155
		end -- 155
	end -- 155
	local finished = false -- 164
	local function endRun(won) -- 165
		if finished then -- 165
			return -- 166
		end -- 166
		finished = true -- 167
		stopLevelTrack() -- 168
		opts.onFinish({ -- 169
			won = won, -- 170
			secs = S.time, -- 170
			fires = S.fires, -- 170
			minTorch = S.minTorch, -- 170
			passed = #__TS__ArrayFilter( -- 171
				S.towers, -- 171
				function(____, t) return t.x <= S.x end -- 171
			), -- 171
			torch = S.torch, -- 172
			failKind = S.failKind -- 172
		}) -- 172
	end -- 165
	local function die(kind) -- 175
		if S.phase ~= "play" then -- 175
			return -- 176
		end -- 176
		S.phase = "lose" -- 177
		S.endT = 0 -- 178
		S.failKind = kind -- 179
		Audio:play("Audio/sfx4_cannon.wav") -- 180
		S.shake = 1 -- 181
		S.hit = 1 -- 182
	end -- 175
	local function win() -- 184
		if S.phase ~= "play" then -- 184
			return -- 185
		end -- 185
		S.phase = "win" -- 186
		S.endT = 0 -- 187
	end -- 184
	local function update(dt) -- 191
		if isPaused() then -- 191
			return -- 192
		end -- 192
		do -- 192
			local i = #S.parts - 1 -- 193
			while i >= 0 do -- 193
				local p = S.parts[i + 1] -- 194
				p.x = p.x + p.vx * dt -- 195
				p.y = p.y + p.vy * dt -- 195
				p.vy = p.vy - 520 * dt -- 195
				p.life = p.life - dt -- 195
				if p.life <= 0 then -- 195
					__TS__ArraySplice(S.parts, i, 1) -- 196
				end -- 196
				i = i - 1 -- 193
			end -- 193
		end -- 193
		if S.phase ~= "play" then -- 193
			S.endT = S.endT + dt -- 200
			S.shake = math.max(0, S.shake - dt * 1.7) -- 201
			S.hit = math.max(0, S.hit - dt * 3.6) -- 202
			if S.endT > 0.45 then -- 202
				endRun(S.phase == "win") -- 203
			end -- 203
			return -- 204
		end -- 204
		S.time = S.time + dt -- 207
		S.uiT = S.uiT + dt -- 208
		S.shake = math.max(0, S.shake - dt * 2.6) -- 209
		S.hit = math.max(0, S.hit - dt * 1.6) -- 210
		if S.onGround then -- 210
			local sn = math.sin(S.run * 13) -- 214
			if S.prevSin > 0.02 and sn <= 0.02 then -- 214
				do -- 214
					local i = 0 -- 216
					while i < 3 do -- 216
						local ____S_parts_2 = S.parts -- 216
						____S_parts_2[#____S_parts_2 + 1] = { -- 217
							x = S.x + (math.random() - 0.5) * 16, -- 218
							y = GROUND - 2, -- 218
							vx = -60 - math.random() * 90, -- 219
							vy = 30 + math.random() * 60, -- 219
							life = 0.25 + math.random() * 0.2, -- 220
							max = 0.45, -- 220
							r = 1.4 + math.random() * 1.6, -- 221
							c = C_SANDD -- 221
						} -- 221
						i = i + 1 -- 216
					end -- 216
				end -- 216
			end -- 216
			S.prevSin = sn -- 225
		end -- 225
		S.x = S.x + speedNow() * dt -- 228
		S.run = S.run + dt -- 229
		if not S.onGround then -- 229
			if S.hold and not S.keyDown and S.vy > JUMP_CUT_VY then -- 229
				S.vy = S.vy * JUMP_CUT -- 233
				S.hold = false -- 233
			end -- 233
			S.vy = S.vy - GRAV * dt -- 234
			S.y = S.y + S.vy * dt -- 235
			if S.y <= 0 then -- 235
				S.y = 0 -- 237
				S.vy = 0 -- 237
				S.onGround = true -- 237
			end -- 237
		end -- 237
		local drainMul = 1 + 0.25 * nightM() -- 242
		S.torch = math.max(0, S.torch - (TORCH_DRAIN * drainMul + (S.onGround and 0 or AIR_DRAIN)) * dt) -- 243
		if S.torch < S.minTorch then -- 243
			S.minTorch = S.torch -- 244
		end -- 244
		for ____, t in ipairs(S.towers) do -- 247
			if not t.burned and math.abs(S.x - t.x) < 50 then -- 247
				t.burned = true -- 249
				t.lit = TOWER_BURN -- 249
				t.pop = 1 -- 249
				S.torch = math.min( -- 250
					1, -- 250
					S.torch + TOWER_GIVE * (1 + 0.35 * nightM()) -- 250
				) -- 250
				S.fires = S.fires + 1 -- 251
				Audio:play("Audio/sfx4_report.wav") -- 252
				do -- 252
					local i = 0 -- 253
					while i < 12 do -- 253
						local ____S_parts_3 = S.parts -- 253
						____S_parts_3[#____S_parts_3 + 1] = { -- 254
							x = t.x + (math.random() - 0.5) * 40, -- 255
							y = GROUND - TOWER_H - 10 + (math.random() - 0.5) * 20, -- 255
							vx = (math.random() - 0.5) * 200, -- 256
							vy = 160 + math.random() * 200, -- 256
							life = 0.4 + math.random() * 0.3, -- 257
							max = 0.7, -- 257
							r = 2 + math.random() * 3, -- 258
							c = C_EMBER -- 258
						} -- 258
						i = i + 1 -- 253
					end -- 253
				end -- 253
			end -- 253
			if t.lit > 0 then -- 253
				t.lit = math.max(0, t.lit - dt) -- 262
			end -- 262
			if t.pop > 0 then -- 262
				t.pop = math.max(0, t.pop - dt * 1.6) -- 263
			end -- 263
		end -- 263
		for ____, pk in ipairs(S.picks) do -- 267
			do -- 267
				if pk.taken or math.abs(S.x - pk.x) > 34 or S.y > 80 then -- 267
					goto __continue48 -- 268
				end -- 268
				pk.taken = true -- 269
				Audio:play("Audio/sfx4_pickup.wav") -- 270
				S.torch = math.min(1, S.torch + 0.15) -- 271
				do -- 271
					local i = 0 -- 273
					while i < 14 do -- 273
						local a = i / 14 * 6.2832 + math.random() * 0.2 -- 274
						local sp = 150 + math.random() * 90 -- 275
						local ____S_parts_4 = S.parts -- 275
						____S_parts_4[#____S_parts_4 + 1] = { -- 276
							x = pk.x, -- 277
							y = GROUND - 22, -- 277
							vx = math.cos(a) * sp, -- 278
							vy = 40 + math.sin(a) * sp * 0.7 + 90, -- 278
							life = 0.55 + math.random() * 0.25, -- 279
							max = 0.8, -- 279
							r = 2.4 + math.random() * 2, -- 280
							c = C_EMBER -- 280
						} -- 280
						i = i + 1 -- 273
					end -- 273
				end -- 273
				do -- 273
					local i = 0 -- 283
					while i < 6 do -- 283
						local ____S_parts_5 = S.parts -- 283
						____S_parts_5[#____S_parts_5 + 1] = { -- 284
							x = pk.x + (math.random() - 0.5) * 16, -- 285
							y = GROUND - 30, -- 285
							vx = (math.random() - 0.5) * 40, -- 286
							vy = 120 + math.random() * 70, -- 286
							life = 0.75 + math.random() * 0.25, -- 287
							max = 1, -- 287
							r = 3 + math.random() * 2, -- 288
							c = C_PAPER2 -- 288
						} -- 288
						i = i + 1 -- 283
					end -- 283
				end -- 283
			end -- 283
			::__continue48:: -- 283
		end -- 283
		for ____, s in ipairs(STONES) do -- 294
			if S.x > s.x - 8 and S.x < s.x + s.w + 8 and S.y < s.h then -- 294
				die("stone") -- 295
				return -- 295
			end -- 295
		end -- 295
		local lead = speedNow() * FLY_T -- 299
		while S.fi < #FOES and S.x >= FOES[S.fi + 1].x - lead do -- 299
			local f = FOES[S.fi + 1] -- 301
			S.fi = S.fi + 1 -- 302
			local ____S_arrows_6 = S.arrows -- 302
			____S_arrows_6[#____S_arrows_6 + 1] = { -- 303
				x = PW_R + 40, -- 304
				prevX = PW_R + 40, -- 304
				y = f.hi == 1 and HIGH_Y or LOW_Y, -- 304
				hi = f.hi == 1, -- 304
				vx = -(PW_R + 40 - HERO_X) / FLY_T -- 305
			} -- 305
		end -- 305
		do -- 305
			local i = #S.arrows - 1 -- 308
			while i >= 0 do -- 308
				local a = S.arrows[i + 1] -- 309
				a.prevX = a.x -- 310
				a.x = a.x + a.vx * dt -- 311
				if a.prevX > HERO_X and a.x <= HERO_X then -- 311
					local top = GROUND - S.y - BODY_H -- 313
					local bot = GROUND - S.y -- 313
					if a.y >= top and a.y <= bot then -- 313
						die(a.hi and "high" or "low") -- 314
						return -- 314
					end -- 314
				end -- 314
				if a.x < PX - 80 then -- 314
					__TS__ArraySplice(S.arrows, i, 1) -- 316
				end -- 316
				i = i - 1 -- 308
			end -- 308
		end -- 308
		if S.torch <= 0 then -- 308
			die("torch") -- 319
			return -- 319
		end -- 319
		if S.x >= GOAL_X then -- 319
			win() -- 320
			return -- 320
		end -- 320
		S.scroll = math.max(0, S.x - HERO_X) -- 322
	end -- 191
	local function tick(dt) -- 326
		update(math.min(0.05, dt)) -- 327
		local tt = S.run * 13 / 6.283185307179586 % 1 -- 330
		heroFrame = S.onGround and math.min( -- 331
			3, -- 331
			math.floor(tt * 4) -- 331
		) or 2 -- 331
		heroShadow:clear() -- 332
		heroShadow:drawEllipse( -- 333
			Vec2( -- 333
				HERO_X + 2, -- 333
				Y(GROUND + 4) -- 333
			), -- 333
			math.max(10, 30 - S.y * 0.06), -- 334
			6, -- 334
			rgb( -- 334
				C_DEEP, -- 334
				math.max(0.04, 0.2 - S.y * 0.0004) -- 334
			) -- 334
		) -- 334
		hud:clear() -- 337
		hud:drawRect( -- 338
			Rect( -- 338
				0, -- 338
				Y(1.5), -- 338
				W, -- 338
				1.5 -- 338
			), -- 338
			rgb(C_INK, 0.3) -- 338
		) -- 338
		hud:drawRect( -- 339
			Rect( -- 339
				0, -- 339
				Y(H), -- 339
				W, -- 339
				1.5 -- 339
			), -- 339
			rgb(C_INK, 0.3) -- 339
		) -- 339
		hud:drawRect( -- 340
			Rect(0, 0, 1.5, H), -- 340
			rgb(C_INK, 0.3) -- 340
		) -- 340
		hud:drawRect( -- 341
			Rect(W - 1.5, 0, 1.5, H), -- 341
			rgb(C_INK, 0.3) -- 341
		) -- 341
		do -- 341
			local tx = 336 + 13 -- 345
			local shaftTop = HDR_CY + 2 -- 345
			local shaftBot = HDR_CY + 17 -- 345
			hud:drawSegment( -- 346
				Vec2( -- 346
					tx, -- 346
					Y(shaftBot) -- 346
				), -- 346
				Vec2( -- 346
					tx, -- 346
					Y(shaftTop) -- 346
				), -- 346
				2.5, -- 346
				rgb(C_INK, 0.95) -- 346
			) -- 346
			hud:drawRect( -- 347
				Rect( -- 347
					tx - 5, -- 347
					Y(shaftTop - 5 + 8), -- 347
					10, -- 347
					8 -- 347
				), -- 347
				C_SANDL, -- 347
				2, -- 347
				rgb(C_INK, 0.9) -- 347
			) -- 347
			local fh = 10 + 13 * S.torch -- 348
			local wob = math.sin(S.uiT * 9) * 1 -- 349
			local fx = tx + wob -- 350
			local fy = shaftTop - 6 -- 350
			local flame = { -- 351
				Vec2( -- 352
					fx - 6, -- 352
					Y(fy) -- 352
				), -- 352
				Vec2( -- 352
					fx - 8, -- 352
					Y(fy - fh * 0.55) -- 352
				), -- 352
				Vec2( -- 352
					fx, -- 352
					Y(fy - fh) -- 352
				), -- 352
				Vec2( -- 353
					fx + 8, -- 353
					Y(fy - fh * 0.55) -- 353
				), -- 353
				Vec2( -- 353
					fx + 6, -- 353
					Y(fy) -- 353
				) -- 353
			} -- 353
			local fc = S.torch < 0.28 and C_VERM or C_EMBER -- 355
			local vv = {} -- 356
			for ____, v in ipairs(flame) do -- 357
				vv[#vv + 1] = { -- 357
					v, -- 357
					rgb(fc, 0.95) -- 357
				} -- 357
			end -- 357
			hud:drawVertices(vv) -- 358
			hud:drawPolyline( -- 359
				{ -- 359
					flame[1], -- 359
					flame[2], -- 359
					flame[3], -- 359
					flame[4], -- 359
					flame[5] -- 359
				}, -- 359
				2, -- 359
				rgb(C_INK, 0.85), -- 359
				true -- 359
			) -- 359
		end -- 359
		hud:drawRect( -- 363
			Rect( -- 363
				370, -- 363
				Y(HDR_CY + 6), -- 363
				176, -- 363
				11 -- 363
			), -- 363
			rgb(C_DEEP, 0.18) -- 363
		) -- 363
		hud:drawRect( -- 364
			Rect( -- 364
				370, -- 364
				Y(HDR_CY + 6), -- 364
				176 * S.torch, -- 364
				11 -- 364
			), -- 364
			S.torch < 0.28 and C_VERM or C_EMBER -- 364
		) -- 364
		do -- 364
			local i = 1 -- 365
			while i < 4 do -- 365
				local gx = 370 + 176 * i / 4 -- 366
				hud:drawSegment( -- 367
					Vec2( -- 367
						gx, -- 367
						Y(HDR_CY - 3.5) -- 367
					), -- 367
					Vec2( -- 367
						gx, -- 367
						Y(HDR_CY + 3.5) -- 367
					), -- 367
					1, -- 367
					rgb(C_PAPER2, 0.55) -- 367
				) -- 367
				i = i + 1 -- 365
			end -- 365
		end -- 365
		local lowTorch = S.torch < 0.28 -- 370
		local critTorch = S.torch < 0.12 -- 370
		local pulse = 0.5 + 0.5 * math.sin(S.uiT * (critTorch and 12 or 7)) -- 371
		hud:drawRect( -- 372
			Rect( -- 372
				370, -- 372
				Y(HDR_CY + 6), -- 372
				176, -- 372
				11 -- 372
			), -- 372
			Color(0, 0, 0, 0), -- 372
			1.8, -- 372
			rgb(C_INK, 0.55 + (lowTorch and 0.4 * pulse or 0)) -- 373
		) -- 373
		do -- 373
			local i = 0 -- 375
			while i < TW_N do -- 375
				local tw = S.towers[i + 1] -- 376
				local px = 686 + i * 24 -- 377
				local py = HDR_CY - 4 -- 377
				local c = tw.lit > 0 and C_EMBER or (tw.burned and C_SANDD or rgb(C_DEEP, 0.1)) -- 378
				hud:drawRect( -- 379
					Rect( -- 379
						px, -- 379
						Y(py + 8), -- 379
						19, -- 379
						8 -- 379
					), -- 379
					c -- 379
				) -- 379
				hud:drawRect( -- 380
					Rect( -- 380
						px, -- 380
						Y(py + 8), -- 380
						19, -- 380
						8 -- 380
					), -- 380
					Color(0, 0, 0, 0), -- 380
					1, -- 380
					rgb(C_INK, 0.35) -- 380
				) -- 380
				i = i + 1 -- 375
			end -- 375
		end -- 375
		hud:drawCircle( -- 384
			Vec2( -- 384
				1046, -- 384
				Y(HDR_CY) -- 384
			), -- 384
			17, -- 384
			C_VERM -- 384
		) -- 384
		hud:drawRing( -- 385
			Vec2( -- 385
				1046, -- 385
				Y(HDR_CY) -- 385
			), -- 385
			15.6, -- 385
			17.4, -- 385
			rgb(C_INK, 0.8) -- 385
		) -- 385
		hud:drawRect( -- 388
			Rect( -- 388
				PX, -- 388
				Y(614 + 1.5), -- 388
				PW, -- 388
				1.5 -- 388
			), -- 388
			rgb(C_INK, 0.45) -- 388
		) -- 388
		hud:drawRect( -- 389
			Rect( -- 389
				132, -- 389
				Y(614 + 52 + 44), -- 389
				150, -- 389
				44 -- 389
			), -- 389
			C_PAPER2, -- 389
			2, -- 389
			rgb(C_INK, 0.62) -- 389
		) -- 389
		do -- 389
			local i = 0 -- 390
			while i < 4 do -- 390
				hud:drawRect( -- 391
					Rect( -- 391
						400, -- 391
						Y(614 + 58 + i * 30 + 3), -- 391
						4, -- 391
						15 -- 391
					), -- 391
					C_SEAM -- 391
				) -- 391
				i = i + 1 -- 390
			end -- 390
		end -- 390
		hud:drawRect( -- 395
			Rect( -- 395
				PX + PW, -- 395
				Y(PY + 9 + PH), -- 395
				9, -- 395
				PH -- 395
			), -- 395
			rgb(C_DEEP, 0.28) -- 395
		) -- 395
		hud:drawRect( -- 396
			Rect( -- 396
				PX + 9, -- 396
				Y(PY + PH + 9), -- 396
				PW, -- 396
				9 -- 396
			), -- 396
			rgb(C_DEEP, 0.28) -- 396
		) -- 396
		hud:drawRect( -- 397
			Rect( -- 397
				PX, -- 397
				Y(PY + 3.4), -- 397
				PW, -- 397
				3.4 -- 397
			), -- 397
			C_INK -- 397
		) -- 397
		hud:drawRect( -- 398
			Rect( -- 398
				PX, -- 398
				Y(PY + PH), -- 398
				PW, -- 398
				3.4 -- 398
			), -- 398
			C_INK -- 398
		) -- 398
		hud:drawRect( -- 399
			Rect( -- 399
				PX, -- 399
				Y(PY + PH), -- 399
				3.4, -- 399
				PH -- 399
			), -- 399
			C_INK -- 399
		) -- 399
		hud:drawRect( -- 400
			Rect( -- 400
				PX + PW - 3.4, -- 400
				Y(PY + PH), -- 400
				3.4, -- 400
				PH -- 400
			), -- 400
			C_INK -- 400
		) -- 400
		tPct.text = tostring(math.floor(S.torch * 100 + 0.5)) .. "%" -- 403
		tPct.color = S.torch < 0.28 and C_VERM or rgb(C_INK, 0.7) -- 404
		tFeng.text = "" .. tostring(#__TS__ArrayFilter( -- 405
			S.towers, -- 405
			function(____, t) return t.burned and t.lit > 0 end -- 405
		)) -- 405
		local n = nightM() -- 406
		tSub.text = n > 0.5 and "夜 · 只照得到火把一圈" or "火光传十二座" -- 407
		tSub.color = n > 0.5 and rgb(C_VERM, 0.85) or rgb(C_INK, 0.72) -- 408
		return false -- 409
	end -- 326
	root:schedule(tick) -- 411
	local function jump() -- 414
		if S.phase ~= "play" or not S.onGround then -- 414
			return -- 415
		end -- 415
		S.vy = JUMP_V -- 416
		S.onGround = false -- 417
		S.hold = true -- 418
		S.keyDown = true -- 419
	end -- 414
	bindSkipP( -- 421
		root, -- 421
		function() return 999 end, -- 421
		function() -- 421
			win() -- 421
		end -- 421
	) -- 421
	root:onKeyDown(function(key) -- 422
		if key == "Space" then -- 422
			S.keyDown = true -- 423
			jump() -- 423
			return true -- 423
		end -- 423
		return false -- 424
	end) -- 422
	root:onKeyUp(function(key) -- 426
		if key == "Space" then -- 426
			S.keyDown = false -- 427
			return true -- 427
		end -- 427
		return false -- 428
	end) -- 426
	frame.input:onTapBegan(function() -- 430
		jump() -- 430
	end) -- 430
	frame.input:onTapEnded(function() -- 431
		S.keyDown = false -- 431
		S.hold = false -- 431
	end) -- 431
	print("[Level4Play] 玩法就绪") -- 433
	return {destroy = function() -- 434
		root:unschedule() -- 435
		frame:destroy() -- 435
	end} -- 435
end -- 74
return ____exports -- 74