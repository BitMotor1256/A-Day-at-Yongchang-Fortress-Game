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
local ____Dora = require("Dora") -- 9
local Audio = ____Dora.Audio -- 10
local Color = ____Dora.Color -- 11
local DrawNode = ____Dora.DrawNode -- 12
local Label = ____Dora.Label -- 14
local Node = ____Dora.Node -- 15
local Rect = ____Dora.Rect -- 16
local Size = ____Dora.Size -- 17
local Sprite = ____Dora.Sprite -- 18
local Vec2 = ____Dora.Vec2 -- 19
local ____Nav = require("Script.Nav") -- 21
local backToTitle = ____Nav.backToTitle -- 21
local ____Level3ResultScene = require("Script.Level3ResultScene") -- 22
local startLevel3Result = ____Level3ResultScene.startLevel3Result -- 22
local ____Level3PostScene = require("Script.Level3PostScene") -- 23
local startLevel3Post = ____Level3PostScene.startLevel3Post -- 23
local ____Level4PreScene = require("Script.Level4PreScene") -- 24
local startLevel4Pre = ____Level4PreScene.startLevel4Pre -- 24
local ____Level4Start = require("Script.Level4Start") -- 25
local startLevel4Start = ____Level4Start.startLevel4Start -- 25
local ____Level4PlayScene = require("Script.Level4PlayScene") -- 26
local createLevel4PlayScene = ____Level4PlayScene.createLevel4PlayScene -- 26
local ____Level4ResultScene = require("Script.Level4ResultScene") -- 27
local startLevel4Result = ____Level4ResultScene.startLevel4Result -- 27
local ____Level4PostScene = require("Script.Level4PostScene") -- 28
local startLevel4Post = ____Level4PostScene.startLevel4Post -- 28
local ____SceneFrame = require("Script.SceneFrame") -- 30
local createSceneFrame = ____SceneFrame.createSceneFrame -- 30
local W = 1280 -- 32
local H = 800 -- 32
local G = 24 -- 35
local COLS = 44 -- 35
local ROWS = 22 -- 35
local GW = COLS * G -- 36
local GH = ROWS * G -- 36
local OX = (W - GW) / 2 -- 37
local OY = 86 -- 38
local ST_T = OY + GH -- 39
local ST_Y = ST_T -- 40
local NEED = 3 -- 43
local TOTAL_POUR = 24 -- 43
local SPD_0 = 3.9 -- 44
local SPD_STEP = 0.15 -- 44
local SPD_MAX = 5.1 -- 44
local LEN_0 = 2 -- 45
local LEN_MAX = 6 -- 45
local CUT = 2 -- 45
local WIN_KEEP = 38 -- 46
local DRY_GRACE = 18 -- 46
local NEVER_GRACE = 60 -- 46
local NEED_LEN = {3, 4, 5, 0} -- 47
local RESET_LEN = {2, 3, 4, 0} -- 48
local START_DELAY = 0.9 -- 49
local STUN = 0.5 -- 49
local DITCH_MAX = 1 -- 50
local DITCH_T = 4 -- 50
local DITCH_ROWS = {6, 7, 14, 15} -- 51
local C_PAPER = Color(237, 227, 200, 255) -- 54
local C_PAPER2 = Color(243, 234, 211, 255) -- 55
local C_SAND = Color(212, 203, 171, 255) -- 56
local C_SEAM = Color(168, 159, 127, 255) -- 57
local C_TEAL = Color(90, 121, 104, 255) -- 58
local C_INK = Color(36, 73, 70, 255) -- 59
local C_DEEP = Color(23, 51, 48, 255) -- 60
local C_VERM = Color(163, 59, 42, 255) -- 61
local C_GOLD = Color(176, 138, 66, 255) -- 62
local C_LV1 = Color(184, 198, 158, 255) -- 63
local C_LV2 = Color(150, 180, 128, 255) -- 64
local C_LV3 = Color(104, 150, 100, 255) -- 65
local C_EMPTY = Color(214, 206, 183, 255) -- 66
local function approach(v, target, step) -- 68
	if v < target then -- 68
		return math.min(target, v + step) -- 69
	end -- 69
	if v > target then -- 69
		return math.max(target, v - step) -- 70
	end -- 70
	return v -- 71
end -- 68
local function mixColor(a, b, t) -- 73
	return Color( -- 74
		math.floor(a.r + (b.r - a.r) * t + 0.5), -- 75
		math.floor(a.g + (b.g - a.g) * t + 0.5), -- 76
		math.floor(a.b + (b.b - a.b) * t + 0.5), -- 77
		math.floor(a.a + (b.a - a.a) * t + 0.5) -- 78
	) -- 78
end -- 73
local C_WATER_HI = Color(126, 166, 156, 255) -- 82
local C_WATER_LO = Color(58, 92, 88, 255) -- 83
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 85
local FONT_M = "Font/SourceHanSerifSC-Medium.ttf" -- 86
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 87
local THUD = "Audio/lv2_thud2.wav" -- 89
local SOUR = "Audio/lv2_miss.wav" -- 90
local FIELD_DEF = { -- 98
	{ -- 99
		cn = "甲", -- 99
		c0 = 1, -- 99
		r0 = 1, -- 99
		c1 = 12, -- 99
		r1 = 5 -- 99
	}, -- 99
	{ -- 100
		cn = "乙", -- 100
		c0 = 16, -- 100
		r0 = 1, -- 100
		c1 = 32, -- 100
		r1 = 5 -- 100
	}, -- 100
	{ -- 101
		cn = "丙", -- 101
		c0 = 36, -- 101
		r0 = 1, -- 101
		c1 = 42, -- 101
		r1 = 5 -- 101
	}, -- 101
	{ -- 102
		cn = "丁", -- 102
		c0 = 1, -- 102
		r0 = 8, -- 102
		c1 = 7, -- 102
		r1 = 13 -- 102
	}, -- 102
	{ -- 103
		cn = "戊", -- 103
		c0 = 11, -- 103
		r0 = 8, -- 103
		c1 = 27, -- 103
		r1 = 13 -- 103
	}, -- 103
	{ -- 104
		cn = "己", -- 104
		c0 = 31, -- 104
		r0 = 8, -- 104
		c1 = 42, -- 104
		r1 = 13 -- 104
	}, -- 104
	{ -- 105
		cn = "庚", -- 105
		c0 = 1, -- 105
		r0 = 16, -- 105
		c1 = 19, -- 105
		r1 = 20 -- 105
	}, -- 105
	{ -- 106
		cn = "辛", -- 106
		c0 = 23, -- 106
		r0 = 16, -- 106
		c1 = 42, -- 106
		r1 = 20 -- 106
	} -- 106
} -- 106
local GATES = { -- 109
	{c = 13, r = 3, f = 0, side = "w"}, -- 110
	{c = 15, r = 3, f = 1, side = "e"}, -- 111
	{c = 33, r = 3, f = 1, side = "w"}, -- 112
	{c = 35, r = 3, f = 2, side = "e"}, -- 113
	{c = 8, r = 10, f = 3, side = "w"}, -- 114
	{c = 10, r = 10, f = 4, side = "e"}, -- 115
	{c = 28, r = 10, f = 4, side = "w"}, -- 116
	{c = 30, r = 10, f = 5, side = "e"}, -- 117
	{c = 20, r = 18, f = 6, side = "w"}, -- 118
	{c = 22, r = 18, f = 7, side = "e"} -- 119
} -- 119
local DIRV = {u = {c = 0, r = -1}, d = {c = 0, r = 1}, l = {c = -1, r = 0}, r = {c = 1, r = 0}} -- 122
local OPP = {u = "d", d = "u", l = "r", r = "l"} -- 125
local function inField(c, r) -- 127
	do -- 127
		local i = 0 -- 128
		while i < #FIELD_DEF do -- 128
			local f = FIELD_DEF[i + 1] -- 129
			if c >= f.c0 and c <= f.c1 and r >= f.r0 and r <= f.r1 then -- 129
				return i -- 130
			end -- 130
			i = i + 1 -- 128
		end -- 128
	end -- 128
	return -1 -- 132
end -- 127
local function isCh(c, r) -- 134
	return c >= 0 and r >= 0 and c < COLS and r < ROWS and inField(c, r) < 0 -- 135
end -- 134
local function isOuter(c, r) -- 136
	return r == 0 or r == ROWS - 1 or c == 0 or c == COLS - 1 -- 137
end -- 136
local function gateAt(c, r) -- 139
	for ____, g in ipairs(GATES) do -- 140
		if g.c == c and g.r == r then -- 140
			return g -- 140
		end -- 140
	end -- 140
	return nil -- 141
