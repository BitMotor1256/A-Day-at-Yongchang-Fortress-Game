-- [ts]: Level3Play.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local __TS__ArraySplice = ____lualib.__TS__ArraySplice -- 1
local __TS__ArrayUnshift = ____lualib.__TS__ArrayUnshift -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local Map = ____lualib.Map -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____SkipKey = require("Script.SkipKey") -- 9
local bindSkipP = ____SkipKey.bindSkipP -- 9
local ____Dora = require("Dora") -- 10
local Audio = ____Dora.Audio -- 11
local Color = ____Dora.Color -- 12
local DrawNode = ____Dora.DrawNode -- 13
local Label = ____Dora.Label -- 15
local Node = ____Dora.Node -- 16
local Rect = ____Dora.Rect -- 17
local Size = ____Dora.Size -- 18
local Sprite = ____Dora.Sprite -- 19
local Vec2 = ____Dora.Vec2 -- 20
local ____Pause = require("Script.Pause") -- 22
local isPaused = ____Pause.isPaused -- 22
local ____Bgm = require("Script.Bgm") -- 23
local playLevelTrack = ____Bgm.playLevelTrack -- 23
local stopLevelTrack = ____Bgm.stopLevelTrack -- 23
local ____Nav = require("Script.Nav") -- 24
local backToTitle = ____Nav.backToTitle -- 24
local ____Level3ResultScene = require("Script.Level3ResultScene") -- 25
local startLevel3Result = ____Level3ResultScene.startLevel3Result -- 25
local ____Level3PostScene = require("Script.Level3PostScene") -- 26
local startLevel3Post = ____Level3PostScene.startLevel3Post -- 26
local ____Level4PreScene = require("Script.Level4PreScene") -- 27
local startLevel4Pre = ____Level4PreScene.startLevel4Pre -- 27
local ____Level4Start = require("Script.Level4Start") -- 28
local startLevel4Start = ____Level4Start.startLevel4Start -- 28
local ____Level4PlayScene = require("Script.Level4PlayScene") -- 29
local createLevel4PlayScene = ____Level4PlayScene.createLevel4PlayScene -- 29
local ____Level4ResultScene = require("Script.Level4ResultScene") -- 30
local startLevel4Result = ____Level4ResultScene.startLevel4Result -- 30
local ____Level4PostScene = require("Script.Level4PostScene") -- 31
local startLevel4Post = ____Level4PostScene.startLevel4Post -- 31
local ____Level5PreScene = require("Script.Level5PreScene") -- 32
local startLevel5Pre = ____Level5PreScene.startLevel5Pre -- 32
local ____Level5Start = require("Script.Level5Start") -- 33
local startLevel5Start = ____Level5Start.startLevel5Start -- 33
local ____Level5End = require("Script.Level5End") -- 34
local startLevel5End = ____Level5End.startLevel5End -- 34
local ____Level5Play = require("Script.Level5Play") -- 35
local startLevel5Play = ____Level5Play.startLevel5Play -- 35
local ____Level5Post = require("Script.Level5Post") -- 36
local startLevel5Post = ____Level5Post.startLevel5Post -- 36
local ____Level5Result = require("Script.Level5Result") -- 37
local startLevel5Result = ____Level5Result.startLevel5Result -- 37
local ____SceneFrame = require("Script.SceneFrame") -- 39
local createSceneFrame = ____SceneFrame.createSceneFrame -- 39
local W = 1280 -- 41
local H = 800 -- 41
local G = 24 -- 44
local COLS = 44 -- 44
local ROWS = 22 -- 44
local GW = COLS * G -- 45
local GH = ROWS * G -- 45
local OX = (W - GW) / 2 -- 46
local OY = 86 -- 47
local ST_T = OY + GH -- 48
local ST_Y = ST_T -- 49
local NEED = 3 -- 52
local TOTAL_POUR = 24 -- 52
local SPD_0 = 3.9 -- 53
local SPD_STEP = 0.15 -- 53
local SPD_MAX = 5.1 -- 53
local LEN_0 = 2 -- 54
local LEN_MAX = 6 -- 54
local CUT = 2 -- 54
local WIN_KEEP = 38 -- 55
local DRY_GRACE = 18 -- 55
local NEVER_GRACE = 60 -- 55
local NEED_LEN = {3, 4, 5, 0} -- 56
local RESET_LEN = {2, 3, 4, 0} -- 57
local START_DELAY = 0.9 -- 58
local STUN = 0.5 -- 58
local DITCH_MAX = 1 -- 59
local DITCH_T = 4 -- 59
local DITCH_ROWS = {6, 7, 14, 15} -- 60
local C_PAPER = Color(237, 227, 200, 255) -- 63
local C_PAPER2 = Color(243, 234, 211, 255) -- 64
local C_SAND = Color(212, 203, 171, 255) -- 65
local C_SEAM = Color(168, 159, 127, 255) -- 66
local C_TEAL = Color(90, 121, 104, 255) -- 67
local C_INK = Color(36, 73, 70, 255) -- 68
local C_DEEP = Color(23, 51, 48, 255) -- 69
local C_VERM = Color(163, 59, 42, 255) -- 70
local C_GOLD = Color(176, 138, 66, 255) -- 71
local C_LV1 = Color(184, 198, 158, 255) -- 72
local C_LV2 = Color(150, 180, 128, 255) -- 73
local C_LV3 = Color(104, 150, 100, 255) -- 74
local C_EMPTY = Color(214, 206, 183, 255) -- 75
local function approach(v, target, step) -- 77
	if v < target then -- 77
		return math.min(target, v + step) -- 78
	end -- 78
	if v > target then -- 78
		return math.max(target, v - step) -- 79
	end -- 79
	return v -- 80
end -- 77
local function mixColor(a, b, t) -- 82
	return Color( -- 83
		math.floor(a.r + (b.r - a.r) * t + 0.5), -- 84
		math.floor(a.g + (b.g - a.g) * t + 0.5), -- 85
		math.floor(a.b + (b.b - a.b) * t + 0.5), -- 86
		math.floor(a.a + (b.a - a.a) * t + 0.5) -- 87
	) -- 87
end -- 82
local C_WATER_HI = Color(126, 166, 156, 255) -- 91
local C_WATER_LO = Color(58, 92, 88, 255) -- 92
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 94
local FONT_M = "Font/SourceHanSerifSC-Medium.ttf" -- 95
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 96
local THUD = "Audio/sfx3_water.wav" -- 98
local SOUR = "Audio/lv2_miss.wav" -- 99
local FIELD_DEF = { -- 107
	{ -- 108
		cn = "甲", -- 108
		c0 = 1, -- 108
		r0 = 1, -- 108
		c1 = 12, -- 108
		r1 = 5 -- 108
	}, -- 108
	{ -- 109
		cn = "乙", -- 109
		c0 = 16, -- 109
		r0 = 1, -- 109
		c1 = 32, -- 109
		r1 = 5 -- 109
	}, -- 109
	{ -- 110
		cn = "丙", -- 110
		c0 = 36, -- 110
		r0 = 1, -- 110
		c1 = 42, -- 110
		r1 = 5 -- 110
	}, -- 110
	{ -- 111
		cn = "丁", -- 111
		c0 = 1, -- 111
		r0 = 8, -- 111
		c1 = 7, -- 111
		r1 = 13 -- 111
	}, -- 111
	{ -- 112
		cn = "戊", -- 112
		c0 = 11, -- 112
		r0 = 8, -- 112
		c1 = 27, -- 112
		r1 = 13 -- 112
	}, -- 112
	{ -- 113
		cn = "己", -- 113
		c0 = 31, -- 113
		r0 = 8, -- 113
		c1 = 42, -- 113
		r1 = 13 -- 113
	}, -- 113
	{ -- 114
		cn = "庚", -- 114
		c0 = 1, -- 114
		r0 = 16, -- 114
		c1 = 19, -- 114
		r1 = 20 -- 114
	}, -- 114
	{ -- 115
		cn = "辛", -- 115
		c0 = 23, -- 115
		r0 = 16, -- 115
		c1 = 42, -- 115
		r1 = 20 -- 115
	} -- 115
} -- 115
local GATES = { -- 118
	{c = 13, r = 3, f = 0, side = "w"}, -- 119
	{c = 15, r = 3, f = 1, side = "e"}, -- 120
	{c = 33, r = 3, f = 1, side = "w"}, -- 121
	{c = 35, r = 3, f = 2, side = "e"}, -- 122
	{c = 8, r = 10, f = 3, side = "w"}, -- 123
	{c = 10, r = 10, f = 4, side = "e"}, -- 124
	{c = 28, r = 10, f = 4, side = "w"}, -- 125
	{c = 30, r = 10, f = 5, side = "e"}, -- 126
	{c = 20, r = 18, f = 6, side = "w"}, -- 127
	{c = 22, r = 18, f = 7, side = "e"} -- 128
} -- 128
local DIRV = {u = {c = 0, r = -1}, d = {c = 0, r = 1}, l = {c = -1, r = 0}, r = {c = 1, r = 0}} -- 131
local OPP = {u = "d", d = "u", l = "r", r = "l"} -- 134
local function inField(c, r) -- 136
	do -- 136
		local i = 0 -- 137
		while i < #FIELD_DEF do -- 137
			local f = FIELD_DEF[i + 1] -- 138
			if c >= f.c0 and c <= f.c1 and r >= f.r0 and r <= f.r1 then -- 138
				return i -- 139
			end -- 139
			i = i + 1 -- 137
		end -- 137
	end -- 137
	return -1 -- 141
end -- 136
local function isCh(c, r) -- 143
	return c >= 0 and r >= 0 and c < COLS and r < ROWS and inField(c, r) < 0 -- 144
end -- 143
local function isOuter(c, r) -- 145
	return r == 0 or r == ROWS - 1 or c == 0 or c == COLS - 1 -- 146
end -- 145
local function gateAt(c, r) -- 148
	for ____, g in ipairs(GATES) do -- 149
		if g.c == c and g.r == r then -- 149
			return g -- 149
		end -- 149
	end -- 149
	return nil -- 150
