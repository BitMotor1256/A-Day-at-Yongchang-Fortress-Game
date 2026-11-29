-- [ts]: Level4PlayScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ArraySplice = ____lualib.__TS__ArraySplice -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 6
local Color = ____Dora.Color -- 6
local DrawNode = ____Dora.DrawNode -- 6
local Label = ____Dora.Label -- 6
local Node = ____Dora.Node -- 6
local Rect = ____Dora.Rect -- 6
local Vec2 = ____Dora.Vec2 -- 6
local ____SceneFrame = require("Script.SceneFrame") -- 7
local createSceneFrame = ____SceneFrame.createSceneFrame -- 7
local ____Level4Canvas = require("Script.Level4Canvas") -- 8
local createCanvas = ____Level4Canvas.createCanvas -- 8
local W = 1280 -- 10
local H = 800 -- 10
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 11
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 12
local PX = 112 -- 15
local PY = 86 -- 15
local PW = 1056 -- 15
local PH = 514 -- 15
local PW_R = PX + PW -- 16
local GROUND = 486 -- 17
local HERO_X = 400 -- 18
local SPEED = 460 -- 21
local JUMP_V = 780 -- 21
local GRAV = 2050 -- 21
local BODY_H = 150 -- 21
local JUMP_CUT = 0.42 -- 22
local JUMP_CUT_VY = 260 -- 22
local TW_N = 12 -- 23
local TW_FIRST = 520 -- 23
local TW_STEP = 2440 -- 23
local TOWER_H = 160 -- 23
local GOAL_X = TW_FIRST + (TW_N - 1) * TW_STEP -- 24
local TORCH_DRAIN = 0.072 -- 25
local AIR_DRAIN = 0.088 -- 25
local TOWER_GIVE = 0.25 -- 25
local TOWER_BURN = 22 -- 25
local FLY_T = 0.85 -- 26
local RAMP = 0.22 -- 26
local LOW_Y = GROUND - 30 -- 27
local HIGH_Y = GROUND - 200 -- 27
local C_PAPER2 = Color(243, 234, 211, 255) -- 30
local C_SANDL = Color(227, 218, 186, 255) -- 31
local C_SANDD = Color(197, 188, 156, 255) -- 32
local C_SEAM = Color(168, 159, 127, 255) -- 33
local C_INK = Color(36, 73, 70, 255) -- 34
local C_DEEP = Color(23, 51, 48, 255) -- 35
local C_VERM = Color(163, 59, 42, 255) -- 36
local C_EMBER = Color(236, 168, 84, 255) -- 37
local function clamp(v, a, b) -- 39
	return v < a and a or (v > b and b or v) -- 39
end -- 39
local function rgb(c, a) -- 40
	return Color( -- 40
		c.r, -- 40
		c.g, -- 40
		c.b, -- 40
		math.floor(clamp(a, 0, 1) * 255 + 0.5) -- 40
	) -- 40
end -- 40
local function Y(v) -- 41
	return H - v -- 41