end -- 139
function ____exports.createLevel3Play(parent, opts) -- 160
	local spawnDitch, autoDir -- 160
	local function block(p, x, y, w, h, c, al) -- 162
		if al == nil then -- 162
			al = 1 -- 163
		end -- 163
		local s = Sprite("Image/StartUI/white.png") -- 165
		s.size = Size( -- 166
			math.abs(w), -- 166
			math.abs(h) -- 166
		) -- 166
		s.anchor = Vec2(0, 1) -- 167
		s.color = c -- 168
		s.opacity = al -- 169
		s.position = Vec2(x, H - y) -- 170
		s.visible = true -- 171
		s:addTo(p) -- 172
		return s -- 173
	end -- 162
	local function img(p, file, x, y, w, h) -- 176
		local s = Sprite(file) -- 177
		s.size = Size(w, h) -- 178
		s.anchor = Vec2(0, 1) -- 179
		s.position = Vec2(x, H - y) -- 180
		s.visible = true -- 181
		s:addTo(p) -- 182
		return s -- 183
	end -- 176
	local function label(p, font, size, c, x, y, ax, ls) -- 186
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 190
		lb.color = c -- 191
		lb.anchor = Vec2(ax, 1) -- 192
		lb.scaleX = 0.5 -- 193
		lb.scaleY = 0.5 -- 194
		lb.position = Vec2(x, H - y + size) -- 195
		if ls > 0 then -- 195
			lb.spacing = math.floor(ls * 2 + 0.5) -- 196
		end -- 196
		lb.visible = true -- 197
		lb:addTo(p) -- 198
		return lb -- 199
	end -- 186
	local layer = Node() -- 202
	layer.size = Size(W, H) -- 203
	layer.anchor = Vec2(0, 0) -- 204
	layer.position = Vec2(0, 0) -- 205
	layer:addTo(parent) -- 206
	block( -- 209
		layer, -- 209
		0, -- 209
		0, -- 209
		W, -- 209
		H, -- 209
		C_PAPER -- 209
	) -- 209
	img( -- 210
		layer, -- 210
		"Image/StartUI/lv3_rampart.png", -- 210
		0, -- 210
		0, -- 210
		1280, -- 210
		86 -- 210
	) -- 210
	img( -- 211
		layer, -- 211
		"Image/StartUI/lv3_grid.png", -- 211
		OX, -- 211
		OY, -- 211
		GW, -- 211
		GH -- 211
	) -- 211
	local dn = DrawNode() -- 214
	dn:addTo(layer) -- 215
	local ST_X0 = OX -- 218
	local ST_X1 = OX + GW -- 218
	block( -- 219
		layer, -- 219
		ST_X0, -- 219
		ST_Y, -- 219
		ST_X1 - ST_X0, -- 219
		H - ST_Y, -- 219
		Color(228, 220, 195, 255) -- 219
	) -- 219
	block( -- 220
		layer, -- 220
		ST_X0, -- 220
		ST_Y, -- 220
		ST_X1 - ST_X0, -- 220
		1, -- 220
		C_SEAM, -- 220
		0.5 -- 220
	) -- 220
	local ks = 30 -- 223
	local kg = 4 -- 223
	local kx = 128 -- 223
	local ky = 660 -- 223
	local keyDef = {{"W", kx + ks + kg, ky}, {"A", kx, ky + ks + kg}, {"S", kx + ks + kg, ky + ks + kg}, {"D", kx + 2 * (ks + kg), ky + ks + kg}} -- 225
	local function mkKey(x, y, ch) -- 232
		block( -- 233
			layer, -- 233
			x + 2, -- 233
			y + 2, -- 233
			ks, -- 233
			ks, -- 233
			C_DEEP, -- 233
			0.14 -- 233
		) -- 233
		block( -- 234
			layer, -- 234
			x, -- 234
			y, -- 234
			ks, -- 234
			ks, -- 234
			Color(252, 247, 232, 255) -- 234
		) -- 234
		block( -- 235
			layer, -- 235
			x, -- 235
			y, -- 235
			ks, -- 235
			1.4, -- 235
			C_INK, -- 235
			0.62 -- 235
		) -- 235
		block( -- 236
			layer, -- 236
			x, -- 236
			y + ks - 1.4, -- 236
			ks, -- 236
			1.4, -- 236
			C_INK, -- 236
			0.62 -- 236
		) -- 236
		block( -- 237
			layer, -- 237
			x, -- 237
			y, -- 237
			1.4, -- 237
			ks, -- 237
			C_INK, -- 237
			0.62 -- 237
		) -- 237
		block( -- 238
			layer, -- 238
			x + ks - 1.4, -- 238
			y, -- 238
			1.4, -- 238
			ks, -- 238
			C_INK, -- 238
			0.62 -- 238
		) -- 238
		label( -- 239
			layer, -- 239
			FONT_B, -- 239
			15, -- 239
			C_DEEP, -- 239
			x + ks / 2, -- 239
			y + 21, -- 239
			0.5, -- 239
			0 -- 239
		).text = ch -- 239
	end -- 232
	for ____, kd in ipairs(keyDef) do -- 241
		mkKey(kd[2], kd[3], kd[1]) -- 241
	end -- 241
	local rkx = kx + 3 * (ks + kg) + 10 -- 243
	mkKey(rkx, ky + ks + kg, "R") -- 244
	label( -- 247
		layer, -- 247
		FONT_B, -- 247
		13, -- 247
		Color(36, 73, 70, 230), -- 247
		kx, -- 247
		ky + 2 * (ks + kg) + 28, -- 247
		0, -- 247
		0.8 -- 247
	).text = "WASD 改道　R 重开" -- 247
	local rows = { -- 251
		{"改道", "水只往前，你能改的只有方向。"}, -- 252
		{"选边", "贴哪边过田口，哪边的田才涨水。"}, -- 253
		{"带水", "续命 2/3/4 格，升档 3/4/5 格；短了只续命，不会升。"}, -- 254
		{"撞岸", "水头断两格；见底了就卡住半秒。"}, -- 255
		{"旱退", "久了不灌就退档，退到干就荒了。"}, -- 256
		{"水沟", "踩上去多带一格，满六格就没了。"} -- 257
	} -- 257
	do -- 257
		local i = 0 -- 259
		while i < #rows do -- 259
			local y = 656 + i * 21 -- 260
			block( -- 261
				layer, -- 261
				290, -- 261
				y - 11, -- 261
				4, -- 261
				13, -- 261
				C_TEAL -- 261
			) -- 261
			label( -- 262
				layer, -- 262
				FONT_M, -- 262
				13, -- 262
				C_DEEP, -- 262
				303, -- 262
				y, -- 262
				0, -- 262
				1.5 -- 262
			).text = rows[i + 1][1] -- 262
			label( -- 263
				layer, -- 263
				FONT_R, -- 263
				12.5, -- 263
				Color(36, 73, 70, 209), -- 263
				346, -- 263
				y, -- 263
				0, -- 263
				0.3 -- 263
			).text = rows[i + 1][2] -- 263
			i = i + 1 -- 259
		end -- 259
	end -- 259
	block( -- 267
		layer, -- 267
		768, -- 267
		ST_Y + 10, -- 267
		1, -- 267
		H - 10 - (ST_Y + 10), -- 267
		C_SEAM, -- 267
		0.42 -- 267
	) -- 267
	local wzSmall = img( -- 270
		layer, -- 270
		"Image/StartUI/face_wave.png", -- 270
		1134, -- 270
		800 - 134, -- 270
		100, -- 270
		134 -- 270
	) -- 270
	local panelRoot = Node() -- 274
	panelRoot.size = Size(W, H) -- 275
	panelRoot.anchor = Vec2(0, 0) -- 276
	panelRoot.position = Vec2(0, 0) -- 277
	panelRoot:addTo(layer) -- 278
	block( -- 280
		panelRoot, -- 280
		792, -- 280
		690, -- 280
		332, -- 280
		108, -- 280
		Color(252, 247, 232, 255) -- 280
	) -- 280
	block( -- 281
		panelRoot, -- 281
		792, -- 281
		690, -- 281
		332, -- 281
		1, -- 281
		C_SEAM, -- 281
		0.9 -- 281
	) -- 281
	block( -- 282
		panelRoot, -- 282
		792, -- 282
		797, -- 282
		332, -- 282
		1, -- 282
		C_SEAM, -- 282
		0.9 -- 282
	) -- 282
	block( -- 283
		panelRoot, -- 283
		792, -- 283
		690, -- 283
		1, -- 283
		108, -- 283
		C_SEAM, -- 283
		0.9 -- 283
	) -- 283
	block( -- 284
		panelRoot, -- 284
		1123, -- 284
		690, -- 284
		1, -- 284
		108, -- 284
		C_SEAM, -- 284
		0.9 -- 284
	) -- 284
	label( -- 285
		panelRoot, -- 285
		FONT_R, -- 285
		10.5, -- 285
		Color(36, 73, 70, 107), -- 285
		806, -- 285
		712, -- 285
		0, -- 285
		2 -- 285
	).text = "王 梓" -- 285
	block( -- 286
		panelRoot, -- 286
		806, -- 286
		719, -- 286
		42, -- 286
		1, -- 286
		C_SEAM, -- 286
		0.55 -- 286
	) -- 286
	label( -- 292
		layer, -- 292
		FONT_B, -- 292
		26, -- 292
		C_DEEP, -- 292
		24, -- 292
		48, -- 292
		0, -- 292
		2.5 -- 292
	).text = "叁 · 引流" -- 292
	label( -- 293
		layer, -- 293
		FONT_R, -- 293
		16, -- 293
		Color(36, 73, 70, 184), -- 293
		150, -- 293
		47, -- 293
		0, -- 293
		1 -- 293
	).text = "八块田 · 每块三趟" -- 293
	label( -- 294
		layer, -- 294
		FONT_R, -- 294
		14, -- 294
		Color(36, 73, 70, 117), -- 294
		508, -- 294
		47, -- 294
		0, -- 294
		0 -- 294
	).text = "田" -- 294
	label( -- 295
		layer, -- 295
		FONT_R, -- 295
		14, -- 295
		Color(36, 73, 70, 117), -- 295
		1048, -- 295
		47, -- 295
		0, -- 295
		0 -- 295
	).text = "水量" -- 295
	local pourLb = label( -- 297
		layer, -- 297
		FONT_R, -- 297
		16, -- 297
		Color(36, 73, 70, 178), -- 297
		772, -- 297
		47, -- 297
		0, -- 297
		0.4 -- 297
	) -- 297
	local needLb = {} -- 300
	do -- 300
		local i = 0 -- 301
		while i < 8 do -- 301
			needLb[#needLb + 1] = label( -- 302
				layer, -- 302
				FONT_R, -- 302
				16, -- 302
				C_TEAL, -- 302
				0, -- 302
				0, -- 302
				1, -- 302
				0.5 -- 302
			) -- 302
			i = i + 1 -- 301
		end -- 301
	end -- 301
	local secLb = label( -- 304
		layer, -- 304
		FONT_B, -- 304
		14, -- 304
		C_DEEP, -- 304
		0, -- 304
		0, -- 304
		1, -- 304
		0.3 -- 304
	) -- 304
	local ABT_X = 940 -- 309
	local ABT_Y = 574 -- 309
	local ABT_W = 250 -- 309
	local ABT_H = 44 -- 309
	local ABT_BX = ABT_X + ABT_W - 92 -- 310
	local ABT_BY = ABT_Y + 7 -- 310
	local ABT_BW = 84 -- 310
	local ABT_BH = 30 -- 310
	local autoRoot = Node() -- 312
	autoRoot.size = Size(W, H) -- 313
	autoRoot.anchor = Vec2(0, 0) -- 314
	autoRoot.position = Vec2(0, 0) -- 315
	autoRoot.visible = false -- 316
	autoRoot:addTo(layer) -- 317
	block( -- 319
		autoRoot, -- 319
		ABT_X + 5, -- 319
		ABT_Y + 5, -- 319
		ABT_W, -- 319
		ABT_H, -- 319
		C_DEEP, -- 319
		0.9 -- 319
	) -- 319
	block( -- 320
		autoRoot, -- 320
		ABT_X, -- 320
		ABT_Y, -- 320
		ABT_W, -- 320
		ABT_H, -- 320
		C_PAPER2 -- 320
	) -- 320
	block( -- 321
		autoRoot, -- 321
		ABT_X, -- 321
		ABT_Y, -- 321
		ABT_W, -- 321
		1.2, -- 321
		C_DEEP -- 321
	) -- 321
	block( -- 322
		autoRoot, -- 322
		ABT_X, -- 322
		ABT_Y + ABT_H - 1.2, -- 322
		ABT_W, -- 322
		1.2, -- 322
		C_DEEP -- 322
	) -- 322
	block( -- 323
		autoRoot, -- 323
		ABT_X, -- 323
		ABT_Y, -- 323
		1.2, -- 323
		ABT_H, -- 323
		C_DEEP -- 323
	) -- 323
	block( -- 324
		autoRoot, -- 324
		ABT_X + ABT_W - 1.2, -- 324
		ABT_Y, -- 324
		1.2, -- 324
		ABT_H, -- 324
		C_DEEP -- 324
	) -- 324
	block( -- 325
		autoRoot, -- 325
		ABT_X + 3, -- 325
		ABT_Y + 3, -- 325
		6, -- 325
		ABT_H - 6, -- 325
		C_VERM -- 325
	) -- 325
	local abtFace = block( -- 326
		autoRoot, -- 326
		ABT_BX, -- 326
		ABT_BY, -- 326
		ABT_BW, -- 326
		ABT_BH, -- 326
		C_VERM -- 326
	) -- 326
	block( -- 327
		autoRoot, -- 327
		ABT_BX, -- 327
		ABT_BY, -- 327
		ABT_BW, -- 327
		1.8, -- 327
		C_DEEP -- 327
	) -- 327
	block( -- 328
		autoRoot, -- 328
		ABT_BX, -- 328
		ABT_BY + ABT_BH - 1.8, -- 328
		ABT_BW, -- 328
		1.8, -- 328
		C_DEEP -- 328
	) -- 328
	block( -- 329
		autoRoot, -- 329
		ABT_BX, -- 329
		ABT_BY, -- 329
		1.8, -- 329
		ABT_BH, -- 329
		C_DEEP -- 329
	) -- 329
	block( -- 330
		autoRoot, -- 330
		ABT_BX + ABT_BW - 1.8, -- 330
		ABT_BY, -- 330
		1.8, -- 330
		ABT_BH, -- 330
		C_DEEP -- 330
	) -- 330
	label( -- 331
		autoRoot, -- 331
		FONT_B, -- 331
		22, -- 331
		C_DEEP, -- 331
		ABT_X + 22, -- 331
		ABT_Y + 30, -- 331
		0, -- 331
		2 -- 331
	).text = "王梓在操作" -- 331
	label( -- 332
		autoRoot, -- 332
		FONT_B, -- 332
		19, -- 332
		C_PAPER2, -- 332
		ABT_BX + ABT_BW / 2, -- 332
		ABT_BY + 22, -- 332
		0.5, -- 332
		2 -- 332
	).text = "让我来" -- 332
	local hintLb = label( -- 333
		layer, -- 333
		FONT_R, -- 333
		13, -- 333
		Color(36, 73, 70, 230), -- 333
		810, -- 333
		748, -- 333
		0, -- 333
		0.4 -- 333
	) -- 333
	local clockLb = label( -- 334
		layer, -- 334
		FONT_B, -- 334
		14, -- 334
		C_INK, -- 334
		1108, -- 334
		712, -- 334
		1, -- 334
		1 -- 334
	) -- 334
	local pauseLb1 = label( -- 336
		layer, -- 336
		FONT_B, -- 336
		44, -- 336
		C_DEEP, -- 336
		640, -- 336
		396, -- 336
		0.5, -- 336
		8 -- 336
	) -- 336
	pauseLb1.text = "" -- 337
	local pauseLb2 = label( -- 338
		layer, -- 338
		FONT_R, -- 338
		18, -- 338
		Color(36, 73, 70, 153), -- 338
		640, -- 338
		440, -- 338
		0.5, -- 338
		1 -- 338
	) -- 338
	pauseLb2.text = "" -- 339
	local fields = {} -- 342
	local water = {} -- 343
	local dir = "d" -- 344
	local pendingQ = {} -- 345
	local len = LEN_0 -- 346
	local ditches = {} -- 347
	local ditchT = 0 -- 348
	local speed = SPD_0 -- 349
	local stuck = false -- 350
	local stun = 0 -- 351
	local acc = 0 -- 352
	local startDelay = START_DELAY -- 353
	local poured = 0 -- 354
	local done = 0 -- 355
	local t = 0 -- 356
	local hint = "" -- 357
	local hintT = 0 -- 358
	local flash = 0 -- 359
	local flashAt = nil -- 360
	local phase = "intro" -- 361
	local finished = false -- 362
	local paused = false -- 363
	local ptrX = -999 -- 364
	local ptrY = -999 -- 364
	local rx = 0 -- 365
	local ry = 0 -- 365
	local rInit = false -- 365
	local autoOn = opts.auto == true -- 366
	local wantBegin = false -- 367
	local wantRestart = false -- 368
	local overT = 0 -- 369
	local deadIdx = -1 -- 370
	local wantFinish = false -- 371
	local function reset() -- 374
		fields = __TS__ArrayMap( -- 375
			FIELD_DEF, -- 375
			function(____, f) return { -- 375
				cn = f.cn, -- 376
				c0 = f.c0, -- 376
				r0 = f.r0, -- 376
				c1 = f.c1, -- 376
				r1 = f.r1, -- 376
				lv = 0, -- 377
				timer = NEVER_GRACE, -- 377
				everWatered = false, -- 377
				refuseT = 0 -- 377
			} end -- 377
		) -- 377
		water = {{c = 14, r = 0}} -- 380
		while #water < len do -- 380
			water[#water + 1] = {c = 14, r = -1} -- 381
		end -- 381
		ditches = {} -- 382
		ditchT = 0 -- 383
		rInit = false -- 384
		dir = "d" -- 385
		pendingQ = {} -- 386
		len = LEN_0 -- 387
		speed = SPD_0 -- 388
		stuck = false -- 389
		stun = 0 -- 390
		acc = 0 -- 391
		startDelay = START_DELAY -- 392
		poured = 0 -- 393
		done = 0 -- 394
		t = 0 -- 395
		hint = "把水引进田口。撞岸会断尾。" -- 396
		hintT = 3.2 -- 397
		flash = 0 -- 398
		flashAt = nil -- 399
		phase = "play" -- 400
		paused = false -- 401
		finished = false -- 402
		spawnDitch() -- 403
		overT = 0 -- 404
		deadIdx = -1 -- 405
	end -- 374
	local function say(s, dur) -- 408
		hint = s -- 408
		hintT = dur -- 408
	end -- 408
	spawnDitch = function() -- 413
		if len >= LEN_MAX then -- 413
			return -- 414
		end -- 414
		if #ditches >= DITCH_MAX then -- 414
			return -- 415
		end -- 415
		local pool = {} -- 416
		for ____, r in ipairs(DITCH_ROWS) do -- 417
			do -- 417
				local c = 1 -- 418
				while c < COLS - 1 do -- 418
					do -- 418
						if not isCh(c, r) then -- 418
							goto __continue37 -- 419
						end -- 419
						if gateAt(c, r) ~= nil then -- 419
							goto __continue37 -- 420
						end -- 420
						if __TS__ArraySome( -- 420
							water, -- 421
							function(____, w) return w.c == c and w.r == r end -- 421
						) then -- 421
							goto __continue37 -- 421
						end -- 421
						if __TS__ArraySome( -- 421
							ditches, -- 422
							function(____, d) return d.c == c and d.r == r end -- 422
						) then -- 422
							goto __continue37 -- 422
						end -- 422
						pool[#pool + 1] = {c = c, r = r} -- 423
					end -- 423
					::__continue37:: -- 423
					c = c + 1 -- 418
				end -- 418
			end -- 418
		end -- 418
		if #pool == 0 then -- 418
			return -- 426
		end -- 426
		ditches[#ditches + 1] = pool[math.floor(math.random() * #pool) + 1] -- 427
	end -- 413
	local function clearDitches() -- 430
		ditches = {} -- 430
		ditchT = 0 -- 430
	end -- 430
	local function ditchTick(dt) -- 432
		if len >= LEN_MAX then -- 432
			if #ditches > 0 then -- 432
				clearDitches() -- 433
			end -- 433
			return -- 433
		end -- 433
		if #ditches >= DITCH_MAX then -- 433
			return -- 434
		end -- 434
		if #ditches == 0 then -- 434
			spawnDitch() -- 436
			ditchT = 0 -- 436
			return -- 436
		end -- 436
		ditchT = ditchT + dt -- 437
		while ditchT >= DITCH_T do -- 437
			ditchT = ditchT - DITCH_T -- 438
			spawnDitch() -- 438
		end -- 438
	end -- 432
	local function eatDitch(c, r) -- 441
		local idx = -1 -- 442
		do -- 442
			local i = 0 -- 443
			while i < #ditches do -- 443
				if ditches[i + 1].c == c and ditches[i + 1].r == r then -- 443
					idx = i -- 444
					break -- 444
				end -- 444
				i = i + 1 -- 443
			end -- 443
		end -- 443
		if idx < 0 then -- 443
			return -- 446
		end -- 446
		__TS__ArraySplice(ditches, idx, 1) -- 447
		ditchT = 0 -- 448
		if len < LEN_MAX then -- 448
			len = math.min(LEN_MAX, len + 1) -- 450
			say( -- 451
				((("捡到一股水，多带一格（" .. tostring(len)) .. " / ") .. tostring(LEN_MAX)) .. "）", -- 451
				2 -- 451
			) -- 451
			if len >= LEN_MAX then -- 451
				clearDitches() -- 452
			end -- 452
		end -- 452
	end -- 441
	local function pourInto(f) -- 456
		if f.lv >= NEED then -- 456
			return -- 457
		end -- 457
		f.lv = f.lv + 1 -- 458
		f.everWatered = true -- 459
		poured = poured + 1 -- 460
		Audio:play(THUD) -- 461
		if f.lv >= NEED then -- 461
			f.timer = math.huge -- 463
			done = done + 1 -- 464
			speed = math.min(SPD_MAX, SPD_0 + done * SPD_STEP) -- 465
			say(f.cn .. " 熟了。", 2) -- 466
			if done >= #FIELD_DEF then -- 466
				phase = "win" -- 467
				overT = 0 -- 467
			end -- 467
		else -- 467
			f.timer = WIN_KEEP -- 469
			say( -- 470
				((((f.cn .. " 吃到一趟（") .. tostring(f.lv)) .. " / 3），下次要 ") .. tostring(NEED_LEN[f.lv + 1])) .. " 格", -- 470
				1.8 -- 471
			) -- 471
		end -- 471
	end -- 456
	local function refuse(f) -- 475
		if f.refuseT > 0 then -- 475
			return -- 476
		end -- 476
		f.refuseT = 0.9 -- 477
		Audio:play(SOUR) -- 478
		say( -- 479
			((((("水不够。" .. f.cn) .. " 要 ") .. tostring(NEED_LEN[f.lv + 1])) .. " 格，你只有 ") .. tostring(len)) .. " 格。", -- 479
			2.2 -- 479
		) -- 479
	end -- 475
	local function breach(h) -- 482
		stuck = true -- 483
		flash = 0.45 -- 484
		flashAt = h -- 485
		Audio:play(SOUR) -- 486
		if len <= 1 then -- 486
			stun = STUN -- 488
			say("水见底了，卡住了半拍。", 2.2) -- 489
		else -- 489
			len = math.max(1, len - CUT) -- 491
			while #water > len do -- 491
				table.remove(water) -- 492
			end -- 492
			say( -- 493
				((("水头撞岸了，断掉两格（" .. tostring(len)) .. " / ") .. tostring(LEN_MAX)) .. "）", -- 493
				2.2 -- 493
			) -- 493
		end -- 493
	end -- 482
	local function enqueue(d) -- 501
		if d == OPP[dir] then -- 501
			return -- 502
		end -- 502
		local last = #pendingQ > 0 and pendingQ[#pendingQ] or dir -- 503
		if d == last then -- 503
			return -- 504
		end -- 504
		if #pendingQ >= 2 then -- 504
			table.remove(pendingQ, 1) -- 505
		end -- 505
		pendingQ[#pendingQ + 1] = d -- 506
	end -- 501
	local function step() -- 509
		if autoOn then -- 509
			local ad = autoDir() -- 511
			if ad ~= nil then -- 511
				enqueue(ad) -- 512
			end -- 512
		end -- 512
		if #pendingQ > 0 then -- 512
			local d = table.remove(pendingQ, 1) -- 516
			if d ~= OPP[dir] then -- 516
				dir = d -- 517
			end -- 517
		end -- 517
		local h = water[1] -- 520
		local v = DIRV[dir] -- 521
		local nc = h.c + v.c -- 522
		local nr = h.r + v.r -- 522
		if not isCh(nc, nr) then -- 522
			breach(h) -- 524
			return -- 524
		end -- 524
		__TS__ArrayUnshift(water, {c = nc, r = nr}) -- 526
		while #water > len do -- 526
			table.remove(water) -- 527
		end -- 527
		eatDitch(nc, nr) -- 528
		local hit = {} -- 531
		for ____, s in ipairs(water) do -- 532
			do -- 532
				local g = gateAt(s.c, s.r) -- 533
				if g == nil or __TS__ArrayIndexOf(hit, g.f) >= 0 then -- 533
					goto __continue82 -- 534
				end -- 534
				local f = fields[g.f + 1] -- 535
				if f == nil or f.lv >= NEED then -- 535
					goto __continue82 -- 536
				end -- 536
				hit[#hit + 1] = g.f -- 537
				if len < RESET_LEN[f.lv + 1] then -- 537
					refuse(f) -- 538
					goto __continue82 -- 538
				end -- 538
				if len < NEED_LEN[f.lv + 1] then -- 538
					f.timer = WIN_KEEP -- 540
					say( -- 541
						((((f.cn .. " 续了一趟（") .. tostring(len)) .. " 格），升档要 ") .. tostring(NEED_LEN[f.lv + 1])) .. " 格", -- 541
						1.8 -- 542
					) -- 542
					goto __continue82 -- 543
				end -- 543
				pourInto(f) -- 545
				if phase ~= "play" then -- 545
					return -- 546
				end -- 546
			end -- 546
			::__continue82:: -- 546
		end -- 546
	end -- 509
	autoDir = function() -- 554
		local h = water[1] -- 555
		local function key(c, r) -- 556
			return (tostring(c) .. ",") .. tostring(r) -- 556
		end -- 556
		local dist = __TS__New(Map) -- 557
		local first = __TS__New(Map) -- 558
		local qc = {h.c} -- 559
		local qr = {h.r} -- 560
		dist:set( -- 561
			key(h.c, h.r), -- 561
			0 -- 561
		) -- 561
		do -- 561
			local qi = 0 -- 562
			while qi < #qc do -- 562
				local c = qc[qi + 1] -- 563
				local r = qr[qi + 1] -- 563
				local dirs = {"u", "d", "l", "r"} -- 564
				for ____, k in ipairs(dirs) do -- 565
					do -- 565
						if c == h.c and r == h.r and k == OPP[dir] then -- 565
							goto __continue93 -- 566
						end -- 566
						local v = DIRV[k] -- 567
						local nc = c + v.c -- 568
						local nr = r + v.r -- 568
						if not isCh(nc, nr) then -- 568
							goto __continue93 -- 569
						end -- 569
						local kk = key(nc, nr) -- 570
						if dist:has(kk) then -- 570
							goto __continue93 -- 571
						end -- 571
						dist:set( -- 572
							kk, -- 572
							dist:get(key(c, r)) + 1 -- 572
						) -- 572
						first:set( -- 573
							kk, -- 573
							dist:get(key(c, r)) == 0 and k or first:get(key(c, r)) -- 573
						) -- 573
						qc[#qc + 1] = nc -- 574
						qr[#qr + 1] = nr -- 575
					end -- 575
					::__continue93:: -- 575
				end -- 575
				qi = qi + 1 -- 562
			end -- 562
		end -- 562
		local best = nil -- 580
		local bestScore = -1000000000 -- 581
		for ____, f in ipairs(fields) do -- 582
			do -- 582
				if f.lv >= NEED then -- 582
					goto __continue98 -- 583
				end -- 583
				if len < NEED_LEN[f.lv + 1] then -- 583
					goto __continue98 -- 584
				end -- 584
				for ____, g in ipairs(GATES) do -- 585
					do -- 585
						if g.f ~= __TS__ArrayIndexOf(fields, f) then -- 585
							goto __continue101 -- 586
						end -- 586
						local kk = key(g.c, g.r) -- 587
						if not dist:has(kk) then -- 587
							goto __continue101 -- 588
						end -- 588
						local d = dist:get(kk) -- 589
						if d == 0 then -- 589
							goto __continue101 -- 590
						end -- 590
						local tm = f.timer == math.huge and NEVER_GRACE or f.timer -- 591
						local score = NEVER_GRACE - tm - d * 1.6 -- 592
						if score > bestScore then -- 592
							bestScore = score -- 593
							best = first:get(kk) -- 593
						end -- 593
					end -- 593
					::__continue101:: -- 593
				end -- 593
			end -- 593
			::__continue98:: -- 593
		end -- 593
		if best ~= nil then -- 593
			return best -- 596
		end -- 596
		if len < LEN_MAX and #ditches > 0 then -- 596
			local bd = 1000000000 -- 600
			local bk = nil -- 601
			for ____, d in ipairs(ditches) do -- 602
				do -- 602
					local kk = key(d.c, d.r) -- 603
					if not dist:has(kk) then -- 603
						goto __continue110 -- 604
					end -- 604
					local dd = dist:get(kk) -- 605
					if dd < bd then -- 605
						bd = dd -- 606
						bk = first:get(kk) -- 606
					end -- 606
				end -- 606
				::__continue110:: -- 606
			end -- 606
			if bk ~= nil and bd > 0 then -- 606
				return bk -- 608
			end -- 608
		end -- 608
		local v = DIRV[dir] -- 612
		if isCh(h.c + v.c, h.r + v.r) then -- 612
			return dir -- 613
		end -- 613
		for ____, k in ipairs({"u", "d", "l", "r"}) do -- 614
			do -- 614
				if k == OPP[dir] then -- 614
					goto __continue116 -- 615
				end -- 615
				local w = DIRV[k] -- 616
				if isCh(h.c + w.c, h.r + w.r) then -- 616
					return k -- 617
				end -- 617
			end -- 617
			::__continue116:: -- 617
		end -- 617
		return nil -- 619
	end -- 554
	local function press(d) -- 622
		if phase == "intro" then -- 622
			wantBegin = true -- 623
			return -- 623
		end -- 623
		if phase ~= "play" or paused then -- 623
			return -- 624
		end -- 624
		if stuck then -- 624
			if stun > 0 then -- 624
				enqueue(d) -- 627
				return -- 627
			end -- 627
			local h = water[1] -- 628
			local v = DIRV[d] -- 628
			if isCh(h.c + v.c, h.r + v.r) and d ~= OPP[dir] then -- 628
				dir = d -- 630
				stuck = false -- 630
				acc = 0 -- 630
				stun = 0 -- 630
				pendingQ = {} -- 630
			end -- 630
			return -- 632
		end -- 632
		enqueue(d) -- 634
	end -- 622
	local function tick(dt) -- 638
		if phase == "win" or phase == "lose" then -- 638
			overT = overT + dt -- 639
			return -- 639
		end -- 639
		if phase ~= "play" then -- 639
			return -- 640
		end -- 640
		t = t + dt -- 641
		if hintT > 0 then -- 641
			hintT = hintT - dt -- 642
		end -- 642
		if flash > 0 then -- 642
			flash = flash - dt -- 643
		end -- 643
		for ____, f in ipairs(fields) do -- 644
			if f.refuseT > 0 then -- 644
				f.refuseT = f.refuseT - dt -- 644
			end -- 644
		end -- 644
		if startDelay > 0 then -- 644
			startDelay = startDelay - dt -- 646
			return -- 646
		end -- 646
		ditchTick(dt) -- 648
		if stun > 0 then -- 648
			stun = stun - dt -- 651
		else -- 651
			acc = acc + dt -- 653
			local per = 1 / speed -- 654
			while acc >= per do -- 654
				acc = acc - per -- 656
				step() -- 657
				if phase ~= "play" then -- 657
					break -- 658
				end -- 658
			end -- 658
		end -- 658
		do -- 658
			local i = 0 -- 663
			while i < #fields do -- 663
				do -- 663
					local f = fields[i + 1] -- 664
					if f.lv >= NEED then -- 664
						goto __continue140 -- 665
					end -- 665
					f.timer = f.timer - dt -- 666
					if f.timer <= 0 then -- 666
						if f.lv == 0 then -- 666
							phase = "lose" -- 668
							overT = 0 -- 668
							deadIdx = i -- 668
							return -- 668
						end -- 668
						f.lv = f.lv - 1 -- 669
						poured = math.max(0, poured - 1) -- 672
						f.timer = f.lv == 0 and DRY_GRACE or WIN_KEEP -- 673
					end -- 673
				end -- 673
				::__continue140:: -- 673
				i = i + 1 -- 663
			end -- 663
		end -- 663
	end -- 638
	local function cw(c) -- 679
		return OX + c * G -- 679
	end -- 679
	local function ch(r) -- 680
		return OY + r * G -- 680
	end -- 680
	local function smoothHead(dt) -- 684
		local h0 = water[1] -- 685
		if h0 == nil then -- 685
			return -- 686
		end -- 686
		local tx = OX + h0.c * G -- 687
		local ty = OY + h0.r * G -- 688
		if not rInit or math.abs(rx - tx) > G * 3 or math.abs(ry - ty) > G * 3 then -- 688
			rx = tx -- 691
			ry = ty -- 691
			rInit = true -- 691
			return -- 692
		end -- 692
		local k = math.min(1, dt * 16) -- 694
		rx = rx + (tx - rx) * k -- 695
		ry = ry + (ty - ry) * k -- 696
	end -- 684
	local function draw() -- 699
		dn:clear() -- 700
		for ____, f in ipairs(fields) do -- 703
			do -- 703
				if f.lv <= 0 then -- 703
					goto __continue150 -- 704
				end -- 704
				local x = cw(f.c0) -- 705
				local y = ch(f.r0) -- 705
				local w = (f.c1 - f.c0 + 1) * G -- 706
				local h = (f.r1 - f.r0 + 1) * G -- 706
				local col = f.lv >= NEED and C_LV3 or (f.lv == 2 and C_LV2 or C_LV1) -- 707
				dn:drawRect( -- 708
					Rect(x, H - y - h, w, h), -- 708
					col, -- 708
					0 -- 708
				) -- 708
			end -- 708
			::__continue150:: -- 708
		end -- 708
		for ____, f in ipairs(fields) do -- 713
			do -- 713
				if f.lv <= 0 then -- 713
					goto __continue153 -- 714
				end -- 714
				local x = cw(f.c0) -- 715
				local y = ch(f.r0) -- 715
				local w = (f.c1 - f.c0 + 1) * G -- 716
				local h = (f.r1 - f.r0 + 1) * G -- 716
				if f.lv == 1 then -- 716
					do -- 716
						local r = 1 -- 718
						while r <= 3 do -- 718
							local ly = y + h * r / 4 -- 719
							dn:drawSegment( -- 720
								Vec2(x + 6, H - ly), -- 720
								Vec2(x + w - 6, H - ly), -- 720
								1.2, -- 720
								Color(58, 92, 88, 46) -- 720
							) -- 720
							r = r + 1 -- 718
						end -- 718
					end -- 718
					do -- 718
						local c = 1 -- 722
						while c <= 4 do -- 722
							local lx = x + w * c / 5 -- 723
							local ly = y + h * (c % 2 == 0 and 0.34 or 0.66) -- 724
							dn:drawSegment( -- 725
								Vec2(lx, H - (ly + 5)), -- 725
								Vec2(lx - 9, H - (ly - 3)), -- 725
								1.6, -- 725
								Color(58, 92, 88, 38) -- 725
							) -- 725
							c = c + 1 -- 722
						end -- 722
					end -- 722
				else -- 722
					local rows = 4 -- 728
					local step = f.lv >= NEED and 14 or 18 -- 729
					local col = f.lv >= NEED and Color(126, 112, 56, 104) or Color(52, 86, 74, 92) -- 730
					local tall = f.lv >= NEED and 5 or 4 -- 731
					do -- 731
						local r = 0 -- 732
						while r < rows do -- 732
							local ly = y + h * (r + 0.5) / rows -- 733
							do -- 733
								local lx = x + 8 -- 734
								while lx < x + w - 8 do -- 734
									dn:drawSegment( -- 735
										Vec2(lx, H - (ly + tall)), -- 735
										Vec2(lx, H - (ly - tall)), -- 735
										1.5, -- 735
										col -- 735
									) -- 735
									lx = lx + step -- 734
								end -- 734
							end -- 734
							r = r + 1 -- 732
						end -- 732
					end -- 732
				end -- 732
			end -- 732
			::__continue153:: -- 732
		end -- 732
		for ____, f in ipairs(fields) do -- 743
			do -- 743
				if f.lv >= NEED then -- 743
					goto __continue166 -- 744
				end -- 744
				local x = cw(f.c0) -- 745
				local y = ch(f.r0) -- 745
				local w = (f.c1 - f.c0 + 1) * G -- 746
				local h = (f.r1 - f.r0 + 1) * G -- 746
				local base = f.lv == 2 and C_LV2 or C_LV1 -- 747
				if f.lv > 0 then -- 747
					local remain = math.min( -- 749
						1, -- 749
						math.max(0, f.timer / WIN_KEEP) -- 749
					) -- 749
					if remain >= 0.5 then -- 749
						goto __continue166 -- 750
					end -- 750
					local t2 = math.max(2, (0.5 - remain) / 0.5 * 9) -- 751
					local dry = mixColor(base, C_GOLD, 0.5) -- 752
					dn:drawRect( -- 753
						Rect(x, H - y - t2, w, t2), -- 753
						dry, -- 753
						0 -- 753
					) -- 753
					dn:drawRect( -- 754
						Rect(x, H - y - h, w, t2), -- 754
						dry, -- 754
						0 -- 754
					) -- 754
					dn:drawRect( -- 755
						Rect(x, H - y - h, t2, h), -- 755
						dry, -- 755
						0 -- 755
					) -- 755
					dn:drawRect( -- 756
						Rect(x + w - t2, H - y - h, t2, h), -- 756
						dry, -- 756
						0 -- 756
					) -- 756
					local t3 = t2 * 0.52 -- 757
					local deep2 = mixColor( -- 758
						mixColor(base, C_SAND, 0.7), -- 758
						C_GOLD, -- 758
						0.3 -- 758
					) -- 758
					dn:drawRect( -- 759
						Rect(x, H - y - t3, w, t3), -- 759
						deep2, -- 759
						0 -- 759
					) -- 759
					dn:drawRect( -- 760
						Rect(x, H - y - h, w, t3), -- 760
						deep2, -- 760
						0 -- 760
					) -- 760
					dn:drawRect( -- 761
						Rect(x, H - y - h, t3, h), -- 761
						deep2, -- 761
						0 -- 761
					) -- 761
					dn:drawRect( -- 762
						Rect(x + w - t3, H - y - h, t3, h), -- 762
						deep2, -- 762
						0 -- 762
					) -- 762
					if remain < 0.32 then -- 762
						dn:drawRect( -- 764
							Rect(x + 2.5, H - y - h + 2.5, w - 5, h - 5), -- 764
							Color(0, 0, 0, 0), -- 764
							1.6, -- 764
							Color(C_GOLD.r, C_GOLD.g, C_GOLD.b, 242) -- 765
						) -- 765
					end -- 765
				elseif f.everWatered then -- 765
					local remain = math.min( -- 768
						1, -- 768
						math.max(0, f.timer / DRY_GRACE) -- 768
					) -- 768
					local tint = mixColor(C_SAND, C_GOLD, 0.55) -- 769
					dn:drawRect( -- 770
						Rect(x, H - y - h, w, h), -- 770
						Color( -- 770
							tint.r, -- 770
							tint.g, -- 770
							tint.b, -- 770
							math.floor(255 * (0.1 + 0.26 * (1 - remain)) + 0.5) -- 770
						), -- 770
						0 -- 770
					) -- 770
					if remain < 0.5 then -- 770
						dn:drawRect( -- 772
							Rect(x + 2.5, H - y - h + 2.5, w - 5, h - 5), -- 772
							Color(0, 0, 0, 0), -- 772
							1.8, -- 772
							Color(C_GOLD.r, C_GOLD.g, C_GOLD.b, 242) -- 773
						) -- 773
					end -- 773
				end -- 773
			end -- 773
			::__continue166:: -- 773
		end -- 773
		local urgent = -1 -- 783
		secLb.text = "" -- 784
		do -- 784
			local i = 0 -- 785
			while i < #fields do -- 785
				do -- 785
					local f = fields[i + 1] -- 786
					if f.lv >= NEED then -- 786
						goto __continue175 -- 787
					end -- 787
					if urgent < 0 or f.timer < fields[urgent + 1].timer then -- 787
						urgent = i -- 788
					end -- 788
				end -- 788
				::__continue175:: -- 788
				i = i + 1 -- 785
			end -- 785
		end -- 785
		do -- 785
			local i = 0 -- 790
			while i < #fields do -- 790
				do -- 790
					local f = fields[i + 1] -- 791
					local x = cw(f.c0) -- 792
					local y = ch(f.r0) -- 792
					local w = (f.c1 - f.c0 + 1) * G -- 793
					local h = (f.r1 - f.r0 + 1) * G -- 793
					if f.lv >= NEED then -- 793
						needLb[i + 1].text = "" -- 794
						goto __continue179 -- 794
					end -- 794
					local span = f.lv > 0 and WIN_KEEP or (f.everWatered and DRY_GRACE or NEVER_GRACE) -- 796
					local remain = math.min( -- 797
						1, -- 797
						math.max(0, f.timer / span) -- 797
					) -- 797
					local dryBack = f.lv == 0 and f.everWatered -- 798
					local never = f.lv == 0 and not f.everWatered -- 799
					local bx = x + 10 -- 801
					local by = y + 13 -- 801
					local bw = w - 20 -- 801
					local bh = 7 -- 801
					dn:drawRect( -- 802
						Rect(bx, H - by - bh, bw, bh), -- 802
						Color(23, 51, 48, never and 61 or 112), -- 802
						0 -- 802
					) -- 802
					local col = never and mixColor(C_PAPER, C_DEEP, 0.44) or (dryBack and mixColor(C_SAND, C_GOLD, 0.55) or mixColor( -- 803
						Color(243, 234, 211, 255), -- 805
						C_SAND, -- 805
						0.28 -- 805
					)) -- 805
					if remain < 0.3 then -- 805
						col = C_GOLD -- 806
					end -- 806
					dn:drawRect( -- 807
						Rect( -- 807
							bx + 1, -- 807
							H - by - bh + 1, -- 807
							math.max(0, (bw - 2) * remain), -- 807
							bh - 2 -- 807
						), -- 807
						col, -- 807
						0 -- 807
					) -- 807
					do -- 807
						local sx = bx + 22 -- 808
						while sx < bx + bw - 1 do -- 808
							dn:drawRect( -- 809
								Rect(sx, H - by - bh + 1.5, 1, bh - 3), -- 809
								Color(23, 51, 48, 38), -- 809
								0 -- 809
							) -- 809
							sx = sx + 22 -- 808
						end -- 808
					end -- 808
					dn:drawRect( -- 811
						Rect(bx + 0.5, H - by - bh + 0.5, bw - 1, bh - 1), -- 811
						Color(0, 0, 0, 0), -- 811
						1, -- 811
						Color(36, 73, 70, 87) -- 812
					) -- 812
					if i == urgent and remain < 0.55 then -- 812
						local tw = 34 -- 816
						local tx2 = math.max(bx + (bw - 2) * remain + 4, bx + bw - tw) -- 817
						local blink = remain < 0.16 and 0.4 + 0.6 * math.abs(math.sin(t * 5.5)) or 0.92 -- 818
						dn:drawRect( -- 819
							Rect(tx2, H - by - bh - 2 - 14, tw, 14), -- 819
							Color(243, 234, 211, 224), -- 819
							0 -- 819
						) -- 819
						secLb.text = tostring(math.ceil(f.timer)) .. "s" -- 820
						secLb.position = Vec2(tx2 + tw - 3, H - (by + bh + 2 + 13) + 14) -- 821
						secLb.color = Color( -- 822
							23, -- 822
							51, -- 822
							48, -- 822
							math.floor(255 * blink + 0.5) -- 822
						) -- 822
					end -- 822
					do -- 822
						local k = 0 -- 826
						while k < NEED do -- 826
							local px2 = x + 11 + k * 8 -- 827
							local py2 = y + 24 -- 827
							if k < f.lv then -- 827
								dn:drawRect( -- 829
									Rect(px2, H - py2 - 6, 6, 6), -- 829
									C_GOLD, -- 829
									1, -- 829
									Color(36, 73, 70, 56) -- 829
								) -- 829
							else -- 829
								dn:drawRect( -- 831
									Rect(px2, H - py2 - 6, 6, 6), -- 831
									Color(0, 0, 0, 0), -- 831
									1, -- 831
									Color(23, 51, 48, 87) -- 831
								) -- 831
							end -- 831
							k = k + 1 -- 826
						end -- 826
					end -- 826
					local n = NEED_LEN[f.lv + 1] -- 836
					local ok = len >= n -- 837
					needLb[i + 1].text = "需 " .. tostring(n) -- 838
					needLb[i + 1].color = ok and C_TEAL or Color(23, 51, 48, 140) -- 839
					needLb[i + 1].position = Vec2(x + w - 12, H - (y + h - 10) + 16) -- 840
				end -- 840
				::__continue179:: -- 840
				i = i + 1 -- 790
			end -- 790
		end -- 790
		for ____, g in ipairs(GATES) do -- 846
			do -- 846
				local f = fields[g.f + 1] -- 847
				if f == nil then -- 847
					goto __continue189 -- 848
				end -- 848
				local x = cw(g.c) -- 849
				local y = ch(g.r) -- 849
				local full = f.lv >= NEED -- 850
				local west = g.side == "w" -- 851
				local bx = west and x - 2 or x + G - 2 -- 854
				dn:drawRect( -- 855
					Rect(bx, H - y - G + 4, 4, G - 8), -- 855
					full and C_GOLD or C_DEEP, -- 855
					0 -- 855
				) -- 855
				dn:drawRect( -- 856
					Rect(bx, H - y - G + 4, 1, G - 8), -- 856
					Color(36, 73, 70, 128), -- 856
					0 -- 856
				) -- 856
				dn:drawRect( -- 857
					Rect(bx - 1, H - y - G + 3, 6, 2), -- 857
					Color(23, 51, 48, 128), -- 857
					0 -- 857
				) -- 857
				dn:drawRect( -- 858
					Rect(bx - 1, H - y - 5, 6, 2), -- 858
					Color(23, 51, 48, 128), -- 858
					0 -- 858
				) -- 858
				local okLen = len >= NEED_LEN[f.lv + 1] -- 861
				local fx = west and x - 13 or x + G + 1 -- 862
				local fy = y + G / 2 - 8 -- 863
				local fc = full and mixColor(C_GOLD, C_PAPER, 0.3) or (okLen and mixColor(C_TEAL, C_PAPER, 0.46) or Color(23, 51, 48, 148)) -- 864
				dn:drawRect( -- 867
					Rect(fx, H - fy - 16, 13, 16), -- 867
					fc, -- 867
					1, -- 867
					Color(36, 73, 70, 56) -- 867
				) -- 867
				if not full and not okLen then -- 867
					local a = f.refuseT > 0 and math.min( -- 869
						1, -- 869
						math.max(0, f.refuseT / 0.9) -- 869
					) or 0 -- 869
					dn:drawRect( -- 870
						Rect(fx + 2, H - fy - 9, 9, 2), -- 870
						Color( -- 871
							243, -- 871
							234, -- 871
							211, -- 871
							math.floor(255 * (a > 0 and 0.45 + 0.55 * a or 0.42) + 0.5) -- 871
						), -- 871
						0 -- 871
					) -- 871
				end -- 871
			end -- 871
			::__continue189:: -- 871
		end -- 871
		for ____, d in ipairs(ditches) do -- 876
			local x = cw(d.c) + 2 -- 877
			local y = ch(d.r) + 8 -- 877
			local w = G - 4 -- 878
			local h = 13 -- 878
			dn:drawRect( -- 879
				Rect(x, H - y - h, w, h), -- 879
				Color(23, 51, 48, 66), -- 879
				0 -- 879
			) -- 879
			dn:drawRect( -- 880
				Rect(x + 2, H - y - h + 2.5, w - 4, h - 5), -- 880
				Color(237, 227, 200, 77), -- 880
				0 -- 880
			) -- 880
			dn:drawRect( -- 881
				Rect(x + 5, H - y - h + 4.5, w - 12, 1.6), -- 881
				Color(237, 227, 200, 168), -- 881
				0 -- 881
			) -- 881
			dn:drawRect( -- 882
				Rect(x + 7, H - y - h + 7.5, w - 17, 1.4), -- 882
				Color(237, 227, 200, 140), -- 882
				0 -- 882
			) -- 882
			dn:drawRect( -- 883
				Rect(x, H - y - h, 2, h), -- 883
				Color(23, 51, 48, 92), -- 883
				0 -- 883
			) -- 883
			dn:drawRect( -- 884
				Rect(x + w - 2, H - y - h, 2, h), -- 884
				Color(23, 51, 48, 92), -- 884
				0 -- 884
			) -- 884
		end -- 884
		if #water >= 2 then -- 884
			do -- 884
				local i = #water - 1 -- 890
				while i >= 1 do -- 890
					do -- 890
						local a0 = water[i + 1] -- 891
						local a1 = water[i] -- 891
						if a0.r < 0 or a1.r < 0 then -- 891
							goto __continue197 -- 892
						end -- 892
						local t2 = #water <= 2 and 1 or (i - 1) / (#water - 1) -- 893
						local w = G * (0.62 - 0.46 * t2) -- 894
						local al = math.floor(255 * (0.92 - 0.42 * t2) + 0.5) -- 895
						local fromX = i == 1 and rInit and rx + G / 2 or cw(a1.c) + G / 2 -- 896
						local fromY = i == 1 and rInit and ry + G / 2 or ch(a1.r) + G / 2 -- 897
						dn:drawSegment( -- 898
							Vec2( -- 899
								cw(a0.c) + G / 2, -- 899
								H - (ch(a0.r) + G / 2) -- 899
							), -- 899
							Vec2(fromX, H - fromY), -- 900
							math.max(1.4, w / 2), -- 901
							Color(C_TEAL.r, C_TEAL.g, C_TEAL.b, al) -- 901
						) -- 901
					end -- 901
					::__continue197:: -- 901
					i = i - 1 -- 890
				end -- 890
			end -- 890
		end -- 890
		local hd = water[1] -- 908
		if hd ~= nil and hd.r >= 0 then -- 908
			local hx = (rInit and rx or cw(hd.c)) + G / 2 -- 910
			local hy = (rInit and ry or ch(hd.r)) + G / 2 -- 910
			local R = G * 0.4 -- 911
			dn:drawRect( -- 912
				Rect(hx - R, H - hy - R, R * 2, R * 2), -- 912
				C_DEEP, -- 912
				0 -- 912
			) -- 912
			dn:drawRect( -- 913
				Rect(hx - R * 0.55, H - hy - R * 0.3 - 4, 4, 4), -- 913
				Color(252, 247, 232, 217), -- 913
				0 -- 913
			) -- 913
			if len <= 1 then -- 913
				local ga = math.floor(255 * (0.35 + 0.45 * math.abs(math.sin(t * 6))) + 0.5) -- 917
				dn:drawRect( -- 918
					Rect(hx - R - 6, H - hy - R - 6, (R + 6) * 2, (R + 6) * 2), -- 918
					Color(0, 0, 0, 0), -- 919
					2.4, -- 919
					Color(C_GOLD.r, C_GOLD.g, C_GOLD.b, ga) -- 919
				) -- 919
			end -- 919
		end -- 919
		if flash > 0 and flashAt ~= nil then -- 919
			local a = math.floor(200 * (flash / 0.45) + 0.5) -- 925
			dn:drawRect( -- 926
				Rect( -- 927
					cw(flashAt.c) - 2, -- 927
					H - ch(flashAt.r) - G - 2, -- 927
					G + 4, -- 927
					G + 4 -- 927
				), -- 927
				Color(0, 0, 0, 0), -- 928
				2.4, -- 928
				Color(163, 59, 42, a) -- 928
			) -- 928
		end -- 928
		local sx = 1088 -- 933
		local sw = 20 -- 933
		local sg = 28 -- 933
		do -- 933
			local i = 0 -- 934
			while i < LEN_MAX do -- 934
				local x = sx + i * sg -- 935
				local y = 30 -- 935
				local hh = 15 -- 935
				local fill = i < len and (i < 2 and Color(56, 96, 90, 255) or C_TEAL) or Color(36, 73, 70, 16) -- 936
				dn:drawRect( -- 939
					Rect(x, H - y - hh, sw, hh), -- 939
					fill, -- 939
					1, -- 939
					Color(36, 73, 70, i < len and 77 or 51) -- 940
				) -- 940
				i = i + 1 -- 934
			end -- 934
		end -- 934
		dn:drawSegment( -- 942
			Vec2(sx + 2 * sg - 4, H - 14), -- 942
			Vec2(sx + 2 * sg - 4, H - 37), -- 942
			0.7, -- 942
			C_GOLD -- 942
		) -- 942
		if phase == "win" then -- 942
			do -- 942
				local i = 0 -- 946
				while i < #fields do -- 946
					do -- 946
						local k = math.min( -- 947
							1, -- 947
							math.max(0, (overT - i * 0.06) / 0.18) -- 947
						) -- 947
						if k <= 0 then -- 947
							goto __continue206 -- 948
						end -- 948
						local f = fields[i + 1] -- 949
						local x = cw(f.c0) -- 950
						local y = ch(f.r0) -- 950
						local w = (f.c1 - f.c0 + 1) * G -- 951
						local h = (f.r1 - f.r0 + 1) * G -- 951
						dn:drawRect( -- 952
							Rect(x, H - y - h, w, h), -- 952
							Color( -- 953
								252, -- 953
								247, -- 953
								232, -- 953
								math.floor(102 * (1 - k) + 0.5) -- 953
							), -- 953
							0 -- 953
						) -- 953
						dn:drawRect( -- 954
							Rect(x + 1.5, H - y - h + 1.5, w - 3, h - 3), -- 954
							Color(0, 0, 0, 0), -- 955
							3, -- 955
							Color( -- 955
								C_GOLD.r, -- 955
								C_GOLD.g, -- 955
								C_GOLD.b, -- 955
								math.floor(235 * k + 0.5) -- 955
							) -- 955
						) -- 955
					end -- 955
					::__continue206:: -- 955
					i = i + 1 -- 946
				end -- 946
			end -- 946
		end -- 946
		if phase == "lose" and deadIdx >= 0 then -- 946
			local f = fields[deadIdx + 1] -- 961
			local x = cw(f.c0) -- 962
			local y = ch(f.r0) -- 962
			local w = (f.c1 - f.c0 + 1) * G -- 963
			local h = (f.r1 - f.r0 + 1) * G -- 963
			local dry = mixColor(C_SEAM, C_GOLD, 0.45) -- 964
			dn:drawRect( -- 965
				Rect(x, H - y - h, w, h), -- 965
				Color(dry.r, dry.g, dry.b, 133), -- 965
				0 -- 965
			) -- 965
			dn:drawRect( -- 966
				Rect(x, H - y - h, w, h), -- 966
				Color(23, 51, 48, 26), -- 966
				0 -- 966
			) -- 966
			dn:drawRect( -- 967
				Rect(x + 1.5, H - y - h + 1.5, w - 3, h - 3), -- 967
				Color(0, 0, 0, 0), -- 968
				3, -- 968
				Color(23, 51, 48, 179) -- 968
			) -- 968
		end -- 968
		local px = 540 -- 972
		do -- 972
			local i = 0 -- 973
			while i < 8 do -- 973
				local f = fields[i + 1] -- 974
				local x = px + i * 26 -- 975
				local y = 30 -- 975
				local w = 19 -- 975
				local hh = 15 -- 975
				local col = f.lv > 0 and (f.lv >= NEED and C_LV3 or (f.lv == 2 and C_LV2 or C_LV1)) or C_EMPTY -- 976
				dn:drawRect( -- 977
					Rect(x, H - y - hh, w, hh), -- 977
					col, -- 977
					1, -- 977
					Color(36, 73, 70, f.lv >= 3 and 117 or 61) -- 978
				) -- 978
				if f.lv > 0 and f.lv < NEED and f.timer / WIN_KEEP < 0.34 then -- 978
					dn:drawRect( -- 981
						Rect(x + w - 5, H - y - hh, 4, 4), -- 981
						C_GOLD, -- 981
						0 -- 981
					) -- 981
				end -- 981
				i = i + 1 -- 973
			end -- 973
		end -- 973
		autoRoot.visible = autoOn and phase == "play" -- 985
		if autoOn then -- 985
			local over = ptrX >= ABT_X and ptrX <= ABT_X + ABT_W and ptrY >= ABT_Y and ptrY <= ABT_Y + ABT_H -- 987
			abtFace.color = over and C_DEEP or C_VERM -- 988
		end -- 988
		if paused then -- 988
			dn:drawRect( -- 993
				Rect(0, 0, W, H), -- 993
				Color(237, 227, 200, 140), -- 993
				0 -- 993
			) -- 993
			pauseLb1.text = "暂 停" -- 994
			pauseLb2.text = "按 Esc 继续" -- 995
		else -- 995
			pauseLb1.text = "" -- 997
			pauseLb2.text = "" -- 998
		end -- 998
		pourLb.text = (("灌溉 " .. tostring(poured)) .. " / ") .. tostring(TOTAL_POUR) -- 1002
		hintLb.text = phase == "play" and hintT > 0 and hint or "" -- 1003
		hintLb.color = Color(36, 73, 70, phase == "play" and hintT > 0 and 255 or 0) -- 1004
		clockLb.text = phase == "play" and ("用时 " .. tostring(math.floor(t + 0.5))) .. " s" or "" -- 1007
	end -- 699
	local introRoot = Node() -- 1013
	introRoot.size = Size(W, H) -- 1014
	introRoot.anchor = Vec2(0, 0) -- 1015
	introRoot.position = Vec2(0, 0) -- 1016
	introRoot:addTo(layer) -- 1017
	local WASH_N = 16 -- 1021
	local WASH_X1 = 940 -- 1021
	local WASH_MID = WASH_X1 * 0.55 -- 1021
	do -- 1021
		local i = 0 -- 1022
		while i < WASH_N do -- 1022
			local x0 = WASH_X1 * i / WASH_N -- 1023
			local x1 = WASH_X1 * (i + 1) / WASH_N -- 1024
			local mid = (x0 + x1) / 2 -- 1025
			local a = mid <= WASH_MID and 0.98 - 0.04 * (mid / WASH_MID) or 0.94 * (1 - (mid - WASH_MID) / (WASH_X1 - WASH_MID)) -- 1026
			block( -- 1029
				introRoot, -- 1029
				x0, -- 1029
				0, -- 1029
				x1 - x0 + 1, -- 1029
				H, -- 1029
				C_PAPER, -- 1029
				a -- 1029
			) -- 1029
			i = i + 1 -- 1022
		end -- 1022
	end -- 1022
	local burstDn = DrawNode() -- 1033
	burstDn:addTo(introRoot) -- 1034
	do -- 1034
		local i = 0 -- 1035
		while i < 40 do -- 1035
			local ang = i / 40 * math.pi * 2 + 0.31 -- 1036
			local j = i * 37 % 11 / 11 -- 1037
			local r0 = 210 * (0.86 + 0.3 * j) -- 1038
			local r1 = 360 * (0.72 + 0.46 * j) -- 1039
			burstDn:drawSegment( -- 1040
				Vec2( -- 1041
					250 + math.cos(ang) * r0, -- 1041
					H - (330 + math.sin(ang) * r0) -- 1041
				), -- 1041
				Vec2( -- 1042
					250 + math.cos(ang) * r1, -- 1042
					H - (330 + math.sin(ang) * r1) -- 1042
				), -- 1042
				0.8, -- 1043
				Color(36, 73, 70, 26) -- 1043
			) -- 1043
			i = i + 1 -- 1035
		end -- 1035
	end -- 1035
	local introWz = img( -- 1048
		introRoot, -- 1048
		"Image/StartUI/face_wave.png", -- 1048
		918, -- 1048
		316, -- 1048
		286, -- 1048
		384 -- 1048
	) -- 1048
	local introWzShadow = block( -- 1049
		introRoot, -- 1049
		964, -- 1049
		704, -- 1049
		192, -- 1049
		10, -- 1049
		C_INK, -- 1049
		0.1 -- 1049
	) -- 1049
	local iSealBg = block( -- 1052
		introRoot, -- 1052
		112, -- 1052
		196, -- 1052
		38, -- 1052
		38, -- 1052
		C_VERM, -- 1052
		1 -- 1052
	) -- 1052
	local iSealTx = label( -- 1053
		introRoot, -- 1053
		FONT_B, -- 1053
		27, -- 1053
		Color(252, 247, 232, 255), -- 1053
		131, -- 1053
		226, -- 1053
		0.5, -- 1053
		0 -- 1053
	) -- 1053
	iSealTx.text = "叁" -- 1054
	local iQian = label( -- 1055
		introRoot, -- 1055
		FONT_B, -- 1055
		15, -- 1055
		Color(36, 73, 70, 140), -- 1055
		158, -- 1055
		226, -- 1055
		0, -- 1055
		4 -- 1055
	) -- 1055
	iQian.text = "关 前" -- 1056
	local iTitle = label( -- 1059
		introRoot, -- 1059
		FONT_B, -- 1059
		82, -- 1059
		C_INK, -- 1059
		106, -- 1059
		342, -- 1059
		0, -- 1059
		12 -- 1059
	) -- 1059
	iTitle.text = "引 流" -- 1060
	local iRule = block( -- 1063
		introRoot, -- 1063
		112, -- 1063
		366, -- 1063
		128, -- 1063
		4, -- 1063
		C_VERM, -- 1063
		1 -- 1063
	) -- 1063
	local iSep = block( -- 1064
		introRoot, -- 1064
		112, -- 1064
		516, -- 1064
		448, -- 1064
		2, -- 1064
		C_INK, -- 1064
		0.32 -- 1064
	) -- 1064
	local iL1 = label( -- 1067
		introRoot, -- 1067
		FONT_B, -- 1067
		22, -- 1067
		Color(36, 73, 70, 220), -- 1067
		112, -- 1067
		434, -- 1067
		0, -- 1067
		1.4 -- 1067
	) -- 1067
	iL1.text = "城墙三面临水，城里有两条渠。" -- 1068
	local iL2 = label( -- 1069
		introRoot, -- 1069
		FONT_B, -- 1069
		22, -- 1069
		Color(36, 73, 70, 220), -- 1069
		112, -- 1069
		474, -- 1069
		0, -- 1069
		1.4 -- 1069
	) -- 1069
	iL2.text = "水从水门进来。船，也从这儿进来。" -- 1070
	local iH1 = label( -- 1072
		introRoot, -- 1072
		FONT_B, -- 1072
		14, -- 1072
		Color(36, 73, 70, 163), -- 1072
		112, -- 1072
		558, -- 1072
		0, -- 1072
		0.8 -- 1072
	) -- 1072
	iH1.text = "八块田，每块三趟水。你是渠里那道水头。" -- 1073
	local iH2 = label( -- 1074
		introRoot, -- 1074
		FONT_R, -- 1074
		14, -- 1074
		Color(36, 73, 70, 163), -- 1074
		112, -- 1074
		586, -- 1074
		0, -- 1074
		0.5 -- 1074
	) -- 1074
	iH2.text = "田越熟越挑水：干要三格，湿要四格，秧要五格。" -- 1075
	local iBtnShadow = block( -- 1081
		introRoot, -- 1081
		120, -- 1081
		648, -- 1081
		240, -- 1081
		60, -- 1081
		C_DEEP, -- 1081
		0.9 -- 1081
	) -- 1081
	local iBtnBody = block( -- 1082
		introRoot, -- 1082
		112, -- 1082
		640, -- 1082
		240, -- 1082
		60, -- 1082
		Color(252, 247, 232, 255), -- 1082
		1 -- 1082
	) -- 1082
	local iBtnT = block( -- 1083
		introRoot, -- 1083
		112, -- 1083
		640, -- 1083
		240, -- 1083
		3, -- 1083
		C_INK, -- 1083
		0.95 -- 1083
	) -- 1083
	local iBtnB = block( -- 1084
		introRoot, -- 1084
		112, -- 1084
		697, -- 1084
		240, -- 1084
		3, -- 1084
		C_INK, -- 1084
		0.95 -- 1084
	) -- 1084
	local iBtnL = block( -- 1085
		introRoot, -- 1085
		112, -- 1085
		640, -- 1085
		3, -- 1085
		60, -- 1085
		C_INK, -- 1085
		0.95 -- 1085
	) -- 1085
	local iBtnR = block( -- 1086
		introRoot, -- 1086
		349, -- 1086
		640, -- 1086
		3, -- 1086
		60, -- 1086
		C_INK, -- 1086
		0.95 -- 1086
	) -- 1086
	local iBtnFill = block( -- 1087
		introRoot, -- 1087
		115, -- 1087
		643, -- 1087
		234, -- 1087
		54, -- 1087
		C_VERM, -- 1087
		0.5 -- 1087
	) -- 1087
	local iBtnTx = label( -- 1088
		introRoot, -- 1088
		FONT_B, -- 1088
		21, -- 1088
		C_INK, -- 1088
		232, -- 1088
		678, -- 1088
		0.5, -- 1088
		10 -- 1088
	) -- 1088
	iBtnTx.text = "开 始" -- 1089
	local iBtnTip = label( -- 1090
		introRoot, -- 1090
		FONT_R, -- 1090
		13, -- 1090
		Color(36, 73, 70, 133), -- 1090
		378, -- 1090
		677, -- 1090
		0, -- 1090
		1.6 -- 1090
	) -- 1090
	iBtnTip.text = "点任意处 / 空格 / WASD" -- 1091
	local BTN_RECT = {x = 112, y = 640, w = 240, h = 60} -- 1094
	local function inBtn(x, y) -- 1095
		return x >= BTN_RECT.x and x <= BTN_RECT.x + BTN_RECT.w and y >= BTN_RECT.y and y <= BTN_RECT.y + BTN_RECT.h -- 1096
	end -- 1095
	local iHover = 0 -- 1099
	local iHoverT = 0 -- 1099
	local iPress = 0 -- 1100
	local iDown = false -- 1100
	local pressHold = 0 -- 1101
	local beginWait = -1 -- 1102
	local iFoot = label( -- 1104
		introRoot, -- 1104
		FONT_R, -- 1104
		11, -- 1104
		Color(36, 73, 70, 102), -- 1104
		112, -- 1104
		764, -- 1104
		0, -- 1104
		1.2 -- 1104
	) -- 1104
	iFoot.text = "永昌堡 · 嘉靖四十年 · 五月" -- 1105
	local introT = 0 -- 1108
	local function syncIntro(dt) -- 1110
		local function ease(t0, dur) -- 1111
			local k = math.min( -- 1112
				1, -- 1112
				math.max(0, (introT - t0) / dur) -- 1112
			) -- 1112
			return 1 - (1 - k) ^ 3 -- 1113
		end -- 1111
		local aL = ease(0.1, 0.75) -- 1116
		burstDn.opacity = aL * 0.95 -- 1117
		local aWz = ease(0.16, 0.72) -- 1119
		local wdx = (1 - aWz) * 48 -- 1120
		local bob = math.sin(introT * 1.45) * 2.2 -- 1121
		introWz.opacity = 0.98 * aWz -- 1122
		introWz.position = Vec2(918 + wdx, H - (316 + bob)) -- 1123
		introWzShadow.opacity = 0.1 * aWz -- 1124
		introWzShadow.position = Vec2(964 + wdx, H - 704) -- 1125
		local aSeal = ease(0.34, 0.28) -- 1127
		iSealBg.opacity = aSeal -- 1128
		iSealTx.opacity = aSeal -- 1129
		iQian.opacity = aSeal -- 1130
		local aTitle = ease(0.46, 0.55) -- 1132
		iTitle.opacity = aTitle -- 1133
		iTitle.position = Vec2(106 + 44 * (1 - aTitle), H - 342 + 82) -- 1134
		iRule.scaleX = math.max( -- 1136
			0.01, -- 1136
			ease(0.74, 0.42) -- 1136
		) -- 1136
		iL1.opacity = ease(0.88, 0.5) -- 1137
		iL2.opacity = ease(1.02, 0.5) -- 1138
		iSep.scaleX = math.max( -- 1139
			0.01, -- 1139
			ease(1.18, 0.42) -- 1139
		) -- 1139
		iH1.opacity = ease(1.34, 0.5) -- 1140
		iH2.opacity = ease(1.34, 0.5) -- 1141
		local aBtn = ease(1.52, 0.5) -- 1143
		local pulse = 0.5 + 0.5 * math.sin(introT * 2.3) -- 1144
		iBtnShadow.opacity = 0.9 * aBtn -- 1145
		iBtnBody.opacity = aBtn -- 1146
		iBtnT.opacity = 0.95 * aBtn -- 1147
		iBtnB.opacity = 0.95 * aBtn -- 1148
		iBtnL.opacity = 0.95 * aBtn -- 1149
		iBtnR.opacity = 0.95 * aBtn -- 1150
		iBtnTx.opacity = aBtn -- 1151
		iBtnTip.opacity = aBtn * 0.9 -- 1152
		iFoot.opacity = ease(1.75, 0.6) -- 1153
		iHover = approach(iHover, iHoverT, dt / 0.14) -- 1156
		iPress = approach(iPress, (iDown or pressHold > 0) and 1 or 0, dt / 0.08) -- 1157
		local hv = iHover * iHover * (3 - 2 * iHover) -- 1158
		local off = 3 * hv + 2 * iPress -- 1159
		iBtnBody.position = Vec2(112 + off, H - (640 + off)) -- 1160
		iBtnT.position = Vec2(112 + off, H - (640 + off)) -- 1161
		iBtnB.position = Vec2(112 + off, H - (697 + off)) -- 1162
		iBtnL.position = Vec2(112 + off, H - (640 + off)) -- 1163
		iBtnR.position = Vec2(349 + off, H - (640 + off)) -- 1164
		iBtnFill.position = Vec2(115 + off, H - (643 + off)) -- 1165
		iBtnTx.position = Vec2(232 + off, H - (678 + off) + 21) -- 1166
		iBtnFill.color = mixColor(C_VERM, C_DEEP, 0.24 * hv + 0.16 * iPress) -- 1167
		iBtnFill.opacity = (0.4 + 0.26 * pulse + 0.22 * hv) * aBtn -- 1168
	end -- 1110
	local deadLb = label( -- 1172
		layer, -- 1172
		FONT_B, -- 1172
		24, -- 1172
		Color(23, 51, 48, 230), -- 1172
		0, -- 1172
		0, -- 1172
		0.5, -- 1172
		6 -- 1172
	) -- 1172
	deadLb.visible = false -- 1173
	local function begin() -- 1176
		if phase ~= "intro" then -- 1176
			return -- 1177
		end -- 1177
		introRoot.visible = false -- 1178
		panelRoot.visible = true -- 1179
		wzSmall.visible = true -- 1180
		reset() -- 1181
	end -- 1176
	reset() -- 1184
	phase = "intro" -- 1185
	panelRoot.visible = false -- 1186
	wzSmall.visible = false -- 1187
	syncIntro(0) -- 1188
	draw() -- 1189
	local play = { -- 1192
		update = function(____, dt) -- 1193
			if phase == "intro" then -- 1193
				introT = introT + dt -- 1195
				if autoOn and introT > 1.8 then -- 1195
					wantBegin = true -- 1197
				end -- 1197
				if beginWait > 0 then -- 1197
					beginWait = beginWait - dt -- 1199
					if beginWait <= 0 then -- 1199
						wantBegin = true -- 1200
					end -- 1200
				end -- 1200
				if pressHold > 0 then -- 1200
					pressHold = pressHold - dt -- 1202
				end -- 1202
				syncIntro(dt) -- 1203
				draw() -- 1204
			end -- 1204
			if wantBegin then -- 1204
				wantBegin = false -- 1207
				begin() -- 1207
			end -- 1207
			if phase == "intro" then -- 1207
				return -- 1208
			end -- 1208
			if wantRestart then -- 1208
				wantRestart = false -- 1210
				reset() -- 1210
			end -- 1210
			if paused then -- 1210
				draw() -- 1212
				return -- 1212
			end -- 1212
			tick(dt) -- 1213
			smoothHead(dt) -- 1214
			draw() -- 1215
			if phase == "lose" and deadIdx >= 0 and not deadLb.visible then -- 1215
				local f = fields[deadIdx + 1] -- 1220
				local cx = cw(f.c0) + (f.c1 - f.c0 + 1) * G / 2 -- 1221
				local cy = ch(f.r0) + (f.r1 - f.r0 + 1) * G / 2 + 8 -- 1222
				deadLb.text = f.cn .. " 荒了" -- 1223
				deadLb.position = Vec2(cx, H - cy + 24) -- 1224
				deadLb.visible = true -- 1225
			end -- 1225
			if not finished and overT > (phase == "win" and 1.2 or 1.3) then -- 1225
				finished = true -- 1229
				opts.onFinish({ -- 1230
					done = done, -- 1230
					secs = math.floor(t + 0.5), -- 1230
					dead = phase == "lose" and 1 or 0 -- 1230
				}) -- 1230
			end -- 1230
		end, -- 1193
		destroy = function() -- 1233
			layer:removeFromParent() -- 1233
		end, -- 1233
		press = function(____, dir) -- 1234
			press(dir) -- 1234
		end, -- 1234
		tapAt = function(____, x, y) -- 1235
			ptrX = x -- 1236
			ptrY = y -- 1237
			if paused then -- 1237
				paused = false -- 1238
				return true -- 1238
			end -- 1238
			if phase == "play" and autoOn then -- 1238
				if x >= ABT_BX and x <= ABT_BX + ABT_BW and y >= ABT_BY and y <= ABT_BY + ABT_BH then -- 1238
					autoOn = false -- 1241
					return true -- 1242
				end -- 1242
				return false -- 1244
			end -- 1244
			if phase == "intro" then -- 1244
				if inBtn(x, y) then -- 1244
					pressHold = 0.12 -- 1248
					beginWait = 0.12 -- 1248
				else -- 1248
					wantBegin = true -- 1249
				end -- 1249
				return true -- 1250
			end -- 1250
			return false -- 1252
		end, -- 1235
		pointerAt = function(____, x, y, down) -- 1254
			ptrX = x -- 1255
			ptrY = y -- 1256
			if phase ~= "intro" then -- 1256
				return -- 1257
			end -- 1257
			iHoverT = inBtn(x, y) and 1 or 0 -- 1258
			iDown = down and iHoverT == 1 -- 1259
		end, -- 1254
		togglePause = function() -- 1261
			if phase ~= "play" then -- 1261
				return -- 1262
			end -- 1262
			paused = not paused -- 1263
		end, -- 1261
		restart = function() -- 1265
			if phase == "intro" then -- 1265
				wantBegin = true -- 1269
				return -- 1269
			end -- 1269
			if phase == "win" or phase == "lose" then -- 1269
				return -- 1270
			end -- 1270
			deadLb.visible = false -- 1271
			reset() -- 1272
		end, -- 1265
		skip = function() -- 1274
			if phase == "intro" then -- 1274
				wantBegin = true -- 1276
				return -- 1276
			end -- 1276
			if phase == "play" then -- 1276
				for ____, f in ipairs(fields) do -- 1280
					f.lv = NEED -- 1280
					f.timer = math.huge -- 1280
				end -- 1280
				done = #FIELD_DEF -- 1281
				poured = TOTAL_POUR -- 1282
				phase = "win" -- 1283
				overT = 0 -- 1284
				return -- 1285
			end -- 1285
			wantFinish = true -- 1287
		end -- 1274
	} -- 1274
	print("[Level3Play] 渠网调度就绪") -- 1291
	return play -- 1292
end -- 160
function ____exports.startLevel3(auto) -- 1297
	if auto == nil then -- 1297
		auto = false -- 1297
	end -- 1297
	local frame = createSceneFrame() -- 1298
	local play = nil -- 1299
	local function leave(stats) -- 1302
		if play ~= nil then -- 1302
			play:destroy() -- 1303
			play = nil -- 1303
		end -- 1303
		frame:destroy() -- 1304
		startLevel3Result( -- 1305
			stats, -- 1305
			{ -- 1305
				onNext = function() -- 1307
					startLevel3Post(function() -- 1308
						startLevel4Pre(function() -- 1312
							local play -- 1314
							local openPlay -- 1315
							openPlay = function() -- 1315
								play = createLevel4PlayScene({ -- 1316
									onQuit = function() -- 1317
										backToTitle() -- 1317
									end, -- 1317
									onFinish = function(r) -- 1318
										if play ~= nil then -- 1318
											play:destroy() -- 1319
											play = nil -- 1319
										end -- 1319
										startLevel4Result( -- 1320
											r, -- 1320
											{ -- 1320
												onRetry = function() -- 1321
													openPlay() -- 1321
												end, -- 1321
												onNext = function() -- 1322
													startLevel4Post({onDone = function() -- 1324
														backToTitle() -- 1324
													end}) -- 1324
												end -- 1322
											} -- 1322
										) -- 1322
									end -- 1318
								}) -- 1318
							end -- 1315
							local startScene -- 1330
							startScene = startLevel4Start({onStart = function() -- 1331
								if startScene ~= nil then -- 1331
									startScene:destroy() -- 1333
									startScene = nil -- 1333
								end -- 1333
								openPlay() -- 1334
							end}) -- 1332
						end) -- 1312
					end) -- 1308
				end, -- 1307
				onRetry = function() -- 1340
					____exports.startLevel3(false) -- 1340
				end, -- 1340
				onAuto = function() -- 1341
					____exports.startLevel3(true) -- 1341
				end -- 1341
			} -- 1341
		) -- 1341
	end -- 1302
	play = ____exports.createLevel3Play(frame.inner, {onFinish = leave, auto = auto}) -- 1345
	frame.root:onKeyDown(function(key) -- 1347
		if key == "W" or key == "Up" then -- 1347
			play:press("u") -- 1349
			return -- 1349
		end -- 1349
		if key == "S" or key == "Down" then -- 1349
			play:press("d") -- 1350
			return -- 1350
		end -- 1350
		if key == "A" or key == "Left" then -- 1350
			play:press("l") -- 1351
			return -- 1351
		end -- 1351
		if key == "D" or key == "Right" then -- 1351
			play:press("r") -- 1352
			return -- 1352
		end -- 1352
		if key == "Space" then -- 1352
			play:restart() -- 1354
			return -- 1354
		end -- 1354
		if key == "Escape" then -- 1354
			play:togglePause() -- 1356
			return -- 1356
		end -- 1356
		if key == "R" then -- 1356
			play:restart() -- 1358
			return -- 1358
		end -- 1358
		if key == "P" then -- 1358
			play:skip() -- 1360
		end -- 1360
	end) -- 1347
	frame.input:onMouseMove(function(touch) -- 1365
		if play == nil then -- 1365
			return -- 1366
		end -- 1366
		play:pointerAt(touch.location.x, 800 - touch.location.y, false) -- 1367
	end) -- 1365
	frame.input:onTapBegan(function(touch) -- 1370
		if play == nil then -- 1370
			return -- 1371
		end -- 1371
		play:pointerAt(touch.location.x, 800 - touch.location.y, true) -- 1372
	end) -- 1370
	frame.input:onTapEnded(function() -- 1375
		if play == nil then -- 1375
			return -- 1376
		end -- 1376
		play:pointerAt(-1, -1, false) -- 1377
	end) -- 1375
	frame.input:onTapped(function(touch) -- 1380
		if play == nil then -- 1380
			return -- 1381
		end -- 1381
		play:tapAt(touch.location.x, 800 - touch.location.y) -- 1382
	end) -- 1380
	frame.root:schedule(function(dt) -- 1385
		frame:fit() -- 1386
		if play ~= nil then -- 1386
			play:update(dt) -- 1387
		end -- 1387
		return false -- 1388
	end) -- 1385
end -- 1297
return ____exports -- 1297