end -- 148
function ____exports.createLevel3Play(parent, opts) -- 169
	local spawnDitch, autoDir -- 169
	local function block(p, x, y, w, h, c, al) -- 171
		if al == nil then -- 171
			al = 1 -- 172
		end -- 172
		local s = Sprite("Image/StartUI/white.png") -- 174
		s.size = Size( -- 175
			math.abs(w), -- 175
			math.abs(h) -- 175
		) -- 175
		s.anchor = Vec2(0, 1) -- 176
		s.color = c -- 177
		s.opacity = al -- 178
		s.position = Vec2(x, H - y) -- 179
		s.visible = true -- 180
		s:addTo(p) -- 181
		return s -- 182
	end -- 171
	local function img(p, file, x, y, w, h) -- 185
		local s = Sprite(file) -- 186
		s.size = Size(w, h) -- 187
		s.anchor = Vec2(0, 1) -- 188
		s.position = Vec2(x, H - y) -- 189
		s.visible = true -- 190
		s:addTo(p) -- 191
		return s -- 192
	end -- 185
	local function label(p, font, size, c, x, y, ax, ls) -- 195
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 199
		lb.color = c -- 200
		lb.anchor = Vec2(ax, 1) -- 201
		lb.scaleX = 0.5 -- 202
		lb.scaleY = 0.5 -- 203
		lb.position = Vec2(x, H - y + size) -- 204
		if ls > 0 then -- 204
			lb.spacing = math.floor(ls * 2 + 0.5) -- 205
		end -- 205
		lb.visible = true -- 206
		lb:addTo(p) -- 207
		return lb -- 208
	end -- 195
	local layer = Node() -- 211
	layer.size = Size(W, H) -- 212
	layer.anchor = Vec2(0, 0) -- 213
	layer.position = Vec2(0, 0) -- 214
	layer:addTo(parent) -- 215
	block( -- 218
		layer, -- 218
		0, -- 218
		0, -- 218
		W, -- 218
		H, -- 218
		C_PAPER -- 218
	) -- 218
	img( -- 219
		layer, -- 219
		"Image/StartUI/lv3_rampart.png", -- 219
		0, -- 219
		0, -- 219
		1280, -- 219
		86 -- 219
	) -- 219
	img( -- 220
		layer, -- 220
		"Image/StartUI/lv3_grid.png", -- 220
		OX, -- 220
		OY, -- 220
		GW, -- 220
		GH -- 220
	) -- 220
	local dn = DrawNode() -- 223
	dn:addTo(layer) -- 224
	local ST_X0 = OX -- 227
	local ST_X1 = OX + GW -- 227
	block( -- 228
		layer, -- 228
		ST_X0, -- 228
		ST_Y, -- 228
		ST_X1 - ST_X0, -- 228
		H - ST_Y, -- 228
		Color(228, 220, 195, 255) -- 228
	) -- 228
	block( -- 229
		layer, -- 229
		ST_X0, -- 229
		ST_Y, -- 229
		ST_X1 - ST_X0, -- 229
		1, -- 229
		C_SEAM, -- 229
		0.5 -- 229
	) -- 229
	local ks = 30 -- 232
	local kg = 4 -- 232
	local kx = 128 -- 232
	local ky = 660 -- 232
	local keyDef = {{"W", kx + ks + kg, ky}, {"A", kx, ky + ks + kg}, {"S", kx + ks + kg, ky + ks + kg}, {"D", kx + 2 * (ks + kg), ky + ks + kg}} -- 234
	local function mkKey(x, y, ch) -- 241
		block( -- 242
			layer, -- 242
			x + 2, -- 242
			y + 2, -- 242
			ks, -- 242
			ks, -- 242
			C_DEEP, -- 242
			0.14 -- 242
		) -- 242
		block( -- 243
			layer, -- 243
			x, -- 243
			y, -- 243
			ks, -- 243
			ks, -- 243
			Color(252, 247, 232, 255) -- 243
		) -- 243
		block( -- 244
			layer, -- 244
			x, -- 244
			y, -- 244
			ks, -- 244
			1.4, -- 244
			C_INK, -- 244
			0.62 -- 244
		) -- 244
		block( -- 245
			layer, -- 245
			x, -- 245
			y + ks - 1.4, -- 245
			ks, -- 245
			1.4, -- 245
			C_INK, -- 245
			0.62 -- 245
		) -- 245
		block( -- 246
			layer, -- 246
			x, -- 246
			y, -- 246
			1.4, -- 246
			ks, -- 246
			C_INK, -- 246
			0.62 -- 246
		) -- 246
		block( -- 247
			layer, -- 247
			x + ks - 1.4, -- 247
			y, -- 247
			1.4, -- 247
			ks, -- 247
			C_INK, -- 247
			0.62 -- 247
		) -- 247
		label( -- 248
			layer, -- 248
			FONT_B, -- 248
			15, -- 248
			C_DEEP, -- 248
			x + ks / 2, -- 248
			y + 21, -- 248
			0.5, -- 248
			0 -- 248
		).text = ch -- 248
	end -- 241
	for ____, kd in ipairs(keyDef) do -- 250
		mkKey(kd[2], kd[3], kd[1]) -- 250
	end -- 250
	local rkx = kx + 3 * (ks + kg) + 10 -- 252
	mkKey(rkx, ky + ks + kg, "R") -- 253
	label( -- 256
		layer, -- 256
		FONT_B, -- 256
		13, -- 256
		Color(36, 73, 70, 230), -- 256
		kx, -- 256
		ky + 2 * (ks + kg) + 28, -- 256
		0, -- 256
		0.8 -- 256
	).text = "WASD 改道　R 重开" -- 256
	local rows = { -- 260
		{"改道", "水只往前，你能改的只有方向。"}, -- 261
		{"选边", "贴哪边过田口，哪边的田才涨水。"}, -- 262
		{"带水", "续命 2/3/4 格，升档 3/4/5 格；短了只续命，不会升。"}, -- 263
		{"撞岸", "水头断两格；见底了就卡住半秒。"}, -- 264
		{"旱退", "久了不灌就退档，退到干就荒了。"}, -- 265
		{"水沟", "踩上去多带一格，满六格就没了。"} -- 266
	} -- 266
	do -- 266
		local i = 0 -- 268
		while i < #rows do -- 268
			local y = 656 + i * 21 -- 269
			block( -- 270
				layer, -- 270
				290, -- 270
				y - 11, -- 270
				4, -- 270
				13, -- 270
				C_TEAL -- 270
			) -- 270
			label( -- 271
				layer, -- 271
				FONT_M, -- 271
				13, -- 271
				C_DEEP, -- 271
				303, -- 271
				y, -- 271
				0, -- 271
				1.5 -- 271
			).text = rows[i + 1][1] -- 271
			label( -- 272
				layer, -- 272
				FONT_R, -- 272
				12.5, -- 272
				Color(36, 73, 70, 209), -- 272
				346, -- 272
				y, -- 272
				0, -- 272
				0.3 -- 272
			).text = rows[i + 1][2] -- 272
			i = i + 1 -- 268
		end -- 268
	end -- 268
	block( -- 276
		layer, -- 276
		768, -- 276
		ST_Y + 10, -- 276
		1, -- 276
		H - 10 - (ST_Y + 10), -- 276
		C_SEAM, -- 276
		0.42 -- 276
	) -- 276
	local wzSmall = img( -- 279
		layer, -- 279
		"Image/StartUI/face_wave.png", -- 279
		1134, -- 279
		800 - 134, -- 279
		100, -- 279
		134 -- 279
	) -- 279
	local panelRoot = Node() -- 283
	panelRoot.size = Size(W, H) -- 284
	panelRoot.anchor = Vec2(0, 0) -- 285
	panelRoot.position = Vec2(0, 0) -- 286
	panelRoot:addTo(layer) -- 287
	block( -- 289
		panelRoot, -- 289
		792, -- 289
		690, -- 289
		332, -- 289
		108, -- 289
		Color(252, 247, 232, 255) -- 289
	) -- 289
	block( -- 290
		panelRoot, -- 290
		792, -- 290
		690, -- 290
		332, -- 290
		1, -- 290
		C_SEAM, -- 290
		0.9 -- 290
	) -- 290
	block( -- 291
		panelRoot, -- 291
		792, -- 291
		797, -- 291
		332, -- 291
		1, -- 291
		C_SEAM, -- 291
		0.9 -- 291
	) -- 291
	block( -- 292
		panelRoot, -- 292
		792, -- 292
		690, -- 292
		1, -- 292
		108, -- 292
		C_SEAM, -- 292
		0.9 -- 292
	) -- 292
	block( -- 293
		panelRoot, -- 293
		1123, -- 293
		690, -- 293
		1, -- 293
		108, -- 293
		C_SEAM, -- 293
		0.9 -- 293
	) -- 293
	label( -- 294
		panelRoot, -- 294
		FONT_R, -- 294
		10.5, -- 294
		Color(36, 73, 70, 107), -- 294
		806, -- 294
		712, -- 294
		0, -- 294
		2 -- 294
	).text = "王 梓" -- 294
	block( -- 295
		panelRoot, -- 295
		806, -- 295
		719, -- 295
		42, -- 295
		1, -- 295
		C_SEAM, -- 295
		0.55 -- 295
	) -- 295
	label( -- 301
		layer, -- 301
		FONT_B, -- 301
		26, -- 301
		C_DEEP, -- 301
		24, -- 301
		48, -- 301
		0, -- 301
		2.5 -- 301
	).text = "叁 · 引流" -- 301
	label( -- 302
		layer, -- 302
		FONT_R, -- 302
		16, -- 302
		Color(36, 73, 70, 184), -- 302
		150, -- 302
		47, -- 302
		0, -- 302
		1 -- 302
	).text = "八块田 · 每块三趟" -- 302
	label( -- 303
		layer, -- 303
		FONT_R, -- 303
		14, -- 303
		Color(36, 73, 70, 117), -- 303
		508, -- 303
		47, -- 303
		0, -- 303
		0 -- 303
	).text = "田" -- 303
	label( -- 304
		layer, -- 304
		FONT_R, -- 304
		14, -- 304
		Color(36, 73, 70, 117), -- 304
		1048, -- 304
		47, -- 304
		0, -- 304
		0 -- 304
	).text = "水量" -- 304
	local pourLb = label( -- 306
		layer, -- 306
		FONT_R, -- 306
		16, -- 306
		Color(36, 73, 70, 178), -- 306
		772, -- 306
		47, -- 306
		0, -- 306
		0.4 -- 306
	) -- 306
	local needLb = {} -- 309
	do -- 309
		local i = 0 -- 310
		while i < 8 do -- 310
			needLb[#needLb + 1] = label( -- 311
				layer, -- 311
				FONT_R, -- 311
				16, -- 311
				C_TEAL, -- 311
				0, -- 311
				0, -- 311
				1, -- 311
				0.5 -- 311
			) -- 311
			i = i + 1 -- 310
		end -- 310
	end -- 310
	local secLb = label( -- 313
		layer, -- 313
		FONT_B, -- 313
		14, -- 313
		C_DEEP, -- 313
		0, -- 313
		0, -- 313
		1, -- 313
		0.3 -- 313
	) -- 313
	local ABT_X = 940 -- 318
	local ABT_Y = 574 -- 318
	local ABT_W = 250 -- 318
	local ABT_H = 44 -- 318
	local ABT_BX = ABT_X + ABT_W - 92 -- 319
	local ABT_BY = ABT_Y + 7 -- 319
	local ABT_BW = 84 -- 319
	local ABT_BH = 30 -- 319
	local autoRoot = Node() -- 321
	autoRoot.size = Size(W, H) -- 322
	autoRoot.anchor = Vec2(0, 0) -- 323
	autoRoot.position = Vec2(0, 0) -- 324
	autoRoot.visible = false -- 325
	autoRoot:addTo(layer) -- 326
	block( -- 328
		autoRoot, -- 328
		ABT_X + 5, -- 328
		ABT_Y + 5, -- 328
		ABT_W, -- 328
		ABT_H, -- 328
		C_DEEP, -- 328
		0.9 -- 328
	) -- 328
	block( -- 329
		autoRoot, -- 329
		ABT_X, -- 329
		ABT_Y, -- 329
		ABT_W, -- 329
		ABT_H, -- 329
		C_PAPER2 -- 329
	) -- 329
	block( -- 330
		autoRoot, -- 330
		ABT_X, -- 330
		ABT_Y, -- 330
		ABT_W, -- 330
		1.2, -- 330
		C_DEEP -- 330
	) -- 330
	block( -- 331
		autoRoot, -- 331
		ABT_X, -- 331
		ABT_Y + ABT_H - 1.2, -- 331
		ABT_W, -- 331
		1.2, -- 331
		C_DEEP -- 331
	) -- 331
	block( -- 332
		autoRoot, -- 332
		ABT_X, -- 332
		ABT_Y, -- 332
		1.2, -- 332
		ABT_H, -- 332
		C_DEEP -- 332
	) -- 332
	block( -- 333
		autoRoot, -- 333
		ABT_X + ABT_W - 1.2, -- 333
		ABT_Y, -- 333
		1.2, -- 333
		ABT_H, -- 333
		C_DEEP -- 333
	) -- 333
	block( -- 334
		autoRoot, -- 334
		ABT_X + 3, -- 334
		ABT_Y + 3, -- 334
		6, -- 334
		ABT_H - 6, -- 334
		C_VERM -- 334
	) -- 334
	local abtFace = block( -- 335
		autoRoot, -- 335
		ABT_BX, -- 335
		ABT_BY, -- 335
		ABT_BW, -- 335
		ABT_BH, -- 335
		C_VERM -- 335
	) -- 335
	block( -- 336
		autoRoot, -- 336
		ABT_BX, -- 336
		ABT_BY, -- 336
		ABT_BW, -- 336
		1.8, -- 336
		C_DEEP -- 336
	) -- 336
	block( -- 337
		autoRoot, -- 337
		ABT_BX, -- 337
		ABT_BY + ABT_BH - 1.8, -- 337
		ABT_BW, -- 337
		1.8, -- 337
		C_DEEP -- 337
	) -- 337
	block( -- 338
		autoRoot, -- 338
		ABT_BX, -- 338
		ABT_BY, -- 338
		1.8, -- 338
		ABT_BH, -- 338
		C_DEEP -- 338
	) -- 338
	block( -- 339
		autoRoot, -- 339
		ABT_BX + ABT_BW - 1.8, -- 339
		ABT_BY, -- 339
		1.8, -- 339
		ABT_BH, -- 339
		C_DEEP -- 339
	) -- 339
	label( -- 340
		autoRoot, -- 340
		FONT_B, -- 340
		22, -- 340
		C_DEEP, -- 340
		ABT_X + 22, -- 340
		ABT_Y + 30, -- 340
		0, -- 340
		2 -- 340
	).text = "王梓在操作" -- 340
	label( -- 341
		autoRoot, -- 341
		FONT_B, -- 341
		19, -- 341
		C_PAPER2, -- 341
		ABT_BX + ABT_BW / 2, -- 341
		ABT_BY + 22, -- 341
		0.5, -- 341
		2 -- 341
	).text = "让我来" -- 341
	local hintLb = label( -- 342
		layer, -- 342
		FONT_R, -- 342
		13, -- 342
		Color(36, 73, 70, 230), -- 342
		810, -- 342
		748, -- 342
		0, -- 342
		0.4 -- 342
	) -- 342
	local clockLb = label( -- 343
		layer, -- 343
		FONT_B, -- 343
		14, -- 343
		C_INK, -- 343
		1108, -- 343
		712, -- 343
		1, -- 343
		1 -- 343
	) -- 343
	local pauseLb1 = label( -- 345
		layer, -- 345
		FONT_B, -- 345
		44, -- 345
		C_DEEP, -- 345
		640, -- 345
		396, -- 345
		0.5, -- 345
		8 -- 345
	) -- 345
	pauseLb1.text = "" -- 346
	local pauseLb2 = label( -- 347
		layer, -- 347
		FONT_R, -- 347
		18, -- 347
		Color(36, 73, 70, 153), -- 347
		640, -- 347
		440, -- 347
		0.5, -- 347
		1 -- 347
	) -- 347
	pauseLb2.text = "" -- 348
	local fields = {} -- 351
	local water = {} -- 352
	local dir = "d" -- 353
	local pendingQ = {} -- 354
	local len = LEN_0 -- 355
	local ditches = {} -- 356
	local ditchT = 0 -- 357
	local speed = SPD_0 -- 358
	local stuck = false -- 359
	local stun = 0 -- 360
	local acc = 0 -- 361
	local startDelay = START_DELAY -- 362
	local poured = 0 -- 363
	local done = 0 -- 364
	local t = 0 -- 365
	local hint = "" -- 366
	local hintT = 0 -- 367
	local flash = 0 -- 368
	local flashAt = nil -- 369
	local phase = "intro" -- 370
	local finished = false -- 371
	local paused = false -- 372
	local ptrX = -999 -- 373
	local ptrY = -999 -- 373
	local rx = 0 -- 374
	local ry = 0 -- 374
	local rInit = false -- 374
	local autoOn = opts.auto == true -- 375
	local wantBegin = false -- 376
	local wantRestart = false -- 377
	local overT = 0 -- 378
	local deadIdx = -1 -- 379
	local wantFinish = false -- 380
	local function reset() -- 383
		fields = __TS__ArrayMap( -- 384
			FIELD_DEF, -- 384
			function(____, f) return { -- 384
				cn = f.cn, -- 385
				c0 = f.c0, -- 385
				r0 = f.r0, -- 385
				c1 = f.c1, -- 385
				r1 = f.r1, -- 385
				lv = 0, -- 386
				timer = NEVER_GRACE, -- 386
				everWatered = false, -- 386
				refuseT = 0 -- 386
			} end -- 386
		) -- 386
		water = {{c = 14, r = 0}} -- 389
		while #water < len do -- 389
			water[#water + 1] = {c = 14, r = -1} -- 390
		end -- 390
		ditches = {} -- 391
		ditchT = 0 -- 392
		rInit = false -- 393
		dir = "d" -- 394
		pendingQ = {} -- 395
		len = LEN_0 -- 396
		speed = SPD_0 -- 397
		stuck = false -- 398
		stun = 0 -- 399
		acc = 0 -- 400
		startDelay = START_DELAY -- 401
		poured = 0 -- 402
		done = 0 -- 403
		t = 0 -- 404
		hint = "把水引进田口。撞岸会断尾。" -- 405
		hintT = 3.2 -- 406
		flash = 0 -- 407
		flashAt = nil -- 408
		phase = "play" -- 409
		paused = false -- 410
		finished = false -- 411
		spawnDitch() -- 412
		overT = 0 -- 413
		deadIdx = -1 -- 414
	end -- 383
	local function say(s, dur) -- 417
		hint = s -- 417
		hintT = dur -- 417
	end -- 417
	spawnDitch = function() -- 422
		if len >= LEN_MAX then -- 422
			return -- 423
		end -- 423
		if #ditches >= DITCH_MAX then -- 423
			return -- 424
		end -- 424
		local pool = {} -- 425
		for ____, r in ipairs(DITCH_ROWS) do -- 426
			do -- 426
				local c = 1 -- 427
				while c < COLS - 1 do -- 427
					do -- 427
						if not isCh(c, r) then -- 427
							goto __continue37 -- 428
						end -- 428
						if gateAt(c, r) ~= nil then -- 428
							goto __continue37 -- 429
						end -- 429
						if __TS__ArraySome( -- 429
							water, -- 430
							function(____, w) return w.c == c and w.r == r end -- 430
						) then -- 430
							goto __continue37 -- 430
						end -- 430
						if __TS__ArraySome( -- 430
							ditches, -- 431
							function(____, d) return d.c == c and d.r == r end -- 431
						) then -- 431
							goto __continue37 -- 431
						end -- 431
						pool[#pool + 1] = {c = c, r = r} -- 432
					end -- 432
					::__continue37:: -- 432
					c = c + 1 -- 427
				end -- 427
			end -- 427
		end -- 427
		if #pool == 0 then -- 427
			return -- 435
		end -- 435
		ditches[#ditches + 1] = pool[math.floor(math.random() * #pool) + 1] -- 436
	end -- 422
	local function clearDitches() -- 439
		ditches = {} -- 439
		ditchT = 0 -- 439
	end -- 439
	local function ditchTick(dt) -- 441
		if len >= LEN_MAX then -- 441
			if #ditches > 0 then -- 441
				clearDitches() -- 442
			end -- 442
			return -- 442
		end -- 442
		if #ditches >= DITCH_MAX then -- 442
			return -- 443
		end -- 443
		if #ditches == 0 then -- 443
			spawnDitch() -- 445
			ditchT = 0 -- 445
			return -- 445
		end -- 445
		ditchT = ditchT + dt -- 446
		while ditchT >= DITCH_T do -- 446
			ditchT = ditchT - DITCH_T -- 447
			spawnDitch() -- 447
		end -- 447
	end -- 441
	local function eatDitch(c, r) -- 450
		local idx = -1 -- 451
		do -- 451
			local i = 0 -- 452
			while i < #ditches do -- 452
				if ditches[i + 1].c == c and ditches[i + 1].r == r then -- 452
					idx = i -- 453
					break -- 453
				end -- 453
				i = i + 1 -- 452
			end -- 452
		end -- 452
		if idx < 0 then -- 452
			return -- 455
		end -- 455
		__TS__ArraySplice(ditches, idx, 1) -- 456
		ditchT = 0 -- 457
		if len < LEN_MAX then -- 457
			len = math.min(LEN_MAX, len + 1) -- 459
			say( -- 460
				((("捡到一股水，多带一格（" .. tostring(len)) .. " / ") .. tostring(LEN_MAX)) .. "）", -- 460
				2 -- 460
			) -- 460
			if len >= LEN_MAX then -- 460
				clearDitches() -- 461
			end -- 461
		end -- 461
	end -- 450
	local function pourInto(f) -- 465
		if f.lv >= NEED then -- 465
			return -- 466
		end -- 466
		f.lv = f.lv + 1 -- 467
		f.everWatered = true -- 468
		poured = poured + 1 -- 469
		Audio:play("Audio/sfx3_water.wav") -- 470
		Audio:play(f.lv >= 3 and "Audio/sfx3_up3.wav" or (f.lv == 2 and "Audio/sfx3_up2.wav" or "Audio/sfx3_up1.wav")) -- 471
		if f.lv >= NEED then -- 471
			f.timer = math.huge -- 473
			done = done + 1 -- 474
			speed = math.min(SPD_MAX, SPD_0 + done * SPD_STEP) -- 475
			say(f.cn .. " 熟了。", 2) -- 476
			if done >= #FIELD_DEF then -- 476
				phase = "win" -- 477
				overT = 0 -- 477
			end -- 477
		else -- 477
			f.timer = WIN_KEEP -- 479
			say( -- 480
				((((f.cn .. " 吃到一趟（") .. tostring(f.lv)) .. " / 3），下次要 ") .. tostring(NEED_LEN[f.lv + 1])) .. " 格", -- 480
				1.8 -- 481
			) -- 481
		end -- 481
	end -- 465
	local function refuse(f) -- 485
		if f.refuseT > 0 then -- 485
			return -- 486
		end -- 486
		f.refuseT = 0.9 -- 487
		Audio:play("Audio/sfx3_dry.wav") -- 488
		say( -- 489
			((((("水不够。" .. f.cn) .. " 要 ") .. tostring(NEED_LEN[f.lv + 1])) .. " 格，你只有 ") .. tostring(len)) .. " 格。", -- 489
			2.2 -- 489
		) -- 489
	end -- 485
	local function breach(h) -- 492
		stuck = true -- 493
		flash = 0.45 -- 494
		flashAt = h -- 495
		Audio:play("Audio/sfx3_dry.wav") -- 496
		if len <= 1 then -- 496
			stun = STUN -- 498
			say("水见底了，卡住了半拍。", 2.2) -- 499
		else -- 499
			len = math.max(1, len - CUT) -- 501
			while #water > len do -- 501
				table.remove(water) -- 502
			end -- 502
			say( -- 503
				((("水头撞岸了，断掉两格（" .. tostring(len)) .. " / ") .. tostring(LEN_MAX)) .. "）", -- 503
				2.2 -- 503
			) -- 503
		end -- 503
	end -- 492
	local function enqueue(d) -- 511
		if d == OPP[dir] then -- 511
			return -- 512
		end -- 512
		local last = #pendingQ > 0 and pendingQ[#pendingQ] or dir -- 513
		if d == last then -- 513
			return -- 514
		end -- 514
		if #pendingQ >= 2 then -- 514
			table.remove(pendingQ, 1) -- 515
		end -- 515
		pendingQ[#pendingQ + 1] = d -- 516
	end -- 511
	local function step() -- 519
		if autoOn then -- 519
			local ad = autoDir() -- 521
			if ad ~= nil then -- 521
				enqueue(ad) -- 522
			end -- 522
		end -- 522
		if #pendingQ > 0 then -- 522
			local d = table.remove(pendingQ, 1) -- 526
			if d ~= OPP[dir] then -- 526
				dir = d -- 527
			end -- 527
		end -- 527
		local h = water[1] -- 530
		local v = DIRV[dir] -- 531
		local nc = h.c + v.c -- 532
		local nr = h.r + v.r -- 532
		if not isCh(nc, nr) then -- 532
			breach(h) -- 534
			return -- 534
		end -- 534
		__TS__ArrayUnshift(water, {c = nc, r = nr}) -- 536
		while #water > len do -- 536
			table.remove(water) -- 537
		end -- 537
		eatDitch(nc, nr) -- 538
		local hit = {} -- 541
		for ____, s in ipairs(water) do -- 542
			do -- 542
				local g = gateAt(s.c, s.r) -- 543
				if g == nil or __TS__ArrayIndexOf(hit, g.f) >= 0 then -- 543
					goto __continue82 -- 544
				end -- 544
				local f = fields[g.f + 1] -- 545
				if f == nil or f.lv >= NEED then -- 545
					goto __continue82 -- 546
				end -- 546
				hit[#hit + 1] = g.f -- 547
				if len < RESET_LEN[f.lv + 1] then -- 547
					refuse(f) -- 548
					goto __continue82 -- 548
				end -- 548
				if len < NEED_LEN[f.lv + 1] then -- 548
					f.timer = WIN_KEEP -- 550
					say( -- 551
						((((f.cn .. " 续了一趟（") .. tostring(len)) .. " 格），升档要 ") .. tostring(NEED_LEN[f.lv + 1])) .. " 格", -- 551
						1.8 -- 552
					) -- 552
					goto __continue82 -- 553
				end -- 553
				pourInto(f) -- 555
				if phase ~= "play" then -- 555
					return -- 556
				end -- 556
			end -- 556
			::__continue82:: -- 556
		end -- 556
	end -- 519
	autoDir = function() -- 564
		local h = water[1] -- 565
		local function key(c, r) -- 566
			return (tostring(c) .. ",") .. tostring(r) -- 566
		end -- 566
		local dist = __TS__New(Map) -- 567
		local first = __TS__New(Map) -- 568
		local qc = {h.c} -- 569
		local qr = {h.r} -- 570
		dist:set( -- 571
			key(h.c, h.r), -- 571
			0 -- 571
		) -- 571
		do -- 571
			local qi = 0 -- 572
			while qi < #qc do -- 572
				local c = qc[qi + 1] -- 573
				local r = qr[qi + 1] -- 573
				local dirs = {"u", "d", "l", "r"} -- 574
				for ____, k in ipairs(dirs) do -- 575
					do -- 575
						if c == h.c and r == h.r and k == OPP[dir] then -- 575
							goto __continue93 -- 576
						end -- 576
						local v = DIRV[k] -- 577
						local nc = c + v.c -- 578
						local nr = r + v.r -- 578
						if not isCh(nc, nr) then -- 578
							goto __continue93 -- 579
						end -- 579
						local kk = key(nc, nr) -- 580
						if dist:has(kk) then -- 580
							goto __continue93 -- 581
						end -- 581
						dist:set( -- 582
							kk, -- 582
							dist:get(key(c, r)) + 1 -- 582
						) -- 582
						first:set( -- 583
							kk, -- 583
							dist:get(key(c, r)) == 0 and k or first:get(key(c, r)) -- 583
						) -- 583
						qc[#qc + 1] = nc -- 584
						qr[#qr + 1] = nr -- 585
					end -- 585
					::__continue93:: -- 585
				end -- 585
				qi = qi + 1 -- 572
			end -- 572
		end -- 572
		local best = nil -- 590
		local bestScore = -1000000000 -- 591
		for ____, f in ipairs(fields) do -- 592
			do -- 592
				if f.lv >= NEED then -- 592
					goto __continue98 -- 593
				end -- 593
				if len < NEED_LEN[f.lv + 1] then -- 593
					goto __continue98 -- 594
				end -- 594
				for ____, g in ipairs(GATES) do -- 595
					do -- 595
						if g.f ~= __TS__ArrayIndexOf(fields, f) then -- 595
							goto __continue101 -- 596
						end -- 596
						local kk = key(g.c, g.r) -- 597
						if not dist:has(kk) then -- 597
							goto __continue101 -- 598
						end -- 598
						local d = dist:get(kk) -- 599
						if d == 0 then -- 599
							goto __continue101 -- 600
						end -- 600
						local tm = f.timer == math.huge and NEVER_GRACE or f.timer -- 601
						local score = NEVER_GRACE - tm - d * 1.6 -- 602
						if score > bestScore then -- 602
							bestScore = score -- 603
							best = first:get(kk) -- 603
						end -- 603
					end -- 603
					::__continue101:: -- 603
				end -- 603
			end -- 603
			::__continue98:: -- 603
		end -- 603
		if best ~= nil then -- 603
			return best -- 606
		end -- 606
		if len < LEN_MAX and #ditches > 0 then -- 606
			local bd = 1000000000 -- 610
			local bk = nil -- 611
			for ____, d in ipairs(ditches) do -- 612
				do -- 612
					local kk = key(d.c, d.r) -- 613
					if not dist:has(kk) then -- 613
						goto __continue110 -- 614
					end -- 614
					local dd = dist:get(kk) -- 615
					if dd < bd then -- 615
						bd = dd -- 616
						bk = first:get(kk) -- 616
					end -- 616
				end -- 616
				::__continue110:: -- 616
			end -- 616
			if bk ~= nil and bd > 0 then -- 616
				return bk -- 618
			end -- 618
		end -- 618
		local v = DIRV[dir] -- 622
		if isCh(h.c + v.c, h.r + v.r) then -- 622
			return dir -- 623
		end -- 623
		for ____, k in ipairs({"u", "d", "l", "r"}) do -- 624
			do -- 624
				if k == OPP[dir] then -- 624
					goto __continue116 -- 625
				end -- 625
				local w = DIRV[k] -- 626
				if isCh(h.c + w.c, h.r + w.r) then -- 626
					return k -- 627
				end -- 627
			end -- 627
			::__continue116:: -- 627
		end -- 627
		return nil -- 629
	end -- 564
	local function press(d) -- 632
		if phase == "intro" then -- 632
			wantBegin = true -- 633
			return -- 633
		end -- 633
		if phase ~= "play" or paused then -- 633
			return -- 634
		end -- 634
		if stuck then -- 634
			if stun > 0 then -- 634
				enqueue(d) -- 637
				return -- 637
			end -- 637
			local h = water[1] -- 638
			local v = DIRV[d] -- 638
			if isCh(h.c + v.c, h.r + v.r) and d ~= OPP[dir] then -- 638
				dir = d -- 640
				stuck = false -- 640
				acc = 0 -- 640
				stun = 0 -- 640
				pendingQ = {} -- 640
			end -- 640
			return -- 642
		end -- 642
		enqueue(d) -- 644
	end -- 632
	local function tick(dt) -- 648
		if phase == "win" or phase == "lose" then -- 648
			overT = overT + dt -- 649
			return -- 649
		end -- 649
		if phase ~= "play" then -- 649
			return -- 650
		end -- 650
		t = t + dt -- 651
		if hintT > 0 then -- 651
			hintT = hintT - dt -- 652
		end -- 652
		if flash > 0 then -- 652
			flash = flash - dt -- 653
		end -- 653
		for ____, f in ipairs(fields) do -- 654
			if f.refuseT > 0 then -- 654
				f.refuseT = f.refuseT - dt -- 654
			end -- 654
		end -- 654
		if startDelay > 0 then -- 654
			startDelay = startDelay - dt -- 656
			return -- 656
		end -- 656
		ditchTick(dt) -- 658
		if stun > 0 then -- 658
			stun = stun - dt -- 661
		else -- 661
			acc = acc + dt -- 663
			local per = 1 / speed -- 664
			while acc >= per do -- 664
				acc = acc - per -- 666
				step() -- 667
				if phase ~= "play" then -- 667
					break -- 668
				end -- 668
			end -- 668
		end -- 668
		do -- 668
			local i = 0 -- 673
			while i < #fields do -- 673
				do -- 673
					local f = fields[i + 1] -- 674
					if f.lv >= NEED then -- 674
						goto __continue140 -- 675
					end -- 675
					f.timer = f.timer - dt -- 676
					if f.timer <= 0 then -- 676
						if f.lv == 0 then -- 676
							phase = "lose" -- 678
							overT = 0 -- 678
							deadIdx = i -- 678
							return -- 678
						end -- 678
						f.lv = f.lv - 1 -- 679
						poured = math.max(0, poured - 1) -- 682
						f.timer = f.lv == 0 and DRY_GRACE or WIN_KEEP -- 683
					end -- 683
				end -- 683
				::__continue140:: -- 683
				i = i + 1 -- 673
			end -- 673
		end -- 673
	end -- 648
	local function cw(c) -- 689
		return OX + c * G -- 689
	end -- 689
	local function ch(r) -- 690
		return OY + r * G -- 690
	end -- 690
	local function smoothHead(dt) -- 694
		local h0 = water[1] -- 695
		if h0 == nil then -- 695
			return -- 696
		end -- 696
		local tx = OX + h0.c * G -- 697
		local ty = OY + h0.r * G -- 698
		if not rInit or math.abs(rx - tx) > G * 3 or math.abs(ry - ty) > G * 3 then -- 698
			rx = tx -- 701
			ry = ty -- 701
			rInit = true -- 701
			return -- 702
		end -- 702
		local k = math.min(1, dt * 16) -- 704
		rx = rx + (tx - rx) * k -- 705
		ry = ry + (ty - ry) * k -- 706
	end -- 694
	local function draw() -- 709
		dn:clear() -- 710
		for ____, f in ipairs(fields) do -- 713
			do -- 713
				if f.lv <= 0 then -- 713
					goto __continue150 -- 714
				end -- 714
				local x = cw(f.c0) -- 715
				local y = ch(f.r0) -- 715
				local w = (f.c1 - f.c0 + 1) * G -- 716
				local h = (f.r1 - f.r0 + 1) * G -- 716
				local col = f.lv >= NEED and C_LV3 or (f.lv == 2 and C_LV2 or C_LV1) -- 717
				dn:drawRect( -- 718
					Rect(x, H - y - h, w, h), -- 718
					col, -- 718
					0 -- 718
				) -- 718
			end -- 718
			::__continue150:: -- 718
		end -- 718
		for ____, f in ipairs(fields) do -- 723
			do -- 723
				if f.lv <= 0 then -- 723
					goto __continue153 -- 724
				end -- 724
				local x = cw(f.c0) -- 725
				local y = ch(f.r0) -- 725
				local w = (f.c1 - f.c0 + 1) * G -- 726
				local h = (f.r1 - f.r0 + 1) * G -- 726
				if f.lv == 1 then -- 726
					do -- 726
						local r = 1 -- 728
						while r <= 3 do -- 728
							local ly = y + h * r / 4 -- 729
							dn:drawSegment( -- 730
								Vec2(x + 6, H - ly), -- 730
								Vec2(x + w - 6, H - ly), -- 730
								1.2, -- 730
								Color(58, 92, 88, 46) -- 730
							) -- 730
							r = r + 1 -- 728
						end -- 728
					end -- 728
					do -- 728
						local c = 1 -- 732
						while c <= 4 do -- 732
							local lx = x + w * c / 5 -- 733
							local ly = y + h * (c % 2 == 0 and 0.34 or 0.66) -- 734
							dn:drawSegment( -- 735
								Vec2(lx, H - (ly + 5)), -- 735
								Vec2(lx - 9, H - (ly - 3)), -- 735
								1.6, -- 735
								Color(58, 92, 88, 38) -- 735
							) -- 735
							c = c + 1 -- 732
						end -- 732
					end -- 732
				else -- 732
					local rows = 4 -- 738
					local step = f.lv >= NEED and 14 or 18 -- 739
					local col = f.lv >= NEED and Color(126, 112, 56, 104) or Color(52, 86, 74, 92) -- 740
					local tall = f.lv >= NEED and 5 or 4 -- 741
					do -- 741
						local r = 0 -- 742
						while r < rows do -- 742
							local ly = y + h * (r + 0.5) / rows -- 743
							do -- 743
								local lx = x + 8 -- 744
								while lx < x + w - 8 do -- 744
									dn:drawSegment( -- 745
										Vec2(lx, H - (ly + tall)), -- 745
										Vec2(lx, H - (ly - tall)), -- 745
										1.5, -- 745
										col -- 745
									) -- 745
									lx = lx + step -- 744
								end -- 744
							end -- 744
							r = r + 1 -- 742
						end -- 742
					end -- 742
				end -- 742
			end -- 742
			::__continue153:: -- 742
		end -- 742
		for ____, f in ipairs(fields) do -- 753
			do -- 753
				if f.lv >= NEED then -- 753
					goto __continue166 -- 754
				end -- 754
				local x = cw(f.c0) -- 755
				local y = ch(f.r0) -- 755
				local w = (f.c1 - f.c0 + 1) * G -- 756
				local h = (f.r1 - f.r0 + 1) * G -- 756
				local base = f.lv == 2 and C_LV2 or C_LV1 -- 757
				if f.lv > 0 then -- 757
					local remain = math.min( -- 759
						1, -- 759
						math.max(0, f.timer / WIN_KEEP) -- 759
					) -- 759
					if remain >= 0.5 then -- 759
						goto __continue166 -- 760
					end -- 760
					local t2 = math.max(2, (0.5 - remain) / 0.5 * 9) -- 761
					local dry = mixColor(base, C_GOLD, 0.5) -- 762
					dn:drawRect( -- 763
						Rect(x, H - y - t2, w, t2), -- 763
						dry, -- 763
						0 -- 763
					) -- 763
					dn:drawRect( -- 764
						Rect(x, H - y - h, w, t2), -- 764
						dry, -- 764
						0 -- 764
					) -- 764
					dn:drawRect( -- 765
						Rect(x, H - y - h, t2, h), -- 765
						dry, -- 765
						0 -- 765
					) -- 765
					dn:drawRect( -- 766
						Rect(x + w - t2, H - y - h, t2, h), -- 766
						dry, -- 766
						0 -- 766
					) -- 766
					local t3 = t2 * 0.52 -- 767
					local deep2 = mixColor( -- 768
						mixColor(base, C_SAND, 0.7), -- 768
						C_GOLD, -- 768
						0.3 -- 768
					) -- 768
					dn:drawRect( -- 769
						Rect(x, H - y - t3, w, t3), -- 769
						deep2, -- 769
						0 -- 769
					) -- 769
					dn:drawRect( -- 770
						Rect(x, H - y - h, w, t3), -- 770
						deep2, -- 770
						0 -- 770
					) -- 770
					dn:drawRect( -- 771
						Rect(x, H - y - h, t3, h), -- 771
						deep2, -- 771
						0 -- 771
					) -- 771
					dn:drawRect( -- 772
						Rect(x + w - t3, H - y - h, t3, h), -- 772
						deep2, -- 772
						0 -- 772
					) -- 772
					if remain < 0.32 then -- 772
						dn:drawRect( -- 774
							Rect(x + 2.5, H - y - h + 2.5, w - 5, h - 5), -- 774
							Color(0, 0, 0, 0), -- 774
							1.6, -- 774
							Color(C_GOLD.r, C_GOLD.g, C_GOLD.b, 242) -- 775
						) -- 775
					end -- 775
				elseif f.everWatered then -- 775
					local remain = math.min( -- 778
						1, -- 778
						math.max(0, f.timer / DRY_GRACE) -- 778
					) -- 778
					local tint = mixColor(C_SAND, C_GOLD, 0.55) -- 779
					dn:drawRect( -- 780
						Rect(x, H - y - h, w, h), -- 780
						Color( -- 780
							tint.r, -- 780
							tint.g, -- 780
							tint.b, -- 780
							math.floor(255 * (0.1 + 0.26 * (1 - remain)) + 0.5) -- 780
						), -- 780
						0 -- 780
					) -- 780
					if remain < 0.5 then -- 780
						dn:drawRect( -- 782
							Rect(x + 2.5, H - y - h + 2.5, w - 5, h - 5), -- 782
							Color(0, 0, 0, 0), -- 782
							1.8, -- 782
							Color(C_GOLD.r, C_GOLD.g, C_GOLD.b, 242) -- 783
						) -- 783
					end -- 783
				end -- 783
			end -- 783
			::__continue166:: -- 783
		end -- 783
		local urgent = -1 -- 793
		secLb.text = "" -- 794
		do -- 794
			local i = 0 -- 795
			while i < #fields do -- 795
				do -- 795
					local f = fields[i + 1] -- 796
					if f.lv >= NEED then -- 796
						goto __continue175 -- 797
					end -- 797
					if urgent < 0 or f.timer < fields[urgent + 1].timer then -- 797
						urgent = i -- 798
					end -- 798
				end -- 798
				::__continue175:: -- 798
				i = i + 1 -- 795
			end -- 795
		end -- 795
		do -- 795
			local i = 0 -- 800
			while i < #fields do -- 800
				do -- 800
					local f = fields[i + 1] -- 801
					local x = cw(f.c0) -- 802
					local y = ch(f.r0) -- 802
					local w = (f.c1 - f.c0 + 1) * G -- 803
					local h = (f.r1 - f.r0 + 1) * G -- 803
					if f.lv >= NEED then -- 803
						needLb[i + 1].text = "" -- 804
						goto __continue179 -- 804
					end -- 804
					local span = f.lv > 0 and WIN_KEEP or (f.everWatered and DRY_GRACE or NEVER_GRACE) -- 806
					local remain = math.min( -- 807
						1, -- 807
						math.max(0, f.timer / span) -- 807
					) -- 807
					local dryBack = f.lv == 0 and f.everWatered -- 808
					local never = f.lv == 0 and not f.everWatered -- 809
					local bx = x + 10 -- 811
					local by = y + 13 -- 811
					local bw = w - 20 -- 811
					local bh = 7 -- 811
					dn:drawRect( -- 812
						Rect(bx, H - by - bh, bw, bh), -- 812
						Color(23, 51, 48, never and 61 or 112), -- 812
						0 -- 812
					) -- 812
					local col = never and mixColor(C_PAPER, C_DEEP, 0.44) or (dryBack and mixColor(C_SAND, C_GOLD, 0.55) or mixColor( -- 813
						Color(243, 234, 211, 255), -- 815
						C_SAND, -- 815
						0.28 -- 815
					)) -- 815
					if remain < 0.3 then -- 815
						col = C_GOLD -- 816
					end -- 816
					dn:drawRect( -- 817
						Rect( -- 817
							bx + 1, -- 817
							H - by - bh + 1, -- 817
							math.max(0, (bw - 2) * remain), -- 817
							bh - 2 -- 817
						), -- 817
						col, -- 817
						0 -- 817
					) -- 817
					do -- 817
						local sx = bx + 22 -- 818
						while sx < bx + bw - 1 do -- 818
							dn:drawRect( -- 819
								Rect(sx, H - by - bh + 1.5, 1, bh - 3), -- 819
								Color(23, 51, 48, 38), -- 819
								0 -- 819
							) -- 819
							sx = sx + 22 -- 818
						end -- 818
					end -- 818
					dn:drawRect( -- 821
						Rect(bx + 0.5, H - by - bh + 0.5, bw - 1, bh - 1), -- 821
						Color(0, 0, 0, 0), -- 821
						1, -- 821
						Color(36, 73, 70, 87) -- 822
					) -- 822
					if i == urgent and remain < 0.55 then -- 822
						local tw = 34 -- 826
						local tx2 = math.max(bx + (bw - 2) * remain + 4, bx + bw - tw) -- 827
						local blink = remain < 0.16 and 0.4 + 0.6 * math.abs(math.sin(t * 5.5)) or 0.92 -- 828
						dn:drawRect( -- 829
							Rect(tx2, H - by - bh - 2 - 14, tw, 14), -- 829
							Color(243, 234, 211, 224), -- 829
							0 -- 829
						) -- 829
						secLb.text = tostring(math.ceil(f.timer)) .. "s" -- 830
						secLb.position = Vec2(tx2 + tw - 3, H - (by + bh + 2 + 13) + 14) -- 831
						secLb.color = Color( -- 832
							23, -- 832
							51, -- 832
							48, -- 832
							math.floor(255 * blink + 0.5) -- 832
						) -- 832
					end -- 832
					do -- 832
						local k = 0 -- 836
						while k < NEED do -- 836
							local px2 = x + 11 + k * 8 -- 837
							local py2 = y + 24 -- 837
							if k < f.lv then -- 837
								dn:drawRect( -- 839
									Rect(px2, H - py2 - 6, 6, 6), -- 839
									C_GOLD, -- 839
									1, -- 839
									Color(36, 73, 70, 56) -- 839
								) -- 839
							else -- 839
								dn:drawRect( -- 841
									Rect(px2, H - py2 - 6, 6, 6), -- 841
									Color(0, 0, 0, 0), -- 841
									1, -- 841
									Color(23, 51, 48, 87) -- 841
								) -- 841
							end -- 841
							k = k + 1 -- 836
						end -- 836
					end -- 836
					local n = NEED_LEN[f.lv + 1] -- 846
					local ok = len >= n -- 847
					needLb[i + 1].text = "需 " .. tostring(n) -- 848
					needLb[i + 1].color = ok and C_TEAL or Color(23, 51, 48, 140) -- 849
					needLb[i + 1].position = Vec2(x + w - 12, H - (y + h - 10) + 16) -- 850
				end -- 850
				::__continue179:: -- 850
				i = i + 1 -- 800
			end -- 800
		end -- 800
		for ____, g in ipairs(GATES) do -- 856
			do -- 856
				local f = fields[g.f + 1] -- 857
				if f == nil then -- 857
					goto __continue189 -- 858
				end -- 858
				local x = cw(g.c) -- 859
				local y = ch(g.r) -- 859
				local full = f.lv >= NEED -- 860
				local west = g.side == "w" -- 861
				local bx = west and x - 2 or x + G - 2 -- 864
				dn:drawRect( -- 865
					Rect(bx, H - y - G + 4, 4, G - 8), -- 865
					full and C_GOLD or C_DEEP, -- 865
					0 -- 865
				) -- 865
				dn:drawRect( -- 866
					Rect(bx, H - y - G + 4, 1, G - 8), -- 866
					Color(36, 73, 70, 128), -- 866
					0 -- 866
				) -- 866
				dn:drawRect( -- 867
					Rect(bx - 1, H - y - G + 3, 6, 2), -- 867
					Color(23, 51, 48, 128), -- 867
					0 -- 867
				) -- 867
				dn:drawRect( -- 868
					Rect(bx - 1, H - y - 5, 6, 2), -- 868
					Color(23, 51, 48, 128), -- 868
					0 -- 868
				) -- 868
				local okLen = len >= NEED_LEN[f.lv + 1] -- 871
				local fx = west and x - 13 or x + G + 1 -- 872
				local fy = y + G / 2 - 8 -- 873
				local fc = full and mixColor(C_GOLD, C_PAPER, 0.3) or (okLen and mixColor(C_TEAL, C_PAPER, 0.46) or Color(23, 51, 48, 148)) -- 874
				dn:drawRect( -- 877
					Rect(fx, H - fy - 16, 13, 16), -- 877
					fc, -- 877
					1, -- 877
					Color(36, 73, 70, 56) -- 877
				) -- 877
				if not full and not okLen then -- 877
					local a = f.refuseT > 0 and math.min( -- 879
						1, -- 879
						math.max(0, f.refuseT / 0.9) -- 879
					) or 0 -- 879
					dn:drawRect( -- 880
						Rect(fx + 2, H - fy - 9, 9, 2), -- 880
						Color( -- 881
							243, -- 881
							234, -- 881
							211, -- 881
							math.floor(255 * (a > 0 and 0.45 + 0.55 * a or 0.42) + 0.5) -- 881
						), -- 881
						0 -- 881
					) -- 881
				end -- 881
			end -- 881
			::__continue189:: -- 881
		end -- 881
		for ____, d in ipairs(ditches) do -- 886
			local x = cw(d.c) + 2 -- 887
			local y = ch(d.r) + 8 -- 887
			local w = G - 4 -- 888
			local h = 13 -- 888
			dn:drawRect( -- 889
				Rect(x, H - y - h, w, h), -- 889
				Color(23, 51, 48, 66), -- 889
				0 -- 889
			) -- 889
			dn:drawRect( -- 890
				Rect(x + 2, H - y - h + 2.5, w - 4, h - 5), -- 890
				Color(237, 227, 200, 77), -- 890
				0 -- 890
			) -- 890
			dn:drawRect( -- 891
				Rect(x + 5, H - y - h + 4.5, w - 12, 1.6), -- 891
				Color(237, 227, 200, 168), -- 891
				0 -- 891
			) -- 891
			dn:drawRect( -- 892
				Rect(x + 7, H - y - h + 7.5, w - 17, 1.4), -- 892
				Color(237, 227, 200, 140), -- 892
				0 -- 892
			) -- 892
			dn:drawRect( -- 893
				Rect(x, H - y - h, 2, h), -- 893
				Color(23, 51, 48, 92), -- 893
				0 -- 893
			) -- 893
			dn:drawRect( -- 894
				Rect(x + w - 2, H - y - h, 2, h), -- 894
				Color(23, 51, 48, 92), -- 894
				0 -- 894
			) -- 894
		end -- 894
		if #water >= 2 then -- 894
			do -- 894
				local i = #water - 1 -- 900
				while i >= 1 do -- 900
					do -- 900
						local a0 = water[i + 1] -- 901
						local a1 = water[i] -- 901
						if a0.r < 0 or a1.r < 0 then -- 901
							goto __continue197 -- 902
						end -- 902
						local t2 = #water <= 2 and 1 or (i - 1) / (#water - 1) -- 903
						local w = G * (0.62 - 0.46 * t2) -- 904
						local al = math.floor(255 * (0.92 - 0.42 * t2) + 0.5) -- 905
						local fromX = i == 1 and rInit and rx + G / 2 or cw(a1.c) + G / 2 -- 906
						local fromY = i == 1 and rInit and ry + G / 2 or ch(a1.r) + G / 2 -- 907
						dn:drawSegment( -- 908
							Vec2( -- 909
								cw(a0.c) + G / 2, -- 909
								H - (ch(a0.r) + G / 2) -- 909
							), -- 909
							Vec2(fromX, H - fromY), -- 910
							math.max(1.4, w / 2), -- 911
							Color(C_TEAL.r, C_TEAL.g, C_TEAL.b, al) -- 911
						) -- 911
					end -- 911
					::__continue197:: -- 911
					i = i - 1 -- 900
				end -- 900
			end -- 900
		end -- 900
		local hd = water[1] -- 918
		if hd ~= nil and hd.r >= 0 then -- 918
			local hx = (rInit and rx or cw(hd.c)) + G / 2 -- 920
			local hy = (rInit and ry or ch(hd.r)) + G / 2 -- 920
			local R = G * 0.4 -- 921
			dn:drawRect( -- 922
				Rect(hx - R, H - hy - R, R * 2, R * 2), -- 922
				C_DEEP, -- 922
				0 -- 922
			) -- 922
			dn:drawRect( -- 923
				Rect(hx - R * 0.55, H - hy - R * 0.3 - 4, 4, 4), -- 923
				Color(252, 247, 232, 217), -- 923
				0 -- 923
			) -- 923
			if len <= 1 then -- 923
				local ga = math.floor(255 * (0.35 + 0.45 * math.abs(math.sin(t * 6))) + 0.5) -- 927
				dn:drawRect( -- 928
					Rect(hx - R - 6, H - hy - R - 6, (R + 6) * 2, (R + 6) * 2), -- 928
					Color(0, 0, 0, 0), -- 929
					2.4, -- 929
					Color(C_GOLD.r, C_GOLD.g, C_GOLD.b, ga) -- 929
				) -- 929
			end -- 929
		end -- 929
		if flash > 0 and flashAt ~= nil then -- 929
			local a = math.floor(200 * (flash / 0.45) + 0.5) -- 935
			dn:drawRect( -- 936
				Rect( -- 937
					cw(flashAt.c) - 2, -- 937
					H - ch(flashAt.r) - G - 2, -- 937
					G + 4, -- 937
					G + 4 -- 937
				), -- 937
				Color(0, 0, 0, 0), -- 938
				2.4, -- 938
				Color(163, 59, 42, a) -- 938
			) -- 938
		end -- 938
		local sx = 1088 -- 943
		local sw = 20 -- 943
		local sg = 28 -- 943
		do -- 943
			local i = 0 -- 944
			while i < LEN_MAX do -- 944
				local x = sx + i * sg -- 945
				local y = 30 -- 945
				local hh = 15 -- 945
				local fill = i < len and (i < 2 and Color(56, 96, 90, 255) or C_TEAL) or Color(36, 73, 70, 16) -- 946
				dn:drawRect( -- 949
					Rect(x, H - y - hh, sw, hh), -- 949
					fill, -- 949
					1, -- 949
					Color(36, 73, 70, i < len and 77 or 51) -- 950
				) -- 950
				i = i + 1 -- 944
			end -- 944
		end -- 944
		dn:drawSegment( -- 952
			Vec2(sx + 2 * sg - 4, H - 14), -- 952
			Vec2(sx + 2 * sg - 4, H - 37), -- 952
			0.7, -- 952
			C_GOLD -- 952
		) -- 952
		if phase == "win" then -- 952
			do -- 952
				local i = 0 -- 956
				while i < #fields do -- 956
					do -- 956
						local k = math.min( -- 957
							1, -- 957
							math.max(0, (overT - i * 0.06) / 0.18) -- 957
						) -- 957
						if k <= 0 then -- 957
							goto __continue206 -- 958
						end -- 958
						local f = fields[i + 1] -- 959
						local x = cw(f.c0) -- 960
						local y = ch(f.r0) -- 960
						local w = (f.c1 - f.c0 + 1) * G -- 961
						local h = (f.r1 - f.r0 + 1) * G -- 961
						dn:drawRect( -- 962
							Rect(x, H - y - h, w, h), -- 962
							Color( -- 963
								252, -- 963
								247, -- 963
								232, -- 963
								math.floor(102 * (1 - k) + 0.5) -- 963
							), -- 963
							0 -- 963
						) -- 963
						dn:drawRect( -- 964
							Rect(x + 1.5, H - y - h + 1.5, w - 3, h - 3), -- 964
							Color(0, 0, 0, 0), -- 965
							3, -- 965
							Color( -- 965
								C_GOLD.r, -- 965
								C_GOLD.g, -- 965
								C_GOLD.b, -- 965
								math.floor(235 * k + 0.5) -- 965
							) -- 965
						) -- 965
					end -- 965
					::__continue206:: -- 965
					i = i + 1 -- 956
				end -- 956
			end -- 956
		end -- 956
		if phase == "lose" and deadIdx >= 0 then -- 956
			local f = fields[deadIdx + 1] -- 971
			local x = cw(f.c0) -- 972
			local y = ch(f.r0) -- 972
			local w = (f.c1 - f.c0 + 1) * G -- 973
			local h = (f.r1 - f.r0 + 1) * G -- 973
			local dry = mixColor(C_SEAM, C_GOLD, 0.45) -- 974
			dn:drawRect( -- 975
				Rect(x, H - y - h, w, h), -- 975
				Color(dry.r, dry.g, dry.b, 133), -- 975
				0 -- 975
			) -- 975
			dn:drawRect( -- 976
				Rect(x, H - y - h, w, h), -- 976
				Color(23, 51, 48, 26), -- 976
				0 -- 976
			) -- 976
			dn:drawRect( -- 977
				Rect(x + 1.5, H - y - h + 1.5, w - 3, h - 3), -- 977
				Color(0, 0, 0, 0), -- 978
				3, -- 978
				Color(23, 51, 48, 179) -- 978
			) -- 978
		end -- 978
		local px = 540 -- 982
		do -- 982
			local i = 0 -- 983
			while i < 8 do -- 983
				local f = fields[i + 1] -- 984
				local x = px + i * 26 -- 985
				local y = 30 -- 985
				local w = 19 -- 985
				local hh = 15 -- 985
				local col = f.lv > 0 and (f.lv >= NEED and C_LV3 or (f.lv == 2 and C_LV2 or C_LV1)) or C_EMPTY -- 986
				dn:drawRect( -- 987
					Rect(x, H - y - hh, w, hh), -- 987
					col, -- 987
					1, -- 987
					Color(36, 73, 70, f.lv >= 3 and 117 or 61) -- 988
				) -- 988
				if f.lv > 0 and f.lv < NEED and f.timer / WIN_KEEP < 0.34 then -- 988
					dn:drawRect( -- 991
						Rect(x + w - 5, H - y - hh, 4, 4), -- 991
						C_GOLD, -- 991
						0 -- 991
					) -- 991
				end -- 991
				i = i + 1 -- 983
			end -- 983
		end -- 983
		autoRoot.visible = autoOn and phase == "play" -- 995
		if autoOn then -- 995
			local over = ptrX >= ABT_X and ptrX <= ABT_X + ABT_W and ptrY >= ABT_Y and ptrY <= ABT_Y + ABT_H -- 997
			abtFace.color = over and C_DEEP or C_VERM -- 998
		end -- 998
		if paused then -- 998
			dn:drawRect( -- 1003
				Rect(0, 0, W, H), -- 1003
				Color(237, 227, 200, 140), -- 1003
				0 -- 1003
			) -- 1003
			pauseLb1.text = "暂 停" -- 1004
			pauseLb2.text = "按 Esc 继续" -- 1005
		else -- 1005
			pauseLb1.text = "" -- 1007
			pauseLb2.text = "" -- 1008
		end -- 1008
		pourLb.text = (("灌溉 " .. tostring(poured)) .. " / ") .. tostring(TOTAL_POUR) -- 1012
		hintLb.text = phase == "play" and hintT > 0 and hint or "" -- 1013
		hintLb.color = Color(36, 73, 70, phase == "play" and hintT > 0 and 255 or 0) -- 1014
		clockLb.text = phase == "play" and ("用时 " .. tostring(math.floor(t + 0.5))) .. " s" or "" -- 1017
	end -- 709
	local introRoot = Node() -- 1023
	introRoot.size = Size(W, H) -- 1024
	introRoot.anchor = Vec2(0, 0) -- 1025
	introRoot.position = Vec2(0, 0) -- 1026
	introRoot:addTo(layer) -- 1027
	local WASH_N = 16 -- 1031
	local WASH_X1 = 940 -- 1031
	local WASH_MID = WASH_X1 * 0.55 -- 1031
	do -- 1031
		local i = 0 -- 1032
		while i < WASH_N do -- 1032
			local x0 = WASH_X1 * i / WASH_N -- 1033
			local x1 = WASH_X1 * (i + 1) / WASH_N -- 1034
			local mid = (x0 + x1) / 2 -- 1035
			local a = mid <= WASH_MID and 0.98 - 0.04 * (mid / WASH_MID) or 0.94 * (1 - (mid - WASH_MID) / (WASH_X1 - WASH_MID)) -- 1036
			block( -- 1039
				introRoot, -- 1039
				x0, -- 1039
				0, -- 1039
				x1 - x0 + 1, -- 1039
				H, -- 1039
				C_PAPER, -- 1039
				a -- 1039
			) -- 1039
			i = i + 1 -- 1032
		end -- 1032
	end -- 1032
	local burstDn = DrawNode() -- 1043
	burstDn:addTo(introRoot) -- 1044
	do -- 1044
		local i = 0 -- 1045
		while i < 40 do -- 1045
			local ang = i / 40 * math.pi * 2 + 0.31 -- 1046
			local j = i * 37 % 11 / 11 -- 1047
			local r0 = 210 * (0.86 + 0.3 * j) -- 1048
			local r1 = 360 * (0.72 + 0.46 * j) -- 1049
			burstDn:drawSegment( -- 1050
				Vec2( -- 1051
					250 + math.cos(ang) * r0, -- 1051
					H - (330 + math.sin(ang) * r0) -- 1051
				), -- 1051
				Vec2( -- 1052
					250 + math.cos(ang) * r1, -- 1052
					H - (330 + math.sin(ang) * r1) -- 1052
				), -- 1052
				0.8, -- 1053
				Color(36, 73, 70, 26) -- 1053
			) -- 1053
			i = i + 1 -- 1045
		end -- 1045
	end -- 1045
	local introWz = img( -- 1058
		introRoot, -- 1058
		"Image/StartUI/face_wave.png", -- 1058
		918, -- 1058
		316, -- 1058
		286, -- 1058
		384 -- 1058
	) -- 1058
	local introWzShadow = block( -- 1059
		introRoot, -- 1059
		964, -- 1059
		704, -- 1059
		192, -- 1059
		10, -- 1059
		C_INK, -- 1059
		0.1 -- 1059
	) -- 1059
	local iSealBg = block( -- 1062
		introRoot, -- 1062
		112, -- 1062
		196, -- 1062
		38, -- 1062
		38, -- 1062
		C_VERM, -- 1062
		1 -- 1062
	) -- 1062
	local iSealTx = label( -- 1063
		introRoot, -- 1063
		FONT_B, -- 1063
		27, -- 1063
		Color(252, 247, 232, 255), -- 1063
		131, -- 1063
		226, -- 1063
		0.5, -- 1063
		0 -- 1063
	) -- 1063
	iSealTx.text = "叁" -- 1064
	local iQian = label( -- 1065
		introRoot, -- 1065
		FONT_B, -- 1065
		15, -- 1065
		Color(36, 73, 70, 140), -- 1065
		158, -- 1065
		226, -- 1065
		0, -- 1065
		4 -- 1065
	) -- 1065
	iQian.text = "关 前" -- 1066
	local iTitle = label( -- 1069
		introRoot, -- 1069
		FONT_B, -- 1069
		82, -- 1069
		C_INK, -- 1069
		106, -- 1069
		342, -- 1069
		0, -- 1069
		12 -- 1069
	) -- 1069
	iTitle.text = "引 流" -- 1070
	local iRule = block( -- 1073
		introRoot, -- 1073
		112, -- 1073
		366, -- 1073
		128, -- 1073
		4, -- 1073
		C_VERM, -- 1073
		1 -- 1073
	) -- 1073
	local iSep = block( -- 1074
		introRoot, -- 1074
		112, -- 1074
		516, -- 1074
		448, -- 1074
		2, -- 1074
		C_INK, -- 1074
		0.32 -- 1074
	) -- 1074
	local iL1 = label( -- 1077
		introRoot, -- 1077
		FONT_B, -- 1077
		22, -- 1077
		Color(36, 73, 70, 220), -- 1077
		112, -- 1077
		434, -- 1077
		0, -- 1077
		1.4 -- 1077
	) -- 1077
	iL1.text = "城墙三面临水，城里有两条渠。" -- 1078
	local iL2 = label( -- 1079
		introRoot, -- 1079
		FONT_B, -- 1079
		22, -- 1079
		Color(36, 73, 70, 220), -- 1079
		112, -- 1079
		474, -- 1079
		0, -- 1079
		1.4 -- 1079
	) -- 1079
	iL2.text = "水从水门进来。船，也从这儿进来。" -- 1080
	local iH1 = label( -- 1082
		introRoot, -- 1082
		FONT_B, -- 1082
		14, -- 1082
		Color(36, 73, 70, 163), -- 1082
		112, -- 1082
		558, -- 1082
		0, -- 1082
		0.8 -- 1082
	) -- 1082
	iH1.text = "八块田，每块三趟水。你是渠里那道水头。" -- 1083
	local iH2 = label( -- 1084
		introRoot, -- 1084
		FONT_R, -- 1084
		14, -- 1084
		Color(36, 73, 70, 163), -- 1084
		112, -- 1084
		586, -- 1084
		0, -- 1084
		0.5 -- 1084
	) -- 1084
	iH2.text = "田越熟越挑水：干要三格，湿要四格，秧要五格。" -- 1085
	local iBtnShadow = block( -- 1091
		introRoot, -- 1091
		120, -- 1091
		648, -- 1091
		240, -- 1091
		60, -- 1091
		C_DEEP, -- 1091
		0.9 -- 1091
	) -- 1091
	local iBtnBody = block( -- 1092
		introRoot, -- 1092
		112, -- 1092
		640, -- 1092
		240, -- 1092
		60, -- 1092
		Color(252, 247, 232, 255), -- 1092
		1 -- 1092
	) -- 1092
	local iBtnT = block( -- 1093
		introRoot, -- 1093
		112, -- 1093
		640, -- 1093
		240, -- 1093
		3, -- 1093
		C_INK, -- 1093
		0.95 -- 1093
	) -- 1093
	local iBtnB = block( -- 1094
		introRoot, -- 1094
		112, -- 1094
		697, -- 1094
		240, -- 1094
		3, -- 1094
		C_INK, -- 1094
		0.95 -- 1094
	) -- 1094
	local iBtnL = block( -- 1095
		introRoot, -- 1095
		112, -- 1095
		640, -- 1095
		3, -- 1095
		60, -- 1095
		C_INK, -- 1095
		0.95 -- 1095
	) -- 1095
	local iBtnR = block( -- 1096
		introRoot, -- 1096
		349, -- 1096
		640, -- 1096
		3, -- 1096
		60, -- 1096
		C_INK, -- 1096
		0.95 -- 1096
	) -- 1096
	local iBtnFill = block( -- 1097
		introRoot, -- 1097
		115, -- 1097
		643, -- 1097
		234, -- 1097
		54, -- 1097
		C_VERM, -- 1097
		0.5 -- 1097
	) -- 1097
	local iBtnTx = label( -- 1098
		introRoot, -- 1098
		FONT_B, -- 1098
		21, -- 1098
		C_INK, -- 1098
		232, -- 1098
		678, -- 1098
		0.5, -- 1098
		10 -- 1098
	) -- 1098
	iBtnTx.text = "开 始" -- 1099
	local iBtnTip = label( -- 1100
		introRoot, -- 1100
		FONT_R, -- 1100
		13, -- 1100
		Color(36, 73, 70, 133), -- 1100
		378, -- 1100
		677, -- 1100
		0, -- 1100
		1.6 -- 1100
	) -- 1100
	iBtnTip.text = "点任意处 / 空格 / WASD" -- 1101
	local BTN_RECT = {x = 112, y = 640, w = 240, h = 60} -- 1104
	local function inBtn(x, y) -- 1105
		return x >= BTN_RECT.x and x <= BTN_RECT.x + BTN_RECT.w and y >= BTN_RECT.y and y <= BTN_RECT.y + BTN_RECT.h -- 1106
	end -- 1105
	local iHover = 0 -- 1109
	local iHoverT = 0 -- 1109
	local iPress = 0 -- 1110
	local iDown = false -- 1110
	local pressHold = 0 -- 1111
	local beginWait = -1 -- 1112
	local iFoot = label( -- 1114
		introRoot, -- 1114
		FONT_R, -- 1114
		11, -- 1114
		Color(36, 73, 70, 102), -- 1114
		112, -- 1114
		764, -- 1114
		0, -- 1114
		1.2 -- 1114
	) -- 1114
	iFoot.text = "永昌堡 · 嘉靖四十年 · 五月" -- 1115
	local introT = 0 -- 1118
	local function syncIntro(dt) -- 1120
		local function ease(t0, dur) -- 1121
			local k = math.min( -- 1122
				1, -- 1122
				math.max(0, (introT - t0) / dur) -- 1122
			) -- 1122
			return 1 - (1 - k) ^ 3 -- 1123
		end -- 1121
		local aL = ease(0.1, 0.75) -- 1126
		burstDn.opacity = aL * 0.95 -- 1127
		local aWz = ease(0.16, 0.72) -- 1129
		local wdx = (1 - aWz) * 48 -- 1130
		local bob = math.sin(introT * 1.45) * 2.2 -- 1131
		introWz.opacity = 0.98 * aWz -- 1132
		introWz.position = Vec2(918 + wdx, H - (316 + bob)) -- 1133
		introWzShadow.opacity = 0.1 * aWz -- 1134
		introWzShadow.position = Vec2(964 + wdx, H - 704) -- 1135
		local aSeal = ease(0.34, 0.28) -- 1137
		iSealBg.opacity = aSeal -- 1138
		iSealTx.opacity = aSeal -- 1139
		iQian.opacity = aSeal -- 1140
		local aTitle = ease(0.46, 0.55) -- 1142
		iTitle.opacity = aTitle -- 1143
		iTitle.position = Vec2(106 + 44 * (1 - aTitle), H - 342 + 82) -- 1144
		iRule.scaleX = math.max( -- 1146
			0.01, -- 1146
			ease(0.74, 0.42) -- 1146
		) -- 1146
		iL1.opacity = ease(0.88, 0.5) -- 1147
		iL2.opacity = ease(1.02, 0.5) -- 1148
		iSep.scaleX = math.max( -- 1149
			0.01, -- 1149
			ease(1.18, 0.42) -- 1149
		) -- 1149
		iH1.opacity = ease(1.34, 0.5) -- 1150
		iH2.opacity = ease(1.34, 0.5) -- 1151
		local aBtn = ease(1.52, 0.5) -- 1153
		local pulse = 0.5 + 0.5 * math.sin(introT * 2.3) -- 1154
		iBtnShadow.opacity = 0.9 * aBtn -- 1155
		iBtnBody.opacity = aBtn -- 1156
		iBtnT.opacity = 0.95 * aBtn -- 1157
		iBtnB.opacity = 0.95 * aBtn -- 1158
		iBtnL.opacity = 0.95 * aBtn -- 1159
		iBtnR.opacity = 0.95 * aBtn -- 1160
		iBtnTx.opacity = aBtn -- 1161
		iBtnTip.opacity = aBtn * 0.9 -- 1162
		iFoot.opacity = ease(1.75, 0.6) -- 1163
		iHover = approach(iHover, iHoverT, dt / 0.14) -- 1166
		iPress = approach(iPress, (iDown or pressHold > 0) and 1 or 0, dt / 0.08) -- 1167
		local hv = iHover * iHover * (3 - 2 * iHover) -- 1168
		local off = 3 * hv + 2 * iPress -- 1169
		iBtnBody.position = Vec2(112 + off, H - (640 + off)) -- 1170
		iBtnT.position = Vec2(112 + off, H - (640 + off)) -- 1171
		iBtnB.position = Vec2(112 + off, H - (697 + off)) -- 1172
		iBtnL.position = Vec2(112 + off, H - (640 + off)) -- 1173
		iBtnR.position = Vec2(349 + off, H - (640 + off)) -- 1174
		iBtnFill.position = Vec2(115 + off, H - (643 + off)) -- 1175
		iBtnTx.position = Vec2(232 + off, H - (678 + off) + 21) -- 1176
		iBtnFill.color = mixColor(C_VERM, C_DEEP, 0.24 * hv + 0.16 * iPress) -- 1177
		iBtnFill.opacity = (0.4 + 0.26 * pulse + 0.22 * hv) * aBtn -- 1178
	end -- 1120
	local deadLb = label( -- 1182
		layer, -- 1182
		FONT_B, -- 1182
		24, -- 1182
		Color(23, 51, 48, 230), -- 1182
		0, -- 1182
		0, -- 1182
		0.5, -- 1182
		6 -- 1182
	) -- 1182
	deadLb.visible = false -- 1183
	local function begin() -- 1186
		if phase ~= "intro" then -- 1186
			return -- 1187
		end -- 1187
		introRoot.visible = false -- 1188
		panelRoot.visible = true -- 1189
		wzSmall.visible = true -- 1190
		reset() -- 1191
	end -- 1186
	reset() -- 1194
	phase = "intro" -- 1195
	panelRoot.visible = false -- 1196
	wzSmall.visible = false -- 1197
	syncIntro(0) -- 1198
	draw() -- 1199
	local play = { -- 1202
		update = function(____, dt) -- 1203
			if phase == "intro" then -- 1203
				introT = introT + dt -- 1205
				if autoOn and introT > 1.8 then -- 1205
					wantBegin = true -- 1207
				end -- 1207
				if beginWait > 0 then -- 1207
					beginWait = beginWait - dt -- 1209
					if beginWait <= 0 then -- 1209
						wantBegin = true -- 1210
					end -- 1210
				end -- 1210
				if pressHold > 0 then -- 1210
					pressHold = pressHold - dt -- 1212
				end -- 1212
				syncIntro(dt) -- 1213
				draw() -- 1214
			end -- 1214
			if wantBegin then -- 1214
				wantBegin = false -- 1217
				begin() -- 1217
			end -- 1217
			if phase == "intro" then -- 1217
				return -- 1218
			end -- 1218
			if wantRestart then -- 1218
				wantRestart = false -- 1220
				reset() -- 1220
			end -- 1220
			if paused then -- 1220
				draw() -- 1222
				return -- 1222
			end -- 1222
			tick(dt) -- 1223
			smoothHead(dt) -- 1224
			draw() -- 1225
			if phase == "lose" and deadIdx >= 0 and not deadLb.visible then -- 1225
				local f = fields[deadIdx + 1] -- 1230
				local cx = cw(f.c0) + (f.c1 - f.c0 + 1) * G / 2 -- 1231
				local cy = ch(f.r0) + (f.r1 - f.r0 + 1) * G / 2 + 8 -- 1232
				deadLb.text = f.cn .. " 荒了" -- 1233
				deadLb.position = Vec2(cx, H - cy + 24) -- 1234
				deadLb.visible = true -- 1235
			end -- 1235
			if not finished and overT > (phase == "win" and 1.2 or 1.3) then -- 1235
				finished = true -- 1239
				opts.onFinish({ -- 1240
					done = done, -- 1240
					secs = math.floor(t + 0.5), -- 1240
					dead = phase == "lose" and 1 or 0 -- 1240
				}) -- 1240
			end -- 1240
		end, -- 1203
		destroy = function() -- 1243
			layer:removeFromParent() -- 1243
		end, -- 1243
		press = function(____, dir) -- 1244
			press(dir) -- 1244
		end, -- 1244
		tapAt = function(____, x, y) -- 1245
			ptrX = x -- 1246
			ptrY = y -- 1247
			if paused then -- 1247
				paused = false -- 1248
				return true -- 1248
			end -- 1248
			if phase == "play" and autoOn then -- 1248
				if x >= ABT_BX and x <= ABT_BX + ABT_BW and y >= ABT_BY and y <= ABT_BY + ABT_BH then -- 1248
					autoOn = false -- 1251
					return true -- 1252
				end -- 1252
				return false -- 1254
			end -- 1254
			if phase == "intro" then -- 1254
				if inBtn(x, y) then -- 1254
					pressHold = 0.12 -- 1258
					beginWait = 0.12 -- 1258
				else -- 1258
					wantBegin = true -- 1259
				end -- 1259
				return true -- 1260
			end -- 1260
			return false -- 1262
		end, -- 1245
		pointerAt = function(____, x, y, down) -- 1264
			ptrX = x -- 1265
			ptrY = y -- 1266
			if phase ~= "intro" then -- 1266
				return -- 1267
			end -- 1267
			iHoverT = inBtn(x, y) and 1 or 0 -- 1268
			iDown = down and iHoverT == 1 -- 1269
		end, -- 1264
		togglePause = function() -- 1271
			if phase ~= "play" then -- 1271
				return -- 1272
			end -- 1272
			paused = not paused -- 1273
		end, -- 1271
		restart = function() -- 1275
			if phase == "intro" then -- 1275
				wantBegin = true -- 1279
				return -- 1279
			end -- 1279
			if phase == "win" or phase == "lose" then -- 1279
				return -- 1280
			end -- 1280
			deadLb.visible = false -- 1281
			reset() -- 1282
		end, -- 1275
		skip = function() -- 1284
			if phase == "intro" then -- 1284
				wantBegin = true -- 1286
				return -- 1286
			end -- 1286
			if phase == "play" then -- 1286
				for ____, f in ipairs(fields) do -- 1290
					f.lv = NEED -- 1290
					f.timer = math.huge -- 1290
				end -- 1290
				done = #FIELD_DEF -- 1291
				poured = TOTAL_POUR -- 1292
				phase = "win" -- 1293
				overT = 0 -- 1294
				return -- 1295
			end -- 1295
			wantFinish = true -- 1297
		end -- 1284
	} -- 1284
	print("[Level3Play] 渠网调度就绪") -- 1301
	return play -- 1302
end -- 169
function ____exports.startLevel3(auto) -- 1307
	if auto == nil then -- 1307
		auto = false -- 1307
	end -- 1307
	local frame = createSceneFrame() -- 1308
	local play = nil -- 1309
	local function leave(stats) -- 1312
		stopLevelTrack() -- 1313
		if play ~= nil then -- 1313
			play:destroy() -- 1314
			play = nil -- 1314
		end -- 1314
		frame:destroy() -- 1315
		startLevel3Result( -- 1316
			stats, -- 1316
			{ -- 1316
				onNext = function() -- 1318
					startLevel3Post(function() -- 1319
						startLevel4Pre(function() -- 1323
							local play -- 1325
							local openPlay -- 1326
							openPlay = function() -- 1326
								play = createLevel4PlayScene({ -- 1327
									onQuit = function() -- 1328
										backToTitle() -- 1328
									end, -- 1328
									onFinish = function(r) -- 1329
										if play ~= nil then -- 1329
											play:destroy() -- 1330
											play = nil -- 1330
										end -- 1330
										startLevel4Result( -- 1331
											r, -- 1331
											{ -- 1331
												onRetry = function() -- 1332
													openPlay() -- 1332
												end, -- 1332
												onNext = function() -- 1333
													startLevel4Post({onDone = function() -- 1335
														startLevel5Pre(function() -- 1339
															local openPlay -- 1340
															openPlay = function() -- 1340
																local p5 -- 1341
																p5 = startLevel5Play({ -- 1342
																	onExit = function() -- 1343
																		if p5 ~= nil then -- 1343
																			p5:destroy() -- 1344
																			p5 = nil -- 1344
																		end -- 1344
																		backToTitle() -- 1345
																	end, -- 1343
																	onFinish = function(r5) -- 1347
																		if p5 ~= nil then -- 1347
																			p5:destroy() -- 1348
																			p5 = nil -- 1348
																		end -- 1348
																		startLevel5Result( -- 1349
																			r5, -- 1349
																			{ -- 1349
																				onRetry = function() -- 1350
																					openPlay() -- 1350
																				end, -- 1350
																				onNext = function() -- 1351
																					if not r5.won then -- 1351
																						backToTitle() -- 1352
																						return -- 1352
																					end -- 1352
																					startLevel5Post({onNext = function() -- 1353
																						startLevel5End({onNext = function() -- 1356
																							backToTitle() -- 1356
																						end}) -- 1356
																					end}) -- 1354
																				end -- 1351
																			} -- 1351
																		) -- 1351
																	end -- 1347
																}) -- 1347
															end -- 1340
															local s5c -- 1364
															s5c = startLevel5Start({onStart = function() -- 1365
																if s5c ~= nil then -- 1365
																	s5c:destroy() -- 1367
																	s5c = nil -- 1367
																end -- 1367
																openPlay() -- 1368
															end}) -- 1366
														end) -- 1339
													end}) -- 1336
												end -- 1333
											} -- 1333
										) -- 1333
									end -- 1329
								}) -- 1329
							end -- 1326
							local startScene -- 1379
							startScene = startLevel4Start({onStart = function() -- 1380
								if startScene ~= nil then -- 1380
									startScene:destroy() -- 1382
									startScene = nil -- 1382
								end -- 1382
								openPlay() -- 1383
							end}) -- 1381
						end) -- 1323
					end) -- 1319
				end, -- 1318
				onRetry = function() -- 1389
					____exports.startLevel3(false) -- 1389
				end, -- 1389
				onAuto = function() -- 1390
					____exports.startLevel3(true) -- 1390
				end -- 1390
			} -- 1390
		) -- 1390
	end -- 1312
	playLevelTrack("Audio/lv3_music.ogg") -- 1394
	play = ____exports.createLevel3Play(frame.inner, {onFinish = leave, auto = auto}) -- 1395
	bindSkipP( -- 1397
		frame.input, -- 1397
		function() return 999 end, -- 1397
		function() -- 1397
			if play ~= nil then -- 1397
				play:skip() -- 1397
			end -- 1397
		end -- 1397
	) -- 1397
	frame.input:onKeyDown(function(key) -- 1398
		if key == "W" or key == "Up" then -- 1398
			play:press("u") -- 1400
			return -- 1400
		end -- 1400
		if key == "S" or key == "Down" then -- 1400
			play:press("d") -- 1401
			return -- 1401
		end -- 1401
		if key == "A" or key == "Left" then -- 1401
			play:press("l") -- 1402
			return -- 1402
		end -- 1402
		if key == "D" or key == "Right" then -- 1402
			play:press("r") -- 1403
			return -- 1403
		end -- 1403
		if key == "Space" then -- 1403
			play:restart() -- 1405
			return -- 1405
		end -- 1405
		if key == "Escape" then -- 1405
			play:togglePause() -- 1407
			return -- 1407
		end -- 1407
		if key == "R" then -- 1407
			play:restart() -- 1409
			return -- 1409
		end -- 1409
	end) -- 1398
	frame.input:onMouseMove(function(touch) -- 1415
		if play == nil then -- 1415
			return -- 1416
		end -- 1416
		play:pointerAt(touch.location.x, 800 - touch.location.y, false) -- 1417
	end) -- 1415
	frame.input:onTapBegan(function(touch) -- 1420
		if play == nil then -- 1420
			return -- 1421
		end -- 1421
		play:pointerAt(touch.location.x, 800 - touch.location.y, true) -- 1422
	end) -- 1420
	frame.input:onTapEnded(function() -- 1425
		if play == nil then -- 1425
			return -- 1426
		end -- 1426
		play:pointerAt(-1, -1, false) -- 1427
	end) -- 1425
	frame.input:onTapped(function(touch) -- 1430
		if play == nil then -- 1430
			return -- 1431
		end -- 1431
		play:tapAt(touch.location.x, 800 - touch.location.y) -- 1432
	end) -- 1430
	frame.root:schedule(function(dt) -- 1435
		frame:fit() -- 1436
		if isPaused() then -- 1436
			return false -- 1437
		end -- 1437
		if play ~= nil then -- 1437
			play:update(dt) -- 1438
		end -- 1438
		return false -- 1439
	end) -- 1435
end -- 1307
return ____exports -- 1307