end -- 41
local STONES = { -- 44
	{x = 950, w = 56, h = 34}, -- 45
	{x = 2450, w = 56, h = 34}, -- 45
	{x = 4140, w = 74, h = 96}, -- 45
	{x = 7520, w = 56, h = 34}, -- 46
	{x = 9210, w = 56, h = 34}, -- 46
	{x = 11090, w = 56, h = 34}, -- 46
	{x = 14280, w = 56, h = 34}, -- 47
	{x = 16160, w = 74, h = 96}, -- 47
	{x = 17660, w = 56, h = 34}, -- 47
	{x = 21230, w = 56, h = 34}, -- 48
	{x = 22730, w = 56, h = 34}, -- 48
	{x = 24420, w = 56, h = 34} -- 48
} -- 48
local FOES = { -- 50
	{x = 1503, hi = 1}, -- 51
	{x = 3007, hi = 1}, -- 51
	{x = 3807, hi = 1}, -- 51
	{x = 4702, hi = 1}, -- 51
	{x = 5322, hi = 1}, -- 51
	{x = 6020, hi = 0}, -- 51
	{x = 6587, hi = 1}, -- 52
	{x = 8091, hi = 1}, -- 52
	{x = 8801, hi = 1}, -- 52
	{x = 9786, hi = 1}, -- 52
	{x = 10676, hi = 1}, -- 52
	{x = 11671, hi = 1}, -- 52
	{x = 12381, hi = 1}, -- 53
	{x = 12590, hi = 0}, -- 53
	{x = 13175, hi = 1}, -- 53
	{x = 14065, hi = 1}, -- 53
	{x = 14870, hi = 1}, -- 53
	{x = 15580, hi = 1}, -- 53
	{x = 16755, hi = 1}, -- 54
	{x = 18260, hi = 1}, -- 54
	{x = 19060, hi = 1}, -- 54
	{x = 19350, hi = 0}, -- 54
	{x = 19954, hi = 1}, -- 54
	{x = 20574, hi = 1}, -- 54
	{x = 21840, hi = 1}, -- 55
	{x = 23344, hi = 1}, -- 55
	{x = 24054, hi = 1}, -- 55
	{x = 25039, hi = 1}, -- 55
	{x = 25929, hi = 1}, -- 55
	{x = 26300, hi = 0} -- 55
} -- 55
local PICKUP_XS = {} -- 57
do -- 57
	local x = 1400 -- 58
	while x < 25000 do -- 58
		PICKUP_XS[#PICKUP_XS + 1] = x -- 58
		x = x + 2400 -- 58
	end -- 58
end -- 58
function ____exports.createLevel4PlayScene(opts) -- 70
	local frame = createSceneFrame(0.18) -- 71
	local root = frame.inner -- 72
	local S = { -- 75
		phase = "play", -- 76
		x = 0, -- 77
		scroll = 0, -- 77
		time = 0, -- 77
		uiT = 0, -- 77
		run = 0, -- 77
		y = 0, -- 78
		vy = 0, -- 78
		onGround = true, -- 78
		hold = false, -- 78
		keyDown = false, -- 78
		torch = 1, -- 79
		minTorch = 1, -- 79
		fires = 0, -- 79
		prevSin = 0, -- 79
		failKind = "stone", -- 79
		fi = 0, -- 79
		shake = 0, -- 80
		hit = 0, -- 80
		endT = 0, -- 80
		towers = {}, -- 81
		picks = {}, -- 82
		arrows = {}, -- 83
		parts = {} -- 84
	} -- 84
	do -- 84
		local i = 0 -- 86
		while i < TW_N do -- 86
			local ____S_towers_0 = S.towers -- 86
			____S_towers_0[#____S_towers_0 + 1] = { -- 87
				i = i, -- 87
				x = TW_FIRST + i * TW_STEP, -- 87
				lit = 0, -- 87
				burned = false, -- 87
				pop = 0 -- 87
			} -- 87
			i = i + 1 -- 86
		end -- 86
	end -- 86
	for ____, px in ipairs(PICKUP_XS) do -- 89
		local ____S_picks_1 = S.picks -- 89
		____S_picks_1[#____S_picks_1 + 1] = {x = px, taken = false} -- 89
	end -- 89
	local function nightM() -- 91
		return clamp((S.x - (TW_FIRST + 7 * TW_STEP - 300)) / 600, 0, 1) -- 91
	end -- 91
	local function speedNow() -- 92
		return SPEED * (1 + RAMP * clamp(S.x / GOAL_X, 0, 1)) -- 92
	end -- 92
	local heroFrame = 0 -- 95
	local canvas = createCanvas(root) -- 98
	canvas.node:onRender(function() -- 99
		canvas:paint({ -- 100
			scroll = S.scroll, -- 101
			night = nightM(), -- 101
			flash = 0, -- 101
			shake = S.shake, -- 101
			hit = S.hit, -- 101
			hero = {x = S.x, y = S.y, torch = S.torch}, -- 102
			towers = S.towers, -- 103
			arrows = S.arrows, -- 103
			picks = S.picks, -- 103
			parts = S.parts, -- 103
			time = S.uiT, -- 103
			heroFrame = heroFrame -- 104
		}) -- 104
		return false -- 106
	end) -- 99
	local heroShadow = DrawNode() -- 110
	heroShadow:addTo(root) -- 111
	local hud = DrawNode() -- 114
	hud:addTo(root) -- 115
	local hudText = Node() -- 116
	hudText:addTo(root) -- 117
	local LS = 0.71 -- 119
	local function label(font, size, c, x, y, ax, ls) -- 120
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 121
		lb.color = c -- 122
		lb.anchor = Vec2(ax, 1) -- 123
		lb.scaleX = LS -- 124
		lb.scaleY = LS -- 124
		lb.position = Vec2( -- 125
			x, -- 125
			Y(y) + size -- 125
		) -- 125
		if ls > 0 then -- 125
			lb.spacing = math.floor(ls * 2 + 0.5) -- 126
		end -- 126
		lb:addTo(hudText) -- 127
		return lb -- 128
	end -- 120
	local HDR_CY = 18 + 25 -- 131
	local tChapter = label( -- 132
		FONT_B, -- 132
		20, -- 132
		C_DEEP, -- 132
		24, -- 132
		HDR_CY + 7, -- 132
		0, -- 132
		2.5 -- 132
	) -- 132
	tChapter.text = "肆 · 敌台" -- 133
	local tSub = label( -- 134
		FONT_R, -- 134
		12.5, -- 134
		rgb(C_INK, 0.72), -- 134
		166, -- 134
		HDR_CY + 4, -- 134
		0, -- 134
		1 -- 134
	) -- 134
	tSub.text = "火光传十二座" -- 135
	local tPct = label( -- 136
		FONT_B, -- 136
		14, -- 136
		rgb(C_INK, 0.7), -- 136
		566, -- 136
		HDR_CY + 4, -- 136
		0, -- 136
		0.4 -- 136
	) -- 136
	tPct.text = "100%" -- 137
	local tFeng = label( -- 138
		FONT_B, -- 138
		18, -- 138
		C_PAPER2, -- 138
		1046, -- 138
		HDR_CY + 6, -- 138
		0.5, -- 138
		0 -- 138
	) -- 138
	tFeng.text = "0" -- 139
	local tFengLab = label( -- 140
		FONT_B, -- 140
		13, -- 140
		rgb(C_INK, 0.65), -- 140
		1046 + 26, -- 140
		HDR_CY + 4, -- 140
		0, -- 140
		1 -- 140
	) -- 140
	tFengLab.text = "烽" -- 141
	local tSpace = label( -- 144
		FONT_B, -- 144
		17, -- 144
		C_DEEP, -- 144
		132 + 75, -- 144
		614 + 52 + 28, -- 144
		0.5, -- 144
		3 -- 144
	) -- 144
	tSpace.text = "空 格" -- 145
	local tJump = label( -- 146
		FONT_B, -- 146
		26, -- 146
		C_DEEP, -- 146
		132 + 172, -- 146
		614 + 52 + 30, -- 146
		0, -- 146
		0 -- 146
	) -- 146
	tJump.text = "跳" -- 147
	local rows = {"石堆 · 低箭", "高箭", "点台", "几烽"} -- 148
	local vals = {"小石点跳，大石按住", "站着别动", "自动引火，火把回一点", "到城楼时还亮着几座"} -- 149
	do -- 149
		local i = 0 -- 150
		while i < #rows do -- 150
			local ry = 614 + 58 + i * 30 -- 151
			local k = label( -- 152
				FONT_B, -- 152
				14, -- 152
				C_DEEP, -- 152
				416, -- 152
				ry, -- 152
				0, -- 152
				1.2 -- 152
			) -- 152
			k.text = rows[i + 1] -- 153
			local v = label( -- 154
				FONT_R, -- 154
				13, -- 154
				rgb(C_INK, 0.82), -- 154
				526, -- 154
				ry, -- 154
				0, -- 154
				0.3 -- 154
			) -- 154
			v.text = vals[i + 1] -- 155
			i = i + 1 -- 150
		end -- 150
	end -- 150
	local finished = false -- 159
	local function endRun(won) -- 160
		if finished then -- 160
			return -- 161
		end -- 161
		finished = true -- 162
		opts.onFinish({ -- 163
			won = won, -- 164
			secs = S.time, -- 164
			fires = S.fires, -- 164
			minTorch = S.minTorch, -- 164
			passed = #__TS__ArrayFilter( -- 165
				S.towers, -- 165
				function(____, t) return t.x <= S.x end -- 165
			), -- 165
			torch = S.torch, -- 166
			failKind = S.failKind -- 166
		}) -- 166
	end -- 160
	local function die(kind) -- 169
		if S.phase ~= "play" then -- 169
			return -- 170
		end -- 170
		S.phase = "lose" -- 171
		S.endT = 0 -- 172
		S.failKind = kind -- 173
		S.shake = 1 -- 174
		S.hit = 1 -- 175
	end -- 169
	local function win() -- 177
		if S.phase ~= "play" then -- 177
			return -- 178
		end -- 178
		S.phase = "win" -- 179
		S.endT = 0 -- 180
	end -- 177
	local function update(dt) -- 184
		do -- 184
			local i = #S.parts - 1 -- 185
			while i >= 0 do -- 185
				local p = S.parts[i + 1] -- 186
				p.x = p.x + p.vx * dt -- 187
				p.y = p.y + p.vy * dt -- 187
				p.vy = p.vy - 520 * dt -- 187
				p.life = p.life - dt -- 187
				if p.life <= 0 then -- 187
					__TS__ArraySplice(S.parts, i, 1) -- 188
				end -- 188
				i = i - 1 -- 185
			end -- 185
		end -- 185
		if S.phase ~= "play" then -- 185
			S.endT = S.endT + dt -- 192
			S.shake = math.max(0, S.shake - dt * 1.7) -- 193
			S.hit = math.max(0, S.hit - dt * 3.6) -- 194
			if S.endT > 0.45 then -- 194
				endRun(S.phase == "win") -- 195
			end -- 195
			return -- 196
		end -- 196
		S.time = S.time + dt -- 199
		S.uiT = S.uiT + dt -- 200
		S.shake = math.max(0, S.shake - dt * 2.6) -- 201
		S.hit = math.max(0, S.hit - dt * 1.6) -- 202
		if S.onGround then -- 202
			local sn = math.sin(S.run * 13) -- 206
			if S.prevSin > 0.02 and sn <= 0.02 then -- 206
				do -- 206
					local i = 0 -- 208
					while i < 3 do -- 208
						local ____S_parts_2 = S.parts -- 208
						____S_parts_2[#____S_parts_2 + 1] = { -- 209
							x = S.x + (math.random() - 0.5) * 16, -- 210
							y = GROUND - 2, -- 210
							vx = -60 - math.random() * 90, -- 211
							vy = 30 + math.random() * 60, -- 211
							life = 0.25 + math.random() * 0.2, -- 212
							max = 0.45, -- 212
							r = 1.4 + math.random() * 1.6, -- 213
							c = C_SANDD -- 213
						} -- 213
						i = i + 1 -- 208
					end -- 208
				end -- 208
			end -- 208
			S.prevSin = sn -- 217
		end -- 217
		S.x = S.x + speedNow() * dt -- 220
		S.run = S.run + dt -- 221
		if not S.onGround then -- 221
			if S.hold and not S.keyDown and S.vy > JUMP_CUT_VY then -- 221
				S.vy = S.vy * JUMP_CUT -- 225
				S.hold = false -- 225
			end -- 225
			S.vy = S.vy - GRAV * dt -- 226
			S.y = S.y + S.vy * dt -- 227
			if S.y <= 0 then -- 227
				S.y = 0 -- 229
				S.vy = 0 -- 229
				S.onGround = true -- 229
			end -- 229
		end -- 229
		local drainMul = 1 + 0.25 * nightM() -- 234
		S.torch = math.max(0, S.torch - (TORCH_DRAIN * drainMul + (S.onGround and 0 or AIR_DRAIN)) * dt) -- 235
		if S.torch < S.minTorch then -- 235
			S.minTorch = S.torch -- 236
		end -- 236
		for ____, t in ipairs(S.towers) do -- 239
			if not t.burned and math.abs(S.x - t.x) < 50 then -- 239
				t.burned = true -- 241
				t.lit = TOWER_BURN -- 241
				t.pop = 1 -- 241
				S.torch = math.min( -- 242
					1, -- 242
					S.torch + TOWER_GIVE * (1 + 0.35 * nightM()) -- 242
				) -- 242
				S.fires = S.fires + 1 -- 243
				do -- 243
					local i = 0 -- 244
					while i < 12 do -- 244
						local ____S_parts_3 = S.parts -- 244
						____S_parts_3[#____S_parts_3 + 1] = { -- 245
							x = t.x + (math.random() - 0.5) * 40, -- 246
							y = GROUND - TOWER_H - 10 + (math.random() - 0.5) * 20, -- 246
							vx = (math.random() - 0.5) * 200, -- 247
							vy = 160 + math.random() * 200, -- 247
							life = 0.4 + math.random() * 0.3, -- 248
							max = 0.7, -- 248
							r = 2 + math.random() * 3, -- 249
							c = C_EMBER -- 249
						} -- 249
						i = i + 1 -- 244
					end -- 244
				end -- 244
			end -- 244
			if t.lit > 0 then -- 244
				t.lit = math.max(0, t.lit - dt) -- 253
			end -- 253
			if t.pop > 0 then -- 253
				t.pop = math.max(0, t.pop - dt * 1.6) -- 254
			end -- 254
		end -- 254
		for ____, pk in ipairs(S.picks) do -- 258
			do -- 258
				if pk.taken or math.abs(S.x - pk.x) > 34 or S.y > 80 then -- 258
					goto __continue47 -- 259
				end -- 259
				pk.taken = true -- 260
				S.torch = math.min(1, S.torch + 0.15) -- 261
				do -- 261
					local i = 0 -- 263
					while i < 14 do -- 263
						local a = i / 14 * 6.2832 + math.random() * 0.2 -- 264
						local sp = 150 + math.random() * 90 -- 265
						local ____S_parts_4 = S.parts -- 265
						____S_parts_4[#____S_parts_4 + 1] = { -- 266
							x = pk.x, -- 267
							y = GROUND - 22, -- 267
							vx = math.cos(a) * sp, -- 268
							vy = 40 + math.sin(a) * sp * 0.7 + 90, -- 268
							life = 0.55 + math.random() * 0.25, -- 269
							max = 0.8, -- 269
							r = 2.4 + math.random() * 2, -- 270
							c = C_EMBER -- 270
						} -- 270
						i = i + 1 -- 263
					end -- 263
				end -- 263
				do -- 263
					local i = 0 -- 273
					while i < 6 do -- 273
						local ____S_parts_5 = S.parts -- 273
						____S_parts_5[#____S_parts_5 + 1] = { -- 274
							x = pk.x + (math.random() - 0.5) * 16, -- 275
							y = GROUND - 30, -- 275
							vx = (math.random() - 0.5) * 40, -- 276
							vy = 120 + math.random() * 70, -- 276
							life = 0.75 + math.random() * 0.25, -- 277
							max = 1, -- 277
							r = 3 + math.random() * 2, -- 278
							c = C_PAPER2 -- 278
						} -- 278
						i = i + 1 -- 273
					end -- 273
				end -- 273
			end -- 273
			::__continue47:: -- 273
		end -- 273
		for ____, s in ipairs(STONES) do -- 284
			if S.x > s.x - 8 and S.x < s.x + s.w + 8 and S.y < s.h then -- 284
				die("stone") -- 285
				return -- 285
			end -- 285
		end -- 285
		local lead = speedNow() * FLY_T -- 289
		while S.fi < #FOES and S.x >= FOES[S.fi + 1].x - lead do -- 289
			local f = FOES[S.fi + 1] -- 291
			S.fi = S.fi + 1 -- 292
			local ____S_arrows_6 = S.arrows -- 292
			____S_arrows_6[#____S_arrows_6 + 1] = { -- 293
				x = PW_R + 40, -- 294
				prevX = PW_R + 40, -- 294
				y = f.hi == 1 and HIGH_Y or LOW_Y, -- 294
				hi = f.hi == 1, -- 294
				vx = -(PW_R + 40 - HERO_X) / FLY_T -- 295
			} -- 295
		end -- 295
		do -- 295
			local i = #S.arrows - 1 -- 298
			while i >= 0 do -- 298
				local a = S.arrows[i + 1] -- 299
				a.prevX = a.x -- 300
				a.x = a.x + a.vx * dt -- 301
				if a.prevX > HERO_X and a.x <= HERO_X then -- 301
					local top = GROUND - S.y - BODY_H -- 303
					local bot = GROUND - S.y -- 303
					if a.y >= top and a.y <= bot then -- 303
						die(a.hi and "high" or "low") -- 304
						return -- 304
					end -- 304
				end -- 304
				if a.x < PX - 80 then -- 304
					__TS__ArraySplice(S.arrows, i, 1) -- 306
				end -- 306
				i = i - 1 -- 298
			end -- 298
		end -- 298
		if S.torch <= 0 then -- 298
			die("torch") -- 309
			return -- 309
		end -- 309
		if S.x >= GOAL_X then -- 309
			win() -- 310
			return -- 310
		end -- 310
		S.scroll = math.max(0, S.x - HERO_X) -- 312
	end -- 184
	local function tick(dt) -- 316
		update(math.min(0.05, dt)) -- 317
		local tt = S.run * 13 / 6.283185307179586 % 1 -- 320
		heroFrame = S.onGround and math.min( -- 321
			3, -- 321
			math.floor(tt * 4) -- 321
		) or 2 -- 321
		heroShadow:clear() -- 322
		heroShadow:drawEllipse( -- 323
			Vec2( -- 323
				HERO_X + 2, -- 323
				Y(GROUND + 4) -- 323
			), -- 323
			math.max(10, 30 - S.y * 0.06), -- 324
			6, -- 324
			rgb( -- 324
				C_DEEP, -- 324
				math.max(0.04, 0.2 - S.y * 0.0004) -- 324
			) -- 324
		) -- 324
		hud:clear() -- 327
		hud:drawRect( -- 328
			Rect( -- 328
				0, -- 328
				Y(1.5), -- 328
				W, -- 328
				1.5 -- 328
			), -- 328
			rgb(C_INK, 0.3) -- 328
		) -- 328
		hud:drawRect( -- 329
			Rect( -- 329
				0, -- 329
				Y(H), -- 329
				W, -- 329
				1.5 -- 329
			), -- 329
			rgb(C_INK, 0.3) -- 329
		) -- 329
		hud:drawRect( -- 330
			Rect(0, 0, 1.5, H), -- 330
			rgb(C_INK, 0.3) -- 330
		) -- 330
		hud:drawRect( -- 331
			Rect(W - 1.5, 0, 1.5, H), -- 331
			rgb(C_INK, 0.3) -- 331
		) -- 331
		do -- 331
			local tx = 336 + 13 -- 335
			local shaftTop = HDR_CY + 2 -- 335
			local shaftBot = HDR_CY + 17 -- 335
			hud:drawSegment( -- 336
				Vec2( -- 336
					tx, -- 336
					Y(shaftBot) -- 336
				), -- 336
				Vec2( -- 336
					tx, -- 336
					Y(shaftTop) -- 336
				), -- 336
				2.5, -- 336
				rgb(C_INK, 0.95) -- 336
			) -- 336
			hud:drawRect( -- 337
				Rect( -- 337
					tx - 5, -- 337
					Y(shaftTop - 5 + 8), -- 337
					10, -- 337
					8 -- 337
				), -- 337
				C_SANDL, -- 337
				2, -- 337
				rgb(C_INK, 0.9) -- 337
			) -- 337
			local fh = 10 + 13 * S.torch -- 338
			local wob = math.sin(S.uiT * 9) * 1 -- 339
			local fx = tx + wob -- 340
			local fy = shaftTop - 6 -- 340
			local flame = { -- 341
				Vec2( -- 342
					fx - 6, -- 342
					Y(fy) -- 342
				), -- 342
				Vec2( -- 342
					fx - 8, -- 342
					Y(fy - fh * 0.55) -- 342
				), -- 342
				Vec2( -- 342
					fx, -- 342
					Y(fy - fh) -- 342
				), -- 342
				Vec2( -- 343
					fx + 8, -- 343
					Y(fy - fh * 0.55) -- 343
				), -- 343
				Vec2( -- 343
					fx + 6, -- 343
					Y(fy) -- 343
				) -- 343
			} -- 343
			local fc = S.torch < 0.28 and C_VERM or C_EMBER -- 345
			local vv = {} -- 346
			for ____, v in ipairs(flame) do -- 347
				vv[#vv + 1] = { -- 347
					v, -- 347
					rgb(fc, 0.95) -- 347
				} -- 347
			end -- 347
			hud:drawVertices(vv) -- 348
			hud:drawPolyline( -- 349
				{ -- 349
					flame[1], -- 349
					flame[2], -- 349
					flame[3], -- 349
					flame[4], -- 349
					flame[5] -- 349
				}, -- 349
				2, -- 349
				rgb(C_INK, 0.85), -- 349
				true -- 349
			) -- 349
		end -- 349
		hud:drawRect( -- 353
			Rect( -- 353
				370, -- 353
				Y(HDR_CY + 6), -- 353
				176, -- 353
				11 -- 353
			), -- 353
			rgb(C_DEEP, 0.18) -- 353
		) -- 353
		hud:drawRect( -- 354
			Rect( -- 354
				370, -- 354
				Y(HDR_CY + 6), -- 354
				176 * S.torch, -- 354
				11 -- 354
			), -- 354
			S.torch < 0.28 and C_VERM or C_EMBER -- 354
		) -- 354
		do -- 354
			local i = 1 -- 355
			while i < 4 do -- 355
				local gx = 370 + 176 * i / 4 -- 356
				hud:drawSegment( -- 357
					Vec2( -- 357
						gx, -- 357
						Y(HDR_CY - 3.5) -- 357
					), -- 357
					Vec2( -- 357
						gx, -- 357
						Y(HDR_CY + 3.5) -- 357
					), -- 357
					1, -- 357
					rgb(C_PAPER2, 0.55) -- 357
				) -- 357
				i = i + 1 -- 355
			end -- 355
		end -- 355
		local lowTorch = S.torch < 0.28 -- 360
		local critTorch = S.torch < 0.12 -- 360
		local pulse = 0.5 + 0.5 * math.sin(S.uiT * (critTorch and 12 or 7)) -- 361
		hud:drawRect( -- 362
			Rect( -- 362
				370, -- 362
				Y(HDR_CY + 6), -- 362
				176, -- 362
				11 -- 362
			), -- 362
			Color(0, 0, 0, 0), -- 362
			1.8, -- 362
			rgb(C_INK, 0.55 + (lowTorch and 0.4 * pulse or 0)) -- 363
		) -- 363
		do -- 363
			local i = 0 -- 365
			while i < TW_N do -- 365
				local tw = S.towers[i + 1] -- 366
				local px = 686 + i * 24 -- 367
				local py = HDR_CY - 4 -- 367
				local c = tw.lit > 0 and C_EMBER or (tw.burned and C_SANDD or rgb(C_DEEP, 0.1)) -- 368
				hud:drawRect( -- 369
					Rect( -- 369
						px, -- 369
						Y(py + 8), -- 369
						19, -- 369
						8 -- 369
					), -- 369
					c -- 369
				) -- 369
				hud:drawRect( -- 370
					Rect( -- 370
						px, -- 370
						Y(py + 8), -- 370
						19, -- 370
						8 -- 370
					), -- 370
					Color(0, 0, 0, 0), -- 370
					1, -- 370
					rgb(C_INK, 0.35) -- 370
				) -- 370
				i = i + 1 -- 365
			end -- 365
		end -- 365
		hud:drawCircle( -- 374
			Vec2( -- 374
				1046, -- 374
				Y(HDR_CY) -- 374
			), -- 374
			17, -- 374
			C_VERM -- 374
		) -- 374
		hud:drawRing( -- 375
			Vec2( -- 375
				1046, -- 375
				Y(HDR_CY) -- 375
			), -- 375
			15.6, -- 375
			17.4, -- 375
			rgb(C_INK, 0.8) -- 375
		) -- 375
		hud:drawRect( -- 378
			Rect( -- 378
				PX, -- 378
				Y(614 + 1.5), -- 378
				PW, -- 378
				1.5 -- 378
			), -- 378
			rgb(C_INK, 0.45) -- 378
		) -- 378
		hud:drawRect( -- 379
			Rect( -- 379
				132, -- 379
				Y(614 + 52 + 44), -- 379
				150, -- 379
				44 -- 379
			), -- 379
			C_PAPER2, -- 379
			2, -- 379
			rgb(C_INK, 0.62) -- 379
		) -- 379
		do -- 379
			local i = 0 -- 380
			while i < 4 do -- 380
				hud:drawRect( -- 381
					Rect( -- 381
						400, -- 381
						Y(614 + 58 + i * 30 + 3), -- 381
						4, -- 381
						15 -- 381
					), -- 381
					C_SEAM -- 381
				) -- 381
				i = i + 1 -- 380
			end -- 380
		end -- 380
		hud:drawRect( -- 385
			Rect( -- 385
				PX + PW, -- 385
				Y(PY + 9 + PH), -- 385
				9, -- 385
				PH -- 385
			), -- 385
			rgb(C_DEEP, 0.28) -- 385
		) -- 385
		hud:drawRect( -- 386
			Rect( -- 386
				PX + 9, -- 386
				Y(PY + PH + 9), -- 386
				PW, -- 386
				9 -- 386
			), -- 386
			rgb(C_DEEP, 0.28) -- 386
		) -- 386
		hud:drawRect( -- 387
			Rect( -- 387
				PX, -- 387
				Y(PY + 3.4), -- 387
				PW, -- 387
				3.4 -- 387
			), -- 387
			C_INK -- 387
		) -- 387
		hud:drawRect( -- 388
			Rect( -- 388
				PX, -- 388
				Y(PY + PH), -- 388
				PW, -- 388
				3.4 -- 388
			), -- 388
			C_INK -- 388
		) -- 388
		hud:drawRect( -- 389
			Rect( -- 389
				PX, -- 389
				Y(PY + PH), -- 389
				3.4, -- 389
				PH -- 389
			), -- 389
			C_INK -- 389
		) -- 389
		hud:drawRect( -- 390
			Rect( -- 390
				PX + PW - 3.4, -- 390
				Y(PY + PH), -- 390
				3.4, -- 390
				PH -- 390
			), -- 390
			C_INK -- 390
		) -- 390
		tPct.text = tostring(math.floor(S.torch * 100 + 0.5)) .. "%" -- 393
		tPct.color = S.torch < 0.28 and C_VERM or rgb(C_INK, 0.7) -- 394
		tFeng.text = "" .. tostring(#__TS__ArrayFilter( -- 395
			S.towers, -- 395
			function(____, t) return t.burned and t.lit > 0 end -- 395
		)) -- 395
		local n = nightM() -- 396
		tSub.text = n > 0.5 and "夜 · 只照得到火把一圈" or "火光传十二座" -- 397
		tSub.color = n > 0.5 and rgb(C_VERM, 0.85) or rgb(C_INK, 0.72) -- 398
		return false -- 399
	end -- 316
	root:schedule(tick) -- 401
	local function jump() -- 404
		if S.phase ~= "play" or not S.onGround then -- 404
			return -- 405
		end -- 405
		S.vy = JUMP_V -- 406
		S.onGround = false -- 407
		S.hold = true -- 408
		S.keyDown = true -- 409
	end -- 404
	root:onKeyDown(function(key) -- 411
		if key == "Space" then -- 411
			S.keyDown = true -- 412
			jump() -- 412
			return true -- 412
		end -- 412
		if key == "P" then -- 412
			opts.onQuit() -- 413
			return true -- 413
		end -- 413
		return false -- 414
	end) -- 411
	root:onKeyUp(function(key) -- 416
		if key == "Space" then -- 416
			S.keyDown = false -- 417
			return true -- 417
		end -- 417
		return false -- 418
	end) -- 416
	frame.input:onTapBegan(function() -- 420
		jump() -- 420
	end) -- 420
	frame.input:onTapEnded(function() -- 421
		S.keyDown = false -- 421
		S.hold = false -- 421
	end) -- 421
	print("[Level4Play] 玩法就绪") -- 423
	return {destroy = function() -- 424
		root:unschedule() -- 425
		frame:destroy() -- 425
	end} -- 425
end -- 70
return ____exports -- 70