-- [ts]: Level2Play.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArraySplice = ____lualib.__TS__ArraySplice -- 1
local __TS__ArraySort = ____lualib.__TS__ArraySort -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 15
local Audio = ____Dora.Audio -- 16
local Color = ____Dora.Color -- 17
local Label = ____Dora.Label -- 18
local Node = ____Dora.Node -- 19
local Size = ____Dora.Size -- 20
local Sprite = ____Dora.Sprite -- 21
local Vec2 = ____Dora.Vec2 -- 22
local ____Bgm = require("Script.Bgm") -- 24
local playLevelTrack = ____Bgm.playLevelTrack -- 24
local stopLevelTrack = ____Bgm.stopLevelTrack -- 24
local ____Pause = require("Script.Pause") -- 25
local globalPaused = ____Pause.isPaused -- 25
local W = 1280 -- 27
local H = 800 -- 28
local HUD_H = 72 -- 31
local CT_T = 72 -- 32
local CT_B = 170 -- 32
local RM_T = 170 -- 33
local RM_B = 686 -- 33
local FOOT_T = 678 -- 34
local FOOT_B = 702 -- 34
local BASE_T = 702 -- 35
local JUDGE_Y = 702 -- 36
local LANE_W = 168 -- 38
local LANE_GAP = 24 -- 38
local LANE_X0 = 364 -- 38
local LANE_CX = {LANE_X0 + LANE_W / 2, LANE_X0 + LANE_W + LANE_GAP + LANE_W / 2, LANE_X0 + (LANE_W + LANE_GAP) * 2 + LANE_W / 2} -- 39
local LANE_R = LANE_X0 + 3 * LANE_W + 2 * LANE_GAP -- 44
local FALL_DIST = JUDGE_Y - RM_T -- 45
local WZ_X = 40 -- 47
local WZ_W = 266 -- 47
local WZ_H = 357 -- 47
local WZ_BOT = 708 -- 47
local C_PAPER = Color(237, 227, 200, 255) -- 50
local C_PAPER2 = Color(243, 234, 211, 255) -- 51
local C_SANDD = Color(197, 188, 156, 255) -- 52
local C_SEAM = Color(168, 159, 127, 255) -- 53
local C_TRAY = Color(186, 176, 144, 255) -- 54
local C_TEAL = Color(90, 121, 104, 255) -- 55
local C_INK = Color(36, 73, 70, 255) -- 56
local C_DEEP = Color(23, 51, 48, 255) -- 57
local C_VERM = Color(163, 59, 42, 255) -- 58
local C_BEAM = Color(75, 100, 89, 255) -- 61
local C_FOOT = Color(174, 172, 144, 255) -- 62
local C_MILLBASE = Color(207, 197, 168, 255) -- 63
local C_MULLION = Color(141, 145, 122, 255) -- 64
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 66
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 67
local BPM = 88 -- 70
local SPB = 60 / BPM -- 70
local FALL_BEATS = 3 -- 70
local TOTAL_BEATS = 128 -- 70
local PREROLL = 1.4 -- 70
local PX_PER_SEC = FALL_DIST / (FALL_BEATS * SPB) -- 71
local SEGS = {{ -- 74
	name = "戌时", -- 75
	tag = "一更 · 只一台在响", -- 75
	from = 0, -- 75
	to = 24, -- 75
	lanes = {1} -- 75
}, { -- 75
	name = "子时", -- 76
	tag = "三更 · 两台交替", -- 76
	from = 24, -- 76
	to = 56, -- 76
	lanes = {0, 1} -- 76
}, { -- 76
	name = "寅时", -- 77
	tag = "五更 · 三台全开", -- 77
	from = 56, -- 77
	to = 88, -- 77
	lanes = {0, 1, 2} -- 77
}, { -- 77
	name = "卯时", -- 78
	tag = "天将亮 · 加花", -- 78
	from = 88, -- 78
	to = 128, -- 78
	lanes = {0, 1, 2} -- 78
}} -- 78
local THUD = {"Audio/lv2_thud1.wav", "Audio/lv2_thud2.wav", "Audio/lv2_thud3.wav"} -- 81
local MISS_SFX = "Audio/lv2_miss.wav" -- 82
local BGM = "Audio/lv2_bgm.ogg" -- 83
local WIN_BASE = 0.14 -- 85
local WIN_MUL = {1, 0.92, 0.85, 0.79} -- 86
function ____exports.createLevel2Play(parent, opts) -- 116
	local syncIntro, endRoot, syncEnd, beginPlay -- 116
	local function block(p, x, y, w, h, c, al) -- 120
		if al == nil then -- 120
			al = 1 -- 121
		end -- 121
		local s = Sprite("Image/StartUI/white.png") -- 123
		s.size = Size( -- 124
			math.abs(w), -- 124
			math.abs(h) -- 124
		) -- 124
		s.anchor = Vec2(0, 1) -- 125
		s.color = c -- 126
		s.opacity = al -- 127
		s.position = Vec2(x, H - y) -- 128
		s.visible = true -- 129
		s:addTo(p) -- 130
		return s -- 131
	end -- 120
	local function img(p, file, x, y, w, h) -- 135
		local s = Sprite(file) -- 136
		s.size = Size(w, h) -- 137
		s.anchor = Vec2(0, 1) -- 138
		s.position = Vec2(x, H - y) -- 139
		s.visible = true -- 140
		s:addTo(p) -- 141
		return s -- 142
	end -- 135
	local function label(p, font, size, c, x, y, ax, ls) -- 147
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 151
		lb.color = c -- 152
		lb.anchor = Vec2(ax, 1) -- 153
		lb.scaleX = 0.5 -- 154
		lb.scaleY = 0.5 -- 155
		lb.position = Vec2(x, H - y + size) -- 156
		if ls > 0 then -- 156
			lb.spacing = math.floor(ls * 2 + 0.5) -- 157
		end -- 157
		lb.visible = true -- 158
		lb:addTo(p) -- 159
		return lb -- 160
	end -- 147
	local function ease3(t, t0, dur) -- 165
		local k = math.min( -- 166
			1, -- 166
			math.max(0, (t - t0) / dur) -- 166
		) -- 166
		return 1 - (1 - k) ^ 3 -- 167
	end -- 165
	local function approach(v, target, step) -- 170
		return v < target and math.min(target, v + step) or math.max(target, v - step) -- 171
	end -- 170
	local layer = Node() -- 173
	layer.size = Size(W, H) -- 174
	layer.anchor = Vec2(0, 0) -- 175
	layer.position = Vec2(0, 0) -- 176
	layer:addTo(parent) -- 177
	img( -- 182
		layer, -- 182
		"Image/StartUI/lv2_paper.png", -- 182
		0, -- 182
		0, -- 182
		W, -- 182
		H -- 182
	) -- 182
	img( -- 185
		layer, -- 185
		"Image/StartUI/lv2_crenel.png", -- 185
		0, -- 185
		CT_T, -- 185
		W, -- 185
		CT_B - CT_T -- 185
	) -- 185
	local guard = img( -- 188
		layer, -- 188
		"Image/StartUI/lv2_guard.png", -- 188
		1058, -- 188
		CT_B - 4 - 114, -- 188
		64, -- 188
		114 -- 188
	) -- 188
	local playRoot = Node() -- 194
	playRoot.size = Size(W, H) -- 195
	playRoot.anchor = Vec2(0, 0) -- 196
	playRoot.position = Vec2(0, 0) -- 197
	playRoot:addTo(layer) -- 198
	img( -- 200
		playRoot, -- 200
		"Image/StartUI/lv2_wall.png", -- 200
		0, -- 200
		RM_T, -- 200
		W, -- 200
		FOOT_B - RM_T -- 200
	) -- 200
	block( -- 207
		playRoot, -- 207
		0, -- 207
		140, -- 207
		W, -- 207
		30, -- 207
		C_BEAM -- 207
	) -- 207
	block( -- 208
		playRoot, -- 208
		0, -- 208
		141, -- 208
		W, -- 208
		3, -- 208
		C_PAPER, -- 208
		0.42 -- 208
	) -- 208
	block( -- 209
		playRoot, -- 209
		0, -- 209
		149, -- 209
		W, -- 209
		1.4, -- 209
		C_INK, -- 209
		0.16 -- 209
	) -- 209
	block( -- 210
		playRoot, -- 210
		0, -- 210
		157, -- 210
		W, -- 210
		1.4, -- 210
		C_INK, -- 210
		0.16 -- 210
	) -- 210
	block( -- 211
		playRoot, -- 211
		0, -- 211
		168.4, -- 211
		W, -- 211
		3.2, -- 211
		C_INK, -- 211
		0.95 -- 211
	) -- 211
	do -- 211
		local i = 0 -- 213
		while i < 6 do -- 213
			block( -- 214
				playRoot, -- 214
				0, -- 214
				170 + i * 9.67, -- 214
				LANE_X0, -- 214
				9.67, -- 214
				C_INK, -- 214
				0.24 * (1 - i / 6) -- 214
			) -- 214
			block( -- 215
				playRoot, -- 215
				LANE_R, -- 215
				170 + i * 9.67, -- 215
				W - LANE_R, -- 215
				9.67, -- 215
				C_INK, -- 215
				0.24 * (1 - i / 6) -- 215
			) -- 215
			i = i + 1 -- 213
		end -- 213
	end -- 213
	local SHAFT_H = JUDGE_Y + 6 - RM_T -- 221
	local shafts = {} -- 222
	local shaftDim = {} -- 223
	local idleTips = {} -- 224
	do -- 224
		local i = 0 -- 225
		while i < 3 do -- 225
			local x = LANE_X0 + i * (LANE_W + LANE_GAP) -- 226
			shafts[#shafts + 1] = img( -- 227
				playRoot, -- 227
				"Image/StartUI/lv2_shaft.png", -- 227
				x, -- 227
				RM_T, -- 227
				LANE_W, -- 227
				SHAFT_H -- 227
			) -- 227
			local dim = block( -- 229
				playRoot, -- 229
				x, -- 229
				RM_T, -- 229
				LANE_W, -- 229
				JUDGE_Y - RM_T, -- 229
				C_DEEP, -- 229
				0.1 -- 229
			) -- 229
			dim.visible = false -- 230
			shaftDim[#shaftDim + 1] = dim -- 231
			local tip = label( -- 232
				playRoot, -- 232
				FONT_B, -- 232
				12, -- 232
				Color(36, 73, 70, 87), -- 232
				LANE_CX[i + 1] - 18, -- 232
				RM_T + 48 + 12, -- 232
				0, -- 232
				3 -- 232
			) -- 232
			tip.text = "闲 置" -- 233
			tip.opacity = 0 -- 234
			idleTips[#idleTips + 1] = tip -- 235
			i = i + 1 -- 225
		end -- 225
	end -- 225
	for ____, cx in ipairs({LANE_X0 + LANE_W + LANE_GAP / 2, LANE_X0 + (LANE_W + LANE_GAP) * 2 - LANE_GAP / 2}) do -- 241
		block( -- 242
			playRoot, -- 242
			cx - 4, -- 242
			RM_T, -- 242
			8, -- 242
			JUDGE_Y - RM_T + 4, -- 242
			C_MULLION -- 242
		) -- 242
		block( -- 243
			playRoot, -- 243
			cx - 4, -- 243
			RM_T, -- 243
			1.6, -- 243
			JUDGE_Y - RM_T + 4, -- 243
			C_INK, -- 243
			0.45 -- 243
		) -- 243
		block( -- 244
			playRoot, -- 244
			cx + 3.2, -- 244
			RM_T, -- 244
			1.6, -- 244
			JUDGE_Y - RM_T + 4, -- 244
			C_INK, -- 244
			0.45 -- 244
		) -- 244
	end -- 244
	img( -- 249
		playRoot, -- 249
		"Image/StartUI/lv2_basket.png", -- 249
		1050 - 62, -- 249
		616 - 100, -- 249
		124, -- 249
		178 -- 249
	) -- 249
	local BS = 46 / 58 -- 250
	img( -- 251
		playRoot, -- 251
		"Image/StartUI/lv2_basket.png", -- 251
		1160 - 62 * BS, -- 252
		628 - 100 * BS, -- 252
		124 * BS, -- 252
		178 * BS -- 252
	) -- 252
	block( -- 255
		playRoot, -- 255
		0, -- 255
		BASE_T, -- 255
		W, -- 255
		H - BASE_T, -- 255
		C_TRAY -- 255
	) -- 255
	block( -- 256
		playRoot, -- 256
		0, -- 256
		BASE_T - 2, -- 256
		W, -- 256
		4, -- 256
		C_INK, -- 256
		0.95 -- 256
	) -- 256
	do -- 256
		local x = 26 -- 257
		while x < W do -- 257
			block( -- 258
				playRoot, -- 258
				x, -- 258
				BASE_T + 12, -- 258
				1.8, -- 258
				H - BASE_T - 12, -- 258
				C_INK, -- 258
				0.09 -- 258
			) -- 258
			x = x + 168 -- 257
		end -- 257
	end -- 257
	local SACK_W = 112 -- 263
	local SACK_H = 102 -- 263
	local SACK_CX = 56 -- 263
	local SACK_BY = 88 -- 263
	img( -- 264
		playRoot, -- 264
		"Image/StartUI/lv2_sack.png", -- 264
		118 - SACK_CX, -- 264
		798 - SACK_BY, -- 264
		SACK_W, -- 264
		SACK_H -- 264
	) -- 264
	local SS = 82 / 104 -- 265
	img( -- 266
		playRoot, -- 266
		"Image/StartUI/lv2_sack.png", -- 266
		248 - SACK_CX * SS, -- 267
		798 - SACK_BY * SS, -- 267
		SACK_W * SS, -- 267
		SACK_H * SS -- 267
	) -- 267
	local SS2 = 96 / 104 -- 268
	img( -- 269
		playRoot, -- 269
		"Image/StartUI/lv2_sack.png", -- 269
		1118 - SACK_CX * SS2, -- 270
		798 - SACK_BY * SS2, -- 270
		SACK_W * SS2, -- 270
		SACK_H * SS2 -- 270
	) -- 270
	do -- 270
		local i = 0 -- 277
		while i < 16 do -- 277
			local bw = 21 -- 278
			local t = (i * bw + bw / 2) / 336 -- 282
			local al = t <= 0.74 and 0.5 + (0.44 - 0.5) * (t / 0.74) or 0.44 * (1 - (t - 0.74) / 0.26) -- 283
			block( -- 286
				playRoot, -- 286
				i * bw, -- 286
				316, -- 286
				bw + 0.5, -- 286
				FOOT_T - 316, -- 286
				C_PAPER2, -- 286
				math.max(0, al) -- 286
			) -- 286
			i = i + 1 -- 277
		end -- 277
	end -- 277
	block( -- 288
		playRoot, -- 288
		0, -- 288
		315, -- 288
		292, -- 288
		2.2, -- 288
		C_INK, -- 288
		0.13 -- 288
	) -- 288
	local wangzi = img( -- 289
		playRoot, -- 289
		"Image/StartUI/face_smile.png", -- 289
		WZ_X, -- 289
		WZ_BOT - WZ_H, -- 289
		WZ_W, -- 289
		WZ_H -- 289
	) -- 289
	local wangziLaugh = img( -- 291
		playRoot, -- 291
		"Image/StartUI/face_laugh.png", -- 291
		WZ_X, -- 291
		WZ_BOT - WZ_H, -- 291
		WZ_W, -- 291
		WZ_H -- 291
	) -- 291
	wangziLaugh.visible = false -- 292
	local POOL = 18 -- 296
	local kangsN = {} -- 299
	local kangsH = {} -- 300
	local kangsM = {} -- 301
	do -- 301
		local i = 0 -- 302
		while i < POOL do -- 302
			local a = img( -- 303
				playRoot, -- 303
				"Image/StartUI/lv2_kang.png", -- 303
				-400, -- 303
				-200, -- 303
				168, -- 303
				30 -- 303
			) -- 303
			a.opacity = 0 -- 303
			local b = img( -- 304
				playRoot, -- 304
				"Image/StartUI/lv2_kang_hit.png", -- 304
				-400, -- 304
				-200, -- 304
				168, -- 304
				30 -- 304
			) -- 304
			b.opacity = 0 -- 304
			local c = img( -- 305
				playRoot, -- 305
				"Image/StartUI/lv2_kang_miss.png", -- 305
				-400, -- 305
				-200, -- 305
				168, -- 305
				30 -- 305
			) -- 305
			c.opacity = 0 -- 305
			kangsN[#kangsN + 1] = a -- 306
			kangsH[#kangsH + 1] = b -- 306
			kangsM[#kangsM + 1] = c -- 306
			i = i + 1 -- 302
		end -- 302
	end -- 302
	local judgeBand = {} -- 310
	local judgeLine = {} -- 311
	do -- 311
		local i = 0 -- 312
		while i < 3 do -- 312
			local x = LANE_X0 + i * (LANE_W + LANE_GAP) -- 313
			judgeLine[#judgeLine + 1] = block( -- 314
				playRoot, -- 314
				x, -- 314
				JUDGE_Y - 5, -- 314
				LANE_W, -- 314
				5, -- 314
				C_INK, -- 314
				0.92 -- 314
			) -- 314
			judgeLine[#judgeLine + 1] = block( -- 315
				playRoot, -- 315
				x + LANE_W / 2 - 14, -- 315
				JUDGE_Y - 5, -- 315
				28, -- 315
				5, -- 315
				C_VERM -- 315
			) -- 315
			local band = block( -- 316
				playRoot, -- 316
				x, -- 316
				JUDGE_Y - 16, -- 316
				LANE_W, -- 316
				12, -- 316
				C_VERM, -- 316
				0 -- 316
			) -- 316
			judgeBand[#judgeBand + 1] = band -- 317
			i = i + 1 -- 312
		end -- 312
	end -- 312
	local MILL_Y = 706 -- 324
	local MILL_H = 88 -- 324
	local MILL_CY = MILL_Y + MILL_H / 2 - 1 -- 324
	local millFrames = {} -- 325
	local millKeys = {} -- 326
	local millDiscs = {} -- 327
	local millHis = {} -- 328
	local millIdles = {} -- 329
	local millHisIdle = {} -- 330
	local millEdges = {} -- 331
	local millMiss = {} -- 332
	local millSparks = {} -- 333
	do -- 333
		local i = 0 -- 334
		while i < 3 do -- 334
			local x = LANE_X0 + i * (LANE_W + LANE_GAP) -- 335
			block( -- 336
				playRoot, -- 336
				x + 5, -- 336
				MILL_Y + 5, -- 336
				LANE_W, -- 336
				MILL_H, -- 336
				C_INK, -- 336
				0.88 -- 336
			) -- 336
			millFrames[#millFrames + 1] = block( -- 337
				playRoot, -- 337
				x, -- 337
				MILL_Y, -- 337
				LANE_W, -- 337
				MILL_H, -- 337
				C_MILLBASE -- 337
			) -- 337
			millEdges[#millEdges + 1] = block( -- 340
				playRoot, -- 340
				x + 1.3, -- 340
				MILL_Y + 1.3, -- 340
				LANE_W - 2.6, -- 340
				2.6, -- 340
				C_INK, -- 340
				0.9 -- 340
			) -- 340
			millEdges[#millEdges + 1] = block( -- 341
				playRoot, -- 341
				x + 1.3, -- 341
				MILL_Y + MILL_H - 3.9, -- 341
				LANE_W - 2.6, -- 341
				2.6, -- 341
				C_INK, -- 341
				0.9 -- 341
			) -- 341
			millEdges[#millEdges + 1] = block( -- 342
				playRoot, -- 342
				x + 1.3, -- 342
				MILL_Y + 1.3, -- 342
				2.6, -- 342
				MILL_H - 2.6, -- 342
				C_INK, -- 342
				0.9 -- 342
			) -- 342
			millEdges[#millEdges + 1] = block( -- 343
				playRoot, -- 343
				x + LANE_W - 3.9, -- 343
				MILL_Y + 1.3, -- 343
				2.6, -- 343
				MILL_H - 2.6, -- 343
				C_INK, -- 343
				0.9 -- 343
			) -- 343
			local px36 = LANE_CX[i + 1] - 36 -- 346
			local py36 = MILL_CY - 36 -- 346
			local dn = img( -- 347
				playRoot, -- 347
				"Image/StartUI/lv2_mill.png", -- 347
				px36, -- 347
				py36, -- 347
				72, -- 347
				72 -- 347
			) -- 347
			local di = img( -- 348
				playRoot, -- 348
				"Image/StartUI/lv2_mill_idle.png", -- 348
				px36, -- 348
				py36, -- 348
				72, -- 348
				72 -- 348
			) -- 348
			local hn = img( -- 349
				playRoot, -- 349
				"Image/StartUI/lv2_mill_hi.png", -- 349
				px36, -- 349
				py36, -- 349
				72, -- 349
				72 -- 349
			) -- 349
			local hi2 = img( -- 350
				playRoot, -- 350
				"Image/StartUI/lv2_mill_hi_idle.png", -- 350
				px36, -- 350
				py36, -- 350
				72, -- 350
				72 -- 350
			) -- 350
			di.visible = false -- 351
			hn.opacity = 0 -- 351
			hi2.opacity = 0 -- 351
			millDiscs[#millDiscs + 1] = dn -- 352
			millIdles[#millIdles + 1] = di -- 353
			millHis[#millHis + 1] = hn -- 354
			millHisIdle[#millHisIdle + 1] = hi2 -- 355
			local sp12 = img( -- 358
				playRoot, -- 358
				"Image/StartUI/lv2_spark12.png", -- 358
				px36 - 32, -- 358
				py36 - 32, -- 358
				136, -- 358
				136 -- 358
			) -- 358
			sp12.opacity = 0 -- 359
			sp12.visible = false -- 360
			millSparks[#millSparks + 1] = sp12 -- 361
			millMiss[#millMiss + 1] = block( -- 363
				playRoot, -- 363
				x + 4, -- 363
				MILL_Y + MILL_H - 9, -- 363
				LANE_W - 8, -- 363
				6, -- 363
				C_VERM, -- 363
				0 -- 363
			) -- 363
			local kl = label( -- 366
				playRoot, -- 366
				FONT_B, -- 366
				14, -- 366
				Color(36, 73, 70, 185), -- 366
				x + LANE_W - 18, -- 366
				MILL_Y + MILL_H - 12, -- 366
				1, -- 366
				1 -- 366
			) -- 366
			kl.text = ({"1", "2", "3"})[i + 1] -- 367
			millKeys[#millKeys + 1] = kl -- 368
			i = i + 1 -- 334
		end -- 334
	end -- 334
	local PART_N = 36 -- 373
	local partSprites = {} -- 376
	local partFills = {} -- 377
	do -- 377
		local i = 0 -- 378
		while i < PART_N do -- 378
			local b = block( -- 379
				playRoot, -- 379
				0, -- 379
				0, -- 379
				5.2, -- 379
				5.2, -- 379
				C_INK -- 379
			) -- 379
			b.opacity = 0 -- 380
			partSprites[#partSprites + 1] = b -- 381
			local f = block( -- 382
				playRoot, -- 382
				0, -- 382
				0, -- 382
				4, -- 382
				4, -- 382
				C_PAPER2 -- 382
			) -- 382
			f.opacity = 0 -- 383
			partFills[#partFills + 1] = f -- 384
			i = i + 1 -- 378
		end -- 378
	end -- 378
	local particles = {} -- 387
	local function spawnHitFx(lane) -- 389
		local cx = LANE_CX[lane + 1] -- 390
		local cy = JUDGE_Y - 8 -- 390
		do -- 390
			local i = 0 -- 391
			while i < 6 do -- 391
				local a = -math.pi / 2 + (i - 2.5) * 0.42 + (math.random() - 0.5) * 0.3 -- 392
				particles[#particles + 1] = { -- 393
					x = cx + (math.random() - 0.5) * LANE_W * 0.6, -- 394
					y = cy, -- 395
					vx = math.cos(a) * (60 + math.random() * 90), -- 396
					vy = math.sin(a) * (90 + math.random() * 70), -- 397
					s = 3 + math.random() * 3, -- 398
					r = math.random() * math.pi, -- 399
					life = 1 -- 400
				} -- 400
				i = i + 1 -- 391
			end -- 391
		end -- 391
		if #particles > PART_N then -- 391
			__TS__ArraySplice(particles, 0, #particles - PART_N) -- 403
		end -- 403
	end -- 389
	local hudRoot = Node() -- 407
	hudRoot.size = Size(W, H) -- 408
	hudRoot.anchor = Vec2(0, 0) -- 409
	hudRoot.position = Vec2(0, 0) -- 410
	hudRoot:addTo(playRoot) -- 411
	block( -- 413
		hudRoot, -- 413
		0, -- 413
		0, -- 413
		W, -- 413
		HUD_H, -- 413
		C_PAPER -- 413
	) -- 413
	block( -- 414
		hudRoot, -- 414
		0, -- 414
		67.6, -- 414
		W, -- 414
		3.4, -- 414
		C_INK, -- 414
		0.95 -- 414
	) -- 414
	block( -- 416
		hudRoot, -- 416
		40, -- 416
		15, -- 416
		34, -- 416
		34, -- 416
		C_VERM -- 416
	) -- 416
	block( -- 417
		hudRoot, -- 417
		40.75, -- 417
		15.75, -- 417
		32.5, -- 417
		1.5, -- 417
		C_INK, -- 417
		0.55 -- 417
	) -- 417
	block( -- 418
		hudRoot, -- 418
		40.75, -- 418
		47.75, -- 418
		32.5, -- 418
		1.5, -- 418
		C_INK, -- 418
		0.55 -- 418
	) -- 418
	block( -- 419
		hudRoot, -- 419
		40.75, -- 419
		15.75, -- 419
		1.5, -- 419
		32.5, -- 419
		C_INK, -- 419
		0.55 -- 419
	) -- 419
	block( -- 420
		hudRoot, -- 420
		72.75, -- 420
		15.75, -- 420
		1.5, -- 420
		32.5, -- 420
		C_INK, -- 420
		0.55 -- 420
	) -- 420
	local sealLb = label( -- 421
		hudRoot, -- 421
		FONT_B, -- 421
		19, -- 421
		C_PAPER2, -- 421
		57, -- 421
		40, -- 421
		0.5, -- 421
		0 -- 421
	) -- 421
	sealLb.text = "贰" -- 422
	local nameLb = label( -- 423
		hudRoot, -- 423
		FONT_B, -- 423
		24, -- 423
		C_INK, -- 423
		86, -- 423
		42, -- 423
		0, -- 423
		4 -- 423
	) -- 423
	nameLb.text = "砻糠计" -- 424
	local subLb = label( -- 425
		hudRoot, -- 425
		FONT_R, -- 425
		11, -- 425
		Color(36, 73, 70, 133), -- 425
		88, -- 425
		61, -- 425
		0, -- 425
		0.8 -- 425
	) -- 425
	subLb.text = "永昌堡 · 嘉靖四十年 · 五月" -- 426
	local PB_X = 372 -- 429
	local PB_Y = 26 -- 429
	local PB_W = 452 -- 429
	local PB_H = 9 -- 429
	local PB_GAP = 6 -- 429
	local pbFill = {} -- 430
	local pbName = {} -- 431
	local pbTick = {} -- 432
	local pbEdge = {} -- 433
	local px = PB_X -- 434
	do -- 434
		local i = 0 -- 435
		while i < #SEGS do -- 435
			local seg = SEGS[i + 1] -- 436
			local share = (seg.to - seg.from) / TOTAL_BEATS -- 437
			local w = (PB_W - PB_GAP * 3) * share -- 438
			block( -- 439
				hudRoot, -- 439
				px, -- 439
				PB_Y, -- 439
				w, -- 439
				PB_H, -- 439
				C_PAPER2 -- 439
			) -- 439
			pbEdge[#pbEdge + 1] = block( -- 441
				hudRoot, -- 441
				px + 0.8, -- 441
				PB_Y + 0.8, -- 441
				w - 1.6, -- 441
				1.6, -- 441
				C_INK, -- 441
				0.34 -- 441
			) -- 441
			pbEdge[#pbEdge + 1] = block( -- 442
				hudRoot, -- 442
				px + 0.8, -- 442
				PB_Y + PB_H - 2.4, -- 442
				w - 1.6, -- 442
				1.6, -- 442
				C_INK, -- 442
				0.34 -- 442
			) -- 442
			pbEdge[#pbEdge + 1] = block( -- 443
				hudRoot, -- 443
				px + 0.8, -- 443
				PB_Y + 0.8, -- 443
				1.6, -- 443
				PB_H - 1.6, -- 443
				C_INK, -- 443
				0.34 -- 443
			) -- 443
			pbEdge[#pbEdge + 1] = block( -- 444
				hudRoot, -- 444
				px + w - 2.4, -- 444
				PB_Y + 0.8, -- 444
				1.6, -- 444
				PB_H - 1.6, -- 444
				C_INK, -- 444
				0.34 -- 444
			) -- 444
			pbFill[#pbFill + 1] = block( -- 445
				hudRoot, -- 445
				px + 1.6, -- 445
				PB_Y + 1.6, -- 445
				1, -- 445
				PB_H - 3.2, -- 445
				C_VERM -- 445
			) -- 445
			local nm = label( -- 446
				hudRoot, -- 446
				FONT_R, -- 446
				11.5, -- 446
				Color(36, 73, 70, 102), -- 446
				px, -- 446
				PB_Y + 28, -- 446
				0, -- 446
				1.4 -- 446
			) -- 446
			nm.text = seg.name -- 447
			pbName[#pbName + 1] = nm -- 448
			local tk = block( -- 450
				hudRoot, -- 450
				px, -- 450
				PB_Y + 33, -- 450
				26, -- 450
				2, -- 450
				C_VERM -- 450
			) -- 450
			tk.visible = false -- 451
			pbTick[#pbTick + 1] = tk -- 452
			px = px + (w + PB_GAP) -- 453
			i = i + 1 -- 435
		end -- 435
	end -- 435
	local SX = 862 -- 457
	local SY = 26 -- 457
	local SW = 272 -- 457
	local SH = 9 -- 457
	local susLabel = label( -- 458
		hudRoot, -- 458
		FONT_B, -- 458
		11.5, -- 458
		Color(36, 73, 70, 140), -- 458
		SX, -- 458
		SY + 28, -- 458
		0, -- 458
		1.4 -- 458
	) -- 458
	susLabel.text = "疑心" -- 459
	local SBOX = SX + 40 -- 460
	local SBW = SW - 40 -- 460
	block( -- 461
		hudRoot, -- 461
		SBOX, -- 461
		SY, -- 461
		SBW, -- 461
		SH, -- 461
		C_PAPER2 -- 461
	) -- 461
	block( -- 462
		hudRoot, -- 462
		SBOX + 0.9, -- 462
		SY + 0.9, -- 462
		SBW - 1.8, -- 462
		1.8, -- 462
		C_INK, -- 462
		0.8 -- 462
	) -- 462
	block( -- 463
		hudRoot, -- 463
		SBOX + 0.9, -- 463
		SY + SH - 2.7, -- 463
		SBW - 1.8, -- 463
		1.8, -- 463
		C_INK, -- 463
		0.8 -- 463
	) -- 463
	block( -- 464
		hudRoot, -- 464
		SBOX + 0.9, -- 464
		SY + 0.9, -- 464
		1.8, -- 464
		SH - 1.8, -- 464
		C_INK, -- 464
		0.8 -- 464
	) -- 464
	block( -- 465
		hudRoot, -- 465
		SBOX + SBW - 2.7, -- 465
		SY + 0.9, -- 465
		1.8, -- 465
		SH - 1.8, -- 465
		C_INK, -- 465
		0.8 -- 465
	) -- 465
	local susFill = block( -- 466
		hudRoot, -- 466
		SBOX + 2, -- 466
		SY + 2, -- 466
		1, -- 466
		SH - 4, -- 466
		C_INK, -- 466
		0.7 -- 466
	) -- 466
	do -- 466
		local k = 1 -- 467
		while k < 4 do -- 467
			block( -- 468
				hudRoot, -- 468
				SBOX + SBW * k / 4, -- 468
				SY - 2, -- 468
				1.6, -- 468
				SH + 4, -- 468
				C_INK, -- 468
				0.55 -- 468
			) -- 468
			k = k + 1 -- 467
		end -- 467
	end -- 467
	local susTip = label( -- 470
		hudRoot, -- 470
		FONT_B, -- 470
		11, -- 470
		Color(36, 73, 70, 97), -- 470
		SX + SW, -- 470
		SY + 28, -- 470
		1, -- 470
		0.8 -- 470
	) -- 470
	susTip.text = "难度 1/4" -- 471
	local plateRoot = Node() -- 478
	plateRoot.size = Size(W, H) -- 479
	plateRoot.anchor = Vec2(0, 0) -- 480
	plateRoot.position = Vec2(0, 0) -- 481
	plateRoot:addTo(playRoot) -- 482
	local bannerSpark = img( -- 486
		plateRoot, -- 486
		"Image/StartUI/lv2_spark22.png", -- 486
		640 - 232, -- 486
		119 - 232, -- 486
		464, -- 486
		464 -- 486
	) -- 486
	bannerSpark.opacity = 0 -- 487
	local pauseRoot = Node() -- 491
	pauseRoot.size = Size(W, H) -- 492
	pauseRoot.anchor = Vec2(0, 0) -- 493
	pauseRoot.position = Vec2(0, 0) -- 494
	pauseRoot.visible = false -- 495
	pauseRoot:addTo(layer) -- 496
	block( -- 498
		pauseRoot, -- 498
		0, -- 498
		0, -- 498
		W, -- 498
		H, -- 498
		C_DEEP, -- 498
		0.55 -- 498
	) -- 498
	block( -- 499
		pauseRoot, -- 499
		W / 2 - 150 + 9, -- 499
		H / 2 - 66 + 9, -- 499
		300, -- 499
		132, -- 499
		C_INK, -- 499
		0.88 -- 499
	) -- 499
	block( -- 500
		pauseRoot, -- 500
		W / 2 - 150, -- 500
		H / 2 - 66, -- 500
		300, -- 500
		132, -- 500
		C_PAPER2 -- 500
	) -- 500
	block( -- 501
		pauseRoot, -- 501
		W / 2 - 150, -- 501
		H / 2 - 66, -- 501
		300, -- 501
		3, -- 501
		C_INK, -- 501
		0.95 -- 501
	) -- 501
	block( -- 502
		pauseRoot, -- 502
		W / 2 - 150, -- 502
		H / 2 + 63, -- 502
		300, -- 502
		3, -- 502
		C_INK, -- 502
		0.95 -- 502
	) -- 502
	block( -- 503
		pauseRoot, -- 503
		W / 2 - 150, -- 503
		H / 2 - 66, -- 503
		3, -- 503
		132, -- 503
		C_INK, -- 503
		0.95 -- 503
	) -- 503
	block( -- 504
		pauseRoot, -- 504
		W / 2 + 147, -- 504
		H / 2 - 66, -- 504
		3, -- 504
		132, -- 504
		C_INK, -- 504
		0.95 -- 504
	) -- 504
	local pauseT = label( -- 506
		pauseRoot, -- 506
		FONT_B, -- 506
		46, -- 506
		C_INK, -- 506
		W / 2, -- 506
		H / 2 + 4, -- 506
		0.5, -- 506
		8 -- 506
	) -- 506
	pauseT.text = "暂 停" -- 507
	local pauseTip = label( -- 508
		pauseRoot, -- 508
		FONT_R, -- 508
		13, -- 508
		Color(36, 73, 70, 140), -- 508
		W / 2, -- 508
		H / 2 + 34, -- 508
		0.5, -- 508
		2 -- 508
	) -- 508
	pauseTip.text = "按 P 继续" -- 509
	local SET_X = 988 -- 515
	local SET_Y = 68 -- 515
	local SET_W = 248 -- 515
	local SET_H = 204 -- 515
	local PAD = 22 -- 516
	local IX = SET_X + PAD -- 516
	local IW = SET_W - PAD * 2 -- 516
	local setRoot = Node() -- 517
	setRoot.size = Size(W, H) -- 518
	setRoot.anchor = Vec2(0, 0) -- 519
	setRoot.position = Vec2(0, 0) -- 520
	setRoot.visible = false -- 521
	setRoot:addTo(layer) -- 522
	img( -- 526
		setRoot, -- 526
		"Image/StartUI/lv2_panel.png", -- 526
		SET_X, -- 526
		SET_Y, -- 526
		SET_W, -- 526
		SET_H -- 526
	) -- 526
	local audioBgm = 0.7 -- 528
	local audioSfx = 0.8 -- 528
	local setLb1 = label( -- 530
		setRoot, -- 530
		FONT_R, -- 530
		15, -- 530
		Color(36, 73, 70, 230), -- 530
		IX, -- 530
		SET_Y + 30, -- 530
		0, -- 530
		0.8 -- 530
	) -- 530
	setLb1.text = "背景音乐" -- 531
	local setVal1 = label( -- 532
		setRoot, -- 532
		FONT_R, -- 532
		14, -- 532
		Color(90, 121, 104, 242), -- 532
		IX + IW, -- 532
		SET_Y + 30, -- 532
		1, -- 532
		0.6 -- 532
	) -- 532
	local setLb2 = label( -- 533
		setRoot, -- 533
		FONT_R, -- 533
		15, -- 533
		Color(36, 73, 70, 230), -- 533
		IX, -- 533
		SET_Y + 96, -- 533
		0, -- 533
		0.8 -- 533
	) -- 533
	setLb2.text = "音效" -- 534
	local setVal2 = label( -- 535
		setRoot, -- 535
		FONT_R, -- 535
		14, -- 535
		Color(90, 121, 104, 242), -- 535
		IX + IW, -- 535
		SET_Y + 96, -- 535
		1, -- 535
		0.6 -- 535
	) -- 535
	local bar1 = block( -- 538
		setRoot, -- 538
		IX, -- 538
		SET_Y + 46, -- 538
		IW, -- 538
		6, -- 538
		C_INK, -- 538
		0.14 -- 538
	) -- 538
	local fill1 = block( -- 539
		setRoot, -- 539
		IX, -- 539
		SET_Y + 46, -- 539
		IW * audioBgm, -- 539
		6, -- 539
		C_TEAL -- 539
	) -- 539
	local knob1 = block( -- 540
		setRoot, -- 540
		IX + IW * audioBgm - 5, -- 540
		SET_Y + 40, -- 540
		10, -- 540
		18, -- 540
		C_PAPER2 -- 540
	) -- 540
	local bar2 = block( -- 541
		setRoot, -- 541
		IX, -- 541
		SET_Y + 112, -- 541
		IW, -- 541
		6, -- 541
		C_INK, -- 541
		0.14 -- 541
	) -- 541
	local fill2 = block( -- 542
		setRoot, -- 542
		IX, -- 542
		SET_Y + 112, -- 542
		IW * audioSfx, -- 542
		6, -- 542
		C_TEAL -- 542
	) -- 542
	local knob2 = block( -- 543
		setRoot, -- 543
		IX + IW * audioSfx - 5, -- 543
		SET_Y + 106, -- 543
		10, -- 543
		18, -- 543
		C_PAPER2 -- 543
	) -- 543
	local knobEdges = {} -- 544
	do -- 544
		local i = 0 -- 545
		while i < 2 do -- 545
			local ky = i == 0 and SET_Y + 40 or SET_Y + 106 -- 546
			knobEdges[#knobEdges + 1] = block( -- 547
				setRoot, -- 547
				0, -- 547
				ky, -- 547
				10, -- 547
				1.6, -- 547
				C_INK -- 547
			) -- 547
			knobEdges[#knobEdges + 1] = block( -- 548
				setRoot, -- 548
				0, -- 548
				ky + 16.4, -- 548
				10, -- 548
				1.6, -- 548
				C_INK -- 548
			) -- 548
			knobEdges[#knobEdges + 1] = block( -- 549
				setRoot, -- 549
				0, -- 549
				ky, -- 549
				1.6, -- 549
				18, -- 549
				C_INK -- 549
			) -- 549
			knobEdges[#knobEdges + 1] = block( -- 550
				setRoot, -- 550
				8.4, -- 550
				ky, -- 550
				1.6, -- 550
				18, -- 550
				C_INK -- 550
			) -- 550
			i = i + 1 -- 545
		end -- 545
	end -- 545
	block( -- 553
		setRoot, -- 553
		IX, -- 553
		SET_Y + 140, -- 553
		IW, -- 553
		1, -- 553
		C_INK, -- 553
		0.12 -- 553
	) -- 553
	block( -- 556
		setRoot, -- 556
		IX + 0.8, -- 556
		SET_Y + 152.8, -- 556
		IW - 1.6, -- 556
		1.6, -- 556
		C_INK, -- 556
		0.7 -- 556
	) -- 556
	block( -- 557
		setRoot, -- 557
		IX + 0.8, -- 557
		SET_Y + 186.4, -- 557
		IW - 1.6, -- 557
		1.6, -- 557
		C_INK, -- 557
		0.7 -- 557
	) -- 557
	block( -- 558
		setRoot, -- 558
		IX + 0.8, -- 558
		SET_Y + 152.8, -- 558
		1.6, -- 558
		35.2, -- 558
		C_INK, -- 558
		0.7 -- 558
	) -- 558
	block( -- 559
		setRoot, -- 559
		IX + IW - 2.4, -- 559
		SET_Y + 152.8, -- 559
		1.6, -- 559
		35.2, -- 559
		C_INK, -- 559
		0.7 -- 559
	) -- 559
	local setQuit = label( -- 560
		setRoot, -- 560
		FONT_R, -- 560
		16, -- 560
		Color(36, 73, 70, 224), -- 560
		IX + IW / 2, -- 560
		SET_Y + 178, -- 560
		0.5, -- 560
		2.4 -- 560
	) -- 560
	setQuit.text = "返回主菜单" -- 561
	local function syncSet() -- 563
		fill1.size = Size( -- 564
			math.max(1, IW * audioBgm), -- 564
			6 -- 564
		) -- 564
		fill1.anchor = Vec2(0, 1) -- 565
		knob1.position = Vec2(IX + IW * audioBgm - 5, H - (SET_Y + 40)) -- 566
		fill2.size = Size( -- 567
			math.max(1, IW * audioSfx), -- 567
			6 -- 567
		) -- 567
		fill2.anchor = Vec2(0, 1) -- 568
		knob2.position = Vec2(IX + IW * audioSfx - 5, H - (SET_Y + 106)) -- 569
		do -- 569
			local i = 0 -- 570
			while i < 2 do -- 570
				local kx = i == 0 and IX + IW * audioBgm - 5 or IX + IW * audioSfx - 5 -- 571
				local ky = i == 0 and SET_Y + 40 or SET_Y + 106 -- 572
				knobEdges[i * 4 + 1].position = Vec2(kx, H - ky) -- 573
				knobEdges[i * 4 + 1 + 1].position = Vec2(kx, H - (ky + 16.4)) -- 574
				knobEdges[i * 4 + 2 + 1].position = Vec2(kx, H - ky) -- 575
				knobEdges[i * 4 + 3 + 1].position = Vec2(kx + 8.4, H - ky) -- 576
				i = i + 1 -- 570
			end -- 570
		end -- 570
		setVal1.text = tostring(math.floor(audioBgm * 100 + 0.5)) -- 578
		setVal2.text = tostring(math.floor(audioSfx * 100 + 0.5)) -- 579
		Audio.globalVolume = audioSfx -- 582
	end -- 563
	syncSet() -- 584
	local function mkPlate(w, h, off, edge, edgeA, lw, cornerLen, cornerPad, cornerA, cornerColor, fs1, ls1, ls2) -- 591
		local root = Node() -- 597
		root.size = Size(W, H) -- 598
		root.anchor = Vec2(0, 0) -- 599
		root.position = Vec2(0, 0) -- 600
		root.opacity = 0 -- 601
		root.visible = false -- 602
		root:addTo(plateRoot) -- 603
		local x = (W - w) / 2 -- 605
		local pp = {} -- 606
		local function add(s, rx, ry) -- 607
			pp[#pp + 1] = {s = s, rx = rx, ry = ry} -- 608
		end -- 607
		add( -- 611
			block( -- 611
				root, -- 611
				0, -- 611
				0, -- 611
				w, -- 611
				h, -- 611
				C_INK, -- 611
				0.88 -- 611
			), -- 611
			off, -- 611
			off -- 611
		) -- 611
		add( -- 612
			block( -- 612
				root, -- 612
				0, -- 612
				0, -- 612
				w, -- 612
				h, -- 612
				C_PAPER2 -- 612
			), -- 612
			0, -- 612
			0 -- 612
		) -- 612
		add( -- 614
			block( -- 614
				root, -- 614
				0, -- 614
				0, -- 614
				w - lw, -- 614
				lw, -- 614
				edge, -- 614
				edgeA -- 614
			), -- 614
			lw / 2, -- 614
			lw / 2 -- 614
		) -- 614
		add( -- 615
			block( -- 615
				root, -- 615
				0, -- 615
				0, -- 615
				w - lw, -- 615
				lw, -- 615
				edge, -- 615
				edgeA -- 615
			), -- 615
			lw / 2, -- 615
			h - lw * 1.5 -- 615
		) -- 615
		add( -- 616
			block( -- 616
				root, -- 616
				0, -- 616
				0, -- 616
				lw, -- 616
				h - lw, -- 616
				edge, -- 616
				edgeA -- 616
			), -- 616
			lw / 2, -- 616
			lw / 2 -- 616
		) -- 616
		add( -- 617
			block( -- 617
				root, -- 617
				0, -- 617
				0, -- 617
				lw, -- 617
				h - lw, -- 617
				edge, -- 617
				edgeA -- 617
			), -- 617
			w - lw * 1.5, -- 617
			lw / 2 -- 617
		) -- 617
		local cx0 = cornerPad -- 620
		local cy0 = cornerPad -- 620
		local cw = w - cornerPad * 2 -- 621
		local ch = h - cornerPad * 2 -- 621
		local cl = cornerLen -- 622
		local cw2 = lw -- 622
		add( -- 623
			block( -- 623
				root, -- 623
				0, -- 623
				0, -- 623
				cl, -- 623
				cw2, -- 623
				cornerColor, -- 623
				cornerA -- 623
			), -- 623
			cx0, -- 623
			cy0 -- 623
		) -- 623
		add( -- 624
			block( -- 624
				root, -- 624
				0, -- 624
				0, -- 624
				cw2, -- 624
				cl, -- 624
				cornerColor, -- 624
				cornerA -- 624
			), -- 624
			cx0, -- 624
			cy0 -- 624
		) -- 624
		add( -- 625
			block( -- 625
				root, -- 625
				0, -- 625
				0, -- 625
				cl, -- 625
				cw2, -- 625
				cornerColor, -- 625
				cornerA -- 625
			), -- 625
			cx0 + cw - cl, -- 625
			cy0 -- 625
		) -- 625
		add( -- 626
			block( -- 626
				root, -- 626
				0, -- 626
				0, -- 626
				cw2, -- 626
				cl, -- 626
				cornerColor, -- 626
				cornerA -- 626
			), -- 626
			cx0 + cw - cw2, -- 626
			cy0 -- 626
		) -- 626
		add( -- 627
			block( -- 627
				root, -- 627
				0, -- 627
				0, -- 627
				cl, -- 627
				cw2, -- 627
				cornerColor, -- 627
				cornerA -- 627
			), -- 627
			cx0, -- 627
			cy0 + ch - cw2 -- 627
		) -- 627
		add( -- 628
			block( -- 628
				root, -- 628
				0, -- 628
				0, -- 628
				cw2, -- 628
				cl, -- 628
				cornerColor, -- 628
				cornerA -- 628
			), -- 628
			cx0, -- 628
			cy0 + ch - cl -- 628
		) -- 628
		add( -- 629
			block( -- 629
				root, -- 629
				0, -- 629
				0, -- 629
				cl, -- 629
				cw2, -- 629
				cornerColor, -- 629
				cornerA -- 629
			), -- 629
			cx0 + cw - cl, -- 629
			cy0 + ch - cw2 -- 629
		) -- 629
		add( -- 630
			block( -- 630
				root, -- 630
				0, -- 630
				0, -- 630
				cw2, -- 630
				cl, -- 630
				cornerColor, -- 630
				cornerA -- 630
			), -- 630
			cx0 + cw - cw2, -- 630
			cy0 + ch - cl -- 630
		) -- 630
		local t1 = label( -- 632
			root, -- 632
			FONT_B, -- 632
			fs1, -- 632
			C_INK, -- 632
			0, -- 632
			0, -- 632
			0.5, -- 632
			ls1 -- 632
		) -- 632
		local t2 = label( -- 633
			root, -- 633
			FONT_B, -- 633
			11, -- 633
			C_VERM, -- 633
			0, -- 633
			0, -- 633
			0.5, -- 633
			ls2 -- 633
		) -- 633
		local function placeAt(by) -- 637
			for ____, p in ipairs(pp) do -- 638
				p.s.position = Vec2(x + p.rx, H - (by + p.ry)) -- 639
			end -- 639
		end -- 637
		return { -- 642
			root = root, -- 643
			place = function(____, by) -- 644
				placeAt(by) -- 644
			end, -- 644
			t1 = t1, -- 645
			t2 = t2 -- 646
		} -- 646
	end -- 591
	local banner = mkPlate( -- 650
		300, -- 650
		54, -- 650
		7, -- 650
		C_INK, -- 650
		0.95, -- 650
		3, -- 650
		10, -- 650
		4, -- 650
		0.5, -- 650
		C_INK, -- 650
		19, -- 650
		7, -- 650
		2.4 -- 650
	) -- 650
	local knock = mkPlate( -- 651
		404, -- 651
		52, -- 651
		6, -- 651
		C_VERM, -- 651
		0.85, -- 651
		3, -- 651
		11, -- 651
		5, -- 651
		0.55, -- 651
		C_VERM, -- 651
		16, -- 651
		1, -- 651
		0.8 -- 651
	) -- 651
	banner.t1.color = C_INK -- 652
	knock.t1.text = "墙外传来一声闷响。他在试。" -- 653
	knock.t2.text = "他盯得更紧了 —— 判定变窄" -- 654
	local bannerTick = block( -- 657
		plateRoot, -- 657
		0, -- 657
		0, -- 657
		4, -- 657
		54 - 24, -- 657
		C_VERM -- 657
	) -- 657
	bannerTick.visible = false -- 658
	local knockTicks = {} -- 660
	do -- 660
		local i = 0 -- 661
		while i < 6 do -- 661
			local s = block( -- 662
				plateRoot, -- 662
				0, -- 662
				0, -- 662
				14, -- 662
				2.2, -- 662
				C_VERM, -- 662
				0.3 -- 662
			) -- 662
			s.visible = false -- 663
			knockTicks[#knockTicks + 1] = s -- 664
			i = i + 1 -- 661
		end -- 661
	end -- 661
	local elapsed = 0 -- 668
	local state = 0 -- 669
	local suspicion = 0 -- 670
	local combo = 0 -- 671
	local maxCombo = 0 -- 671
	local diff = 0 -- 671
	local hits = 0 -- 672
	local misses = 0 -- 672
	local goods = 0 -- 672
	local suspPeak = 0 -- 673
	local flash = {0, 0, 0} -- 674
	local laneMiss = {0, 0, 0} -- 675
	local segIdx = -1 -- 676
	local segStart = -99 -- 676
	local knockT = 0 -- 676
	local finished = false -- 677
	local startBeat = 0 -- 678
	local seed = 20261122 -- 680
	local function rnd() -- 681
		seed = seed * 1103515245 + 12345 & 2147483647 -- 682
		return seed / 2147483647 -- 683
	end -- 681
	local function rndInt(n) -- 685
		return math.floor(rnd() * n) -- 685
	end -- 685
	local function buildChart() -- 687
		seed = 20261122 -- 688
		local out = {} -- 689
		do -- 689
			local b = 3 -- 697
			while b < 24 do -- 697
				out[#out + 1] = {b = b, lane = 1} -- 697
				b = b + 3 -- 697
			end -- 697
		end -- 697
		do -- 697
			local b = 24 -- 700
			while b < 52 do -- 700
				out[#out + 1] = {b = b, lane = (b - 24) % 4 == 0 and 1 or 0} -- 701
				b = b + 2 -- 700
			end -- 700
		end -- 700
		out[#out + 1] = {b = 52, lane = 1} -- 703
		out[#out + 1] = {b = 54, lane = 0} -- 704
		local prev = 1 -- 706
		local run = 0 -- 706
		do -- 706
			local b = 56 -- 707
			while b < 88 do -- 707
				local lane = 1 -- 708
				local gd = 0 -- 708
				repeat -- 708
					do -- 708
						local r = rnd() -- 710
						lane = r < 0.4 and 1 or (r < 0.7 and 0 or 2) -- 711
						gd = gd + 1 -- 712
					end -- 712
				until not (lane == prev and run >= 1 and gd < 12) -- 712
				run = lane == prev and run + 1 or 0 -- 714
				prev = lane -- 715
				out[#out + 1] = {b = b, lane = lane} -- 716
				b = b + 1 -- 707
			end -- 707
		end -- 707
		prev = 1 -- 719
		run = 0 -- 719
		do -- 719
			local b = 88 -- 720
			while b < 128 do -- 720
				local lane = 1 -- 721
				local gd = 0 -- 721
				repeat -- 721
					do -- 721
						local r = rnd() -- 723
						lane = r < 0.36 and 1 or (r < 0.68 and 0 or 2) -- 724
						gd = gd + 1 -- 725
					end -- 725
				until not (lane == prev and run >= 1 and gd < 12) -- 725
				run = lane == prev and run + 1 or 0 -- 727
				prev = lane -- 728
				out[#out + 1] = {b = b, lane = lane} -- 729
				if (b - 88) % 4 == 0 then -- 729
					local l2 = 0 -- 734
					repeat -- 734
						do -- 734
							l2 = rndInt(3) -- 735
						end -- 735
					until not (l2 == lane) -- 735
					out[#out + 1] = {b = b + 0.5, lane = l2} -- 736
				end -- 736
				b = b + 1 -- 720
			end -- 720
		end -- 720
		__TS__ArraySort( -- 740
			out, -- 740
			function(____, a, b) return a.b - b.b end -- 740
		) -- 740
		local ns = {} -- 741
		for ____, n in ipairs(out) do -- 742
			ns[#ns + 1] = { -- 743
				t = n.b * SPB, -- 743
				lane = n.lane, -- 743
				judged = false, -- 743
				result = 0, -- 743
				fx = 0 -- 743
			} -- 743
		end -- 743
		return ns -- 745
	end -- 687
	local notes = {} -- 748
	local function winNow() -- 750
		return WIN_BASE * WIN_MUL[diff + 1] -- 750
	end -- 750
	local function checkKnock() -- 752
		if suspicion < 100 then -- 752
			return -- 753
		end -- 753
		suspicion = 55 -- 754
		diff = math.min(3, diff + 1) -- 755
		knockT = 2.2 -- 756
	end -- 752
	local function hit(lane) -- 759
		if state == 0 then -- 759
			beginPlay() -- 760
			return -- 760
		end -- 760
		if state ~= 1 then -- 760
			return -- 761
		end -- 761
		local t = elapsed -- 762
		local win = winNow() -- 763
		local best = nil -- 765
		local bd = 1000000000 -- 766
		for ____, n in ipairs(notes) do -- 767
			do -- 767
				if n.judged or n.lane ~= lane then -- 767
					goto __continue72 -- 768
				end -- 768
				local dt = t - n.t -- 769
				if dt < -win or dt > win then -- 769
					goto __continue72 -- 770
				end -- 770
				local ad = math.abs(dt) -- 771
				if ad < bd then -- 771
					bd = ad -- 772
					best = n -- 772
				end -- 772
			end -- 772
			::__continue72:: -- 772
		end -- 772
		if best == nil then -- 772
			flash[lane + 1] = 0.6 -- 776
			Audio:play(THUD[lane + 1]) -- 777
			return -- 778
		end -- 778
		best.judged = true -- 781
		best.fx = 1 -- 782
		flash[lane + 1] = 1 -- 783
		Audio:play(THUD[lane + 1]) -- 784
		spawnHitFx(lane) -- 785
		if bd <= win * 0.5 then -- 785
			best.result = 1 -- 788
			hits = hits + 1 -- 789
			combo = combo + 1 -- 790
			if combo > maxCombo then -- 790
				maxCombo = combo -- 791
			end -- 791
			if combo % 6 == 0 then -- 791
				suspicion = math.max(0, suspicion - 2) -- 792
			end -- 792
		else -- 792
			best.result = 2 -- 794
			goods = goods + 1 -- 795
			combo = 0 -- 796
			suspicion = math.min(100, suspicion + 2) -- 797
		end -- 797
		checkKnock() -- 799
	end -- 759
	local endT = 0 -- 803
	local bgmOn = false -- 804
	local introT = 0 -- 805
	local paused = false -- 806
	local showSet = false -- 807
	local ptrX = -999 -- 809
	local ptrY = -999 -- 809
	local ptrDown = false -- 809
	local btnHov = 0 -- 810
	local btnPrs = 0 -- 810
	local function update(dt) -- 812
		if globalPaused() then -- 812
			return -- 813
		end -- 813
		if state == 0 then -- 813
			syncIntro(dt) -- 814
			return -- 814
		end -- 814
		if state == 2 then -- 814
			endT = endT + dt -- 816
			syncEnd() -- 817
			return -- 818
		end -- 818
		if paused then -- 818
			return -- 820
		end -- 820
		elapsed = elapsed + dt -- 821
		if not bgmOn and elapsed >= 0 then -- 821
			bgmOn = true -- 825
			playLevelTrack(BGM) -- 829
		end -- 829
		do -- 829
			local i = 0 -- 832
			while i < 3 do -- 832
				flash[i + 1] = math.max(0, flash[i + 1] - dt * 7) -- 833
				laneMiss[i + 1] = math.max(0, laneMiss[i + 1] - dt * 2.2) -- 834
				i = i + 1 -- 832
			end -- 832
		end -- 832
		knockT = math.max(0, knockT - dt) -- 836
		do -- 836
			local i = #particles - 1 -- 838
			while i >= 0 do -- 838
				do -- 838
					local p = particles[i + 1] -- 839
					p.life = p.life - dt * 1.6 -- 841
					if p.life <= 0 then -- 841
						__TS__ArraySplice(particles, i, 1) -- 842
						goto __continue91 -- 842
					end -- 842
					p.x = p.x + p.vx * dt -- 843
					p.y = p.y + p.vy * dt -- 844
					p.vy = p.vy + 620 * dt -- 845
					p.r = p.r + dt * 6 -- 846
				end -- 846
				::__continue91:: -- 846
				i = i - 1 -- 838
			end -- 838
		end -- 838
		for ____, n in ipairs(notes) do -- 849
			do -- 849
				if n.fx <= 0 then -- 849
					goto __continue93 -- 850
				end -- 850
				n.fx = math.max(0, n.fx - dt * 5) -- 851
			end -- 851
			::__continue93:: -- 851
		end -- 851
		if state ~= 1 then -- 851
			return -- 854
		end -- 854
		for ____, n in ipairs(notes) do -- 857
			do -- 857
				if n.judged then -- 857
					goto __continue97 -- 858
				end -- 858
				if elapsed - n.t > winNow() then -- 858
					n.judged = true -- 860
					n.result = 3 -- 861
					n.fx = 1 -- 862
					misses = misses + 1 -- 863
					combo = 0 -- 864
					suspicion = math.min(100, suspicion + 7) -- 865
					laneMiss[n.lane + 1] = 1 -- 866
					Audio:play(MISS_SFX) -- 867
					checkKnock() -- 868
				end -- 868
			end -- 868
			::__continue97:: -- 868
		end -- 868
		if suspicion > suspPeak then -- 868
			suspPeak = suspicion -- 877
		end -- 877
		local b = elapsed / SPB -- 879
		local idx = 0 -- 880
		do -- 880
			local i = 0 -- 881
			while i < #SEGS do -- 881
				if b >= SEGS[i + 1].from then -- 881
					idx = i -- 881
				end -- 881
				i = i + 1 -- 881
			end -- 881
		end -- 881
		if b >= 0 and idx ~= segIdx then -- 881
			segIdx = idx -- 882
			segStart = elapsed -- 882
		end -- 882
		if b >= TOTAL_BEATS + 1.2 then -- 882
			state = 2 -- 885
			wangzi.visible = false -- 887
			wangziLaugh.visible = true -- 888
			wangziLaugh.size = Size(300, 400) -- 890
			wangziLaugh.anchor = Vec2(0, 1) -- 891
			wangziLaugh.position = Vec2(856, H - 350) -- 892
			for ____, jl in ipairs(judgeLine) do -- 893
				jl.visible = false -- 893
			end -- 893
			hudRoot.visible = false -- 894
			plateRoot.visible = false -- 895
			endRoot.visible = true -- 896
			elapsed = 0 -- 897
			endT = 0 -- 898
			syncEnd() -- 899
		end -- 899
	end -- 812
	local function draw() -- 904
		if state == 0 then -- 904
			return -- 905
		end -- 905
		local cur = segIdx >= 0 and SEGS[segIdx + 1] or nil -- 908
		do -- 908
			local i = 0 -- 909
			while i < 3 do -- 909
				local idle = cur ~= nil and __TS__ArrayIndexOf(cur.lanes, i) < 0 -- 910
				shafts[i + 1].opacity = idle and 0.45 or 1 -- 911
				shaftDim[i + 1].visible = idle -- 912
				idleTips[i + 1].opacity = idle and 1 or 0 -- 913
				i = i + 1 -- 909
			end -- 909
		end -- 909
		do -- 909
			local i = 0 -- 917
			while i < 3 do -- 917
				judgeBand[i + 1].opacity = 0.3 * laneMiss[i + 1] -- 918
				i = i + 1 -- 917
			end -- 917
		end -- 917
		local k = 0 -- 922
		for ____, n in ipairs(notes) do -- 923
			do -- 923
				if k >= POOL then -- 923
					break -- 924
				end -- 924
				if n.result == -1 then -- 924
					goto __continue115 -- 925
				end -- 925
				if n.result == 3 and n.fx <= 0 then -- 925
					goto __continue115 -- 926
				end -- 926
				local y = JUDGE_Y - (n.t - elapsed) * PX_PER_SEC -- 927
				if y < RM_T - 34 or y > JUDGE_Y + 34 then -- 927
					goto __continue115 -- 928
				end -- 928
				local idx = k -- 930
				k = k + 1 -- 930
				local x = LANE_X0 + n.lane * (LANE_W + LANE_GAP) + 3 -- 931
				local dy = 0 -- 932
				local alpha = 1 -- 932
				local isHit = n.result == 1 or n.result == 2 -- 933
				local isMiss = n.result == 3 -- 934
				if isHit then -- 934
					alpha = n.fx -- 936
				elseif isMiss then -- 936
					alpha = n.fx * 0.6 -- 938
					dy = (1 - n.fx) * 18 -- 939
				end -- 939
				local s = isHit and kangsH[idx + 1] or (isMiss and kangsM[idx + 1] or kangsN[idx + 1]) -- 942
				kangsN[idx + 1].opacity = 0 -- 943
				kangsH[idx + 1].opacity = 0 -- 944
				kangsM[idx + 1].opacity = 0 -- 945
				s.position = Vec2(x, H - (y - 12 + dy)) -- 946
				s.opacity = alpha -- 947
			end -- 947
			::__continue115:: -- 947
		end -- 947
		do -- 947
			while k < POOL do -- 947
				kangsN[k + 1].opacity = 0 -- 950
				kangsH[k + 1].opacity = 0 -- 951
				kangsM[k + 1].opacity = 0 -- 952
				k = k + 1 -- 949
			end -- 949
		end -- 949
		local curSeg = segIdx >= 0 and SEGS[segIdx + 1] or nil -- 958
		do -- 958
			local i = 0 -- 959
			while i < 3 do -- 959
				local idle = curSeg ~= nil and __TS__ArrayIndexOf(curSeg.lanes, i) < 0 -- 960
				local f = flash[i + 1] -- 961
				local hit = f > 0.02 -- 962
				millDiscs[i + 1].visible = not idle and not hit -- 964
				millIdles[i + 1].visible = idle and not hit -- 965
				millHis[i + 1].visible = not idle and hit -- 966
				millHis[i + 1].opacity = f -- 967
				millHisIdle[i + 1].visible = idle and hit -- 968
				millHisIdle[i + 1].opacity = f -- 969
				local sk = millSparks[i + 1] -- 971
				if f > 0.06 then -- 971
					local kk = 0.62 + 0.38 * (1 - f) -- 973
					sk.visible = true -- 974
					sk.opacity = 0.5 * f -- 975
					sk.size = Size(136 * kk, 136 * kk) -- 976
					sk.anchor = Vec2(0.5, 0.5) -- 977
					sk.position = Vec2(LANE_CX[i + 1], H - MILL_CY) -- 978
				else -- 978
					sk.visible = false -- 980
				end -- 980
				local ea = idle and 0.42 or 0.9 -- 982
				local ebase = i * 4 -- 983
				millEdges[ebase + 1].opacity = ea -- 984
				millEdges[ebase + 1 + 1].opacity = ea -- 985
				millEdges[ebase + 2 + 1].opacity = ea -- 986
				millEdges[ebase + 3 + 1].opacity = ea -- 987
				millKeys[i + 1].color = idle and Color(36, 73, 70, 77) or Color(36, 73, 70, 148) -- 988
				millMiss[i + 1].opacity = 0.62 * laneMiss[i + 1] -- 989
				i = i + 1 -- 959
			end -- 959
		end -- 959
		do -- 959
			local i = 0 -- 993
			while i < PART_N do -- 993
				do -- 993
					local sp = partSprites[i + 1] -- 994
					local fl = partFills[i + 1] -- 995
					local p = i < #particles and particles[i + 1] or nil -- 996
					if p == nil then -- 996
						sp.opacity = 0 -- 997
						fl.opacity = 0 -- 997
						goto __continue130 -- 997
					end -- 997
					local pa = math.min(1, p.life) -- 998
					sp.size = Size(p.s + 1.2, p.s + 1.2) -- 1000
					sp.anchor = Vec2(0.5, 0.5) -- 1001
					sp.position = Vec2(p.x, H - p.y) -- 1002
					sp.angle = p.r * 57.29578 -- 1003
					sp.opacity = 0.5 * pa -- 1004
					fl.size = Size(p.s, p.s) -- 1005
					fl.anchor = Vec2(0.5, 0.5) -- 1006
					fl.position = Vec2(p.x, H - p.y) -- 1007
					fl.angle = p.r * 57.29578 -- 1008
					fl.opacity = pa -- 1009
				end -- 1009
				::__continue130:: -- 1009
				i = i + 1 -- 993
			end -- 993
		end -- 993
		guard.position = Vec2(1058 + suspicion * 0.34, H - (CT_B - 4 - 114)) -- 1014
		do -- 1014
			local i = 0 -- 1017
			while i < #SEGS do -- 1017
				local seg = SEGS[i + 1] -- 1018
				local share = (seg.to - seg.from) / TOTAL_BEATS -- 1019
				local w = (PB_W - PB_GAP * 3) * share -- 1020
				local t0 = seg.from * SPB -- 1021
				local t1 = seg.to * SPB -- 1021
				local tt = math.max(0, elapsed) -- 1022
				local p = math.max( -- 1023
					0, -- 1023
					math.min(1, (tt - t0) / (t1 - t0)) -- 1023
				) -- 1023
				local active = i == segIdx -- 1024
				pbFill[i + 1].size = Size( -- 1026
					math.max(1, (w - 3.2) * p), -- 1026
					PB_H - 3.2 -- 1026
				) -- 1026
				pbFill[i + 1].anchor = Vec2(0, 1) -- 1027
				pbFill[i + 1].color = active and C_VERM or Color(36, 73, 70, 158) -- 1028
				pbName[i + 1].color = active and Color(36, 73, 70, 242) or Color(36, 73, 70, 102) -- 1029
				local bi = i * 4 -- 1030
				local ea = active and 0.8 or 0.34 -- 1031
				pbEdge[bi + 1].opacity = ea -- 1032
				pbEdge[bi + 1 + 1].opacity = ea -- 1033
				pbEdge[bi + 2 + 1].opacity = ea -- 1034
				pbEdge[bi + 3 + 1].opacity = ea -- 1035
				pbTick[i + 1].visible = active -- 1036
				i = i + 1 -- 1017
			end -- 1017
		end -- 1017
		local sp2 = math.min(1, suspicion / 100) -- 1040
		local warn = sp2 > 0.75 -- 1041
		susFill.size = Size( -- 1042
			math.max(1, (SBW - 4) * sp2), -- 1042
			SH - 4 -- 1042
		) -- 1042
		susFill.anchor = Vec2(0, 1) -- 1043
		susFill.color = warn and C_VERM or Color(36, 73, 70, 178) -- 1044
		susTip.color = warn and C_VERM or Color(36, 73, 70, 97) -- 1045
		susTip.text = warn and "他起疑了" or ("难度 " .. tostring(diff + 1)) .. "/4" -- 1046
		local seg = SEGS[segIdx + 1] -- 1049
		if seg ~= nil then -- 1049
			local el = elapsed - segStart -- 1051
			if el >= 0 and el < 2.6 then -- 1051
				local a = math.min(1, el / 0.22) * math.min(1, (2.6 - el) / 0.6) -- 1053
				banner.root.visible = true -- 1054
				banner.root.opacity = a -- 1055
				banner:place(92) -- 1056
				banner.t1.position = Vec2(W / 2 + 8, H - (92 + 25) + 19) -- 1057
				banner.t1.text = seg.name -- 1058
				banner.t2.position = Vec2(W / 2 + 8, H - (92 + 43) + 11) -- 1059
				banner.t2.text = seg.tag -- 1060
				bannerTick.visible = true -- 1061
				bannerTick.position = Vec2((W - 300) / 2 + 12, H - (92 + 12)) -- 1062
				bannerSpark.opacity = 0.16 * a -- 1063
			else -- 1063
				banner.root.visible = false -- 1065
				bannerTick.visible = false -- 1066
				bannerSpark.opacity = 0 -- 1067
			end -- 1067
		else -- 1067
			banner.root.visible = false -- 1070
			bannerTick.visible = false -- 1071
			bannerSpark.opacity = 0 -- 1072
		end -- 1072
		if knockT > 0 then -- 1072
			local a = math.min(1, knockT / 0.4) -- 1077
			knock.root.visible = true -- 1078
			knock.root.opacity = a -- 1079
			knock:place(86) -- 1080
			knock.t1.position = Vec2(W / 2, H - (86 + 23) + 16) -- 1081
			knock.t2.position = Vec2(W / 2, H - (86 + 42) + 11) -- 1082
			local kx = (W - 404) / 2 -- 1083
			do -- 1083
				local i = 0 -- 1084
				while i < 3 do -- 1084
					local dy = (i - 1) * 12 -- 1085
					local l = knockTicks[i * 2 + 1] -- 1086
					local r = knockTicks[i * 2 + 1 + 1] -- 1086
					l.visible = true -- 1087
					l.position = Vec2(kx - 10 - 14, H - (86 + 26 + dy * 1.5)) -- 1088
					r.visible = true -- 1089
					r.position = Vec2(kx + 404 + 10, H - (86 + 26 + dy * 1.5)) -- 1090
					i = i + 1 -- 1084
				end -- 1084
			end -- 1084
		else -- 1084
			knock.root.visible = false -- 1093
			for ____, s in ipairs(knockTicks) do -- 1094
				s.visible = false -- 1094
			end -- 1094
		end -- 1094
		pauseRoot.visible = paused -- 1098
		setRoot.visible = showSet -- 1099
	end -- 904
	local introRoot = Node() -- 1105
	introRoot.size = Size(W, H) -- 1106
	introRoot.anchor = Vec2(0, 0) -- 1107
	introRoot.position = Vec2(0, 0) -- 1108
	introRoot:addTo(layer) -- 1109
	block( -- 1113
		introRoot, -- 1113
		0, -- 1113
		140, -- 1113
		W, -- 1113
		30, -- 1113
		C_BEAM -- 1113
	) -- 1113
	block( -- 1114
		introRoot, -- 1114
		0, -- 1114
		141, -- 1114
		W, -- 1114
		3, -- 1114
		C_PAPER, -- 1114
		0.42 -- 1114
	) -- 1114
	block( -- 1115
		introRoot, -- 1115
		0, -- 1115
		149, -- 1115
		W, -- 1115
		1.4, -- 1115
		C_INK, -- 1115
		0.16 -- 1115
	) -- 1115
	block( -- 1116
		introRoot, -- 1116
		0, -- 1116
		157, -- 1116
		W, -- 1116
		1.4, -- 1116
		C_INK, -- 1116
		0.16 -- 1116
	) -- 1116
	block( -- 1117
		introRoot, -- 1117
		0, -- 1117
		168.4, -- 1117
		W, -- 1117
		3.2, -- 1117
		C_INK, -- 1117
		0.95 -- 1117
	) -- 1117
	do -- 1117
		local i = 0 -- 1120
		while i < 10 do -- 1120
			local bw = 92 -- 1121
			local al = 0 -- 1122
			if i < 6 then -- 1122
				al = 0.97 - i * 0.0083 -- 1123
			else -- 1123
				al = 0.92 * (1 - (i - 5.8) / 4.2) -- 1123
			end -- 1123
			block( -- 1124
				introRoot, -- 1124
				i * bw, -- 1124
				CT_B, -- 1124
				bw + 0.5, -- 1124
				H - CT_B, -- 1124
				C_PAPER, -- 1124
				math.max(0, al) -- 1124
			) -- 1124
			i = i + 1 -- 1120
		end -- 1120
	end -- 1120
	local introBurst = img( -- 1129
		introRoot, -- 1129
		"Image/StartUI/lv2_burst.png", -- 1129
		250 - 340, -- 1129
		330 - 340, -- 1129
		680, -- 1129
		680 -- 1129
	) -- 1129
	introBurst.opacity = 0 -- 1130
	local introShadow = img( -- 1134
		introRoot, -- 1134
		"Image/StartUI/lv2_shadow.png", -- 1134
		1060 - 96, -- 1134
		712 - 13, -- 1134
		192, -- 1134
		26 -- 1134
	) -- 1134
	introShadow.opacity = 0 -- 1135
	local introWz = img( -- 1136
		introRoot, -- 1136
		"Image/StartUI/face_smile.png", -- 1136
		918, -- 1136
		316, -- 1136
		286, -- 1136
		384 -- 1136
	) -- 1136
	introWz.opacity = 0 -- 1137
	local introSeal = block( -- 1140
		introRoot, -- 1140
		112, -- 1140
		196, -- 1140
		38, -- 1140
		38, -- 1140
		C_VERM -- 1140
	) -- 1140
	introSeal.opacity = 0 -- 1141
	local introSealLb = label( -- 1142
		introRoot, -- 1142
		FONT_B, -- 1142
		21, -- 1142
		C_PAPER2, -- 1142
		131, -- 1142
		222, -- 1142
		0.5, -- 1142
		0 -- 1142
	) -- 1142
	introSealLb.text = "贰" -- 1143
	introSealLb.opacity = 0 -- 1144
	local introQian = label( -- 1145
		introRoot, -- 1145
		FONT_B, -- 1145
		14, -- 1145
		Color(36, 73, 70, 140), -- 1145
		162, -- 1145
		224, -- 1145
		0, -- 1145
		4 -- 1145
	) -- 1145
	introQian.text = "关 前" -- 1146
	introQian.opacity = 0 -- 1147
	local introTitle = img( -- 1151
		introRoot, -- 1151
		"Image/StartUI/lv2_title.png", -- 1151
		96, -- 1151
		342 - 105, -- 1151
		320, -- 1151
		130 -- 1151
	) -- 1151
	introTitle.opacity = 0 -- 1152
	local introRule = block( -- 1154
		introRoot, -- 1154
		112, -- 1154
		366, -- 1154
		1, -- 1154
		4, -- 1154
		C_VERM -- 1154
	) -- 1154
	local introL1 = label( -- 1156
		introRoot, -- 1156
		FONT_B, -- 1156
		22, -- 1156
		Color(36, 73, 70, 219), -- 1156
		112, -- 1156
		434, -- 1156
		0, -- 1156
		1.4 -- 1156
	) -- 1156
	introL1.text = "围城最怕的不是打，是饿。" -- 1157
	introL1.opacity = 0 -- 1158
	local introL2 = label( -- 1159
		introRoot, -- 1159
		FONT_B, -- 1159
		22, -- 1159
		Color(36, 73, 70, 219), -- 1159
		112, -- 1159
		474, -- 1159
		0, -- 1159
		1.4 -- 1159
	) -- 1159
	introL2.text = "粮吃完了，城自己就垮。" -- 1160
	introL2.opacity = 0 -- 1161
	local introSep = block( -- 1163
		introRoot, -- 1163
		112, -- 1163
		515, -- 1163
		1, -- 1163
		2, -- 1163
		C_INK, -- 1163
		0.32 -- 1163
	) -- 1163
	local introH1 = label( -- 1165
		introRoot, -- 1165
		FONT_B, -- 1165
		13.5, -- 1165
		Color(36, 73, 70, 158), -- 1165
		112, -- 1165
		558, -- 1165
		0, -- 1165
		1 -- 1165
	) -- 1165
	introH1.text = "1　2　3　或者点下面三台砻" -- 1166
	introH1.opacity = 0 -- 1167
	local introH2 = label( -- 1168
		introRoot, -- 1168
		FONT_R, -- 1168
		13.5, -- 1168
		Color(36, 73, 70, 158), -- 1168
		112, -- 1168
		586, -- 1168
		0, -- 1168
		0.6 -- 1168
	) -- 1168
	introH2.text = "糠落到砻口时敲。漏一下，城外就听见里面停了。" -- 1169
	introH2.opacity = 0 -- 1170
	local introBtnShadow = block( -- 1173
		introRoot, -- 1173
		120, -- 1173
		648, -- 1173
		240, -- 1173
		60, -- 1173
		C_INK, -- 1173
		0 -- 1173
	) -- 1173
	local introBtn = block( -- 1174
		introRoot, -- 1174
		112, -- 1174
		640, -- 1174
		240, -- 1174
		60, -- 1174
		C_PAPER2, -- 1174
		0 -- 1174
	) -- 1174
	local introBtnTint = block( -- 1175
		introRoot, -- 1175
		114, -- 1175
		642, -- 1175
		236, -- 1175
		56, -- 1175
		C_VERM, -- 1175
		0 -- 1175
	) -- 1175
	local introBtnEdge = {} -- 1176
	introBtnEdge[#introBtnEdge + 1] = block( -- 1177
		introRoot, -- 1177
		113.5, -- 1177
		641.5, -- 1177
		237, -- 1177
		3, -- 1177
		C_INK, -- 1177
		0 -- 1177
	) -- 1177
	introBtnEdge[#introBtnEdge + 1] = block( -- 1178
		introRoot, -- 1178
		113.5, -- 1178
		696.5, -- 1178
		237, -- 1178
		3, -- 1178
		C_INK, -- 1178
		0 -- 1178
	) -- 1178
	introBtnEdge[#introBtnEdge + 1] = block( -- 1179
		introRoot, -- 1179
		113.5, -- 1179
		641.5, -- 1179
		3, -- 1179
		57, -- 1179
		C_INK, -- 1179
		0 -- 1179
	) -- 1179
	introBtnEdge[#introBtnEdge + 1] = block( -- 1180
		introRoot, -- 1180
		349.5, -- 1180
		641.5, -- 1180
		3, -- 1180
		57, -- 1180
		C_INK, -- 1180
		0 -- 1180
	) -- 1180
	local introBtnLb = label( -- 1181
		introRoot, -- 1181
		FONT_B, -- 1181
		21, -- 1181
		C_INK, -- 1181
		232, -- 1181
		678, -- 1181
		0.5, -- 1181
		10 -- 1181
	) -- 1181
	introBtnLb.text = "开 始" -- 1182
	introBtnLb.opacity = 0 -- 1183
	local introTip = label( -- 1184
		introRoot, -- 1184
		FONT_R, -- 1184
		13, -- 1184
		Color(36, 73, 70, 133), -- 1184
		378, -- 1184
		677, -- 1184
		0, -- 1184
		1.6 -- 1184
	) -- 1184
	introTip.text = "点任意处 / 空格 / 123" -- 1185
	introTip.opacity = 0 -- 1186
	local introHorizon = block( -- 1188
		introRoot, -- 1188
		0, -- 1188
		BASE_T - 1.5, -- 1188
		W, -- 1188
		3, -- 1188
		C_INK, -- 1188
		0 -- 1188
	) -- 1188
	local introFoot = label( -- 1189
		introRoot, -- 1189
		FONT_R, -- 1189
		11, -- 1189
		Color(36, 73, 70, 102), -- 1189
		112, -- 1189
		764, -- 1189
		0, -- 1189
		1.2 -- 1189
	) -- 1189
	introFoot.text = "永昌堡 · 嘉靖四十年 · 五月" -- 1190
	introFoot.opacity = 0 -- 1191
	syncIntro = function(dt) -- 1193
		introT = introT + dt -- 1194
		local function ease(t0, dur) -- 1195
			local k = math.min( -- 1196
				1, -- 1196
				math.max(0, (introT - t0) / dur) -- 1196
			) -- 1196
			return 1 - (1 - k) ^ 3 -- 1197
		end -- 1195
		local aLines = ease(0.1, 0.75) -- 1202
		introBurst.opacity = aLines * 0.95 -- 1203
		introBurst.angle = math.sin(introT * 0.35) * 0.7 -- 1204
		local aWz = ease(0.16, 0.72) -- 1207
		local dx = (1 - aWz) * 48 -- 1208
		local bob = math.sin(introT * 1.45) * 2.2 -- 1209
		introWz.position = Vec2(918 + dx, H - (316 + bob)) -- 1210
		introWz.opacity = 0.98 * aWz -- 1211
		introShadow.position = Vec2(1060 - 96 + dx, H - 712) -- 1212
		introShadow.opacity = aWz -- 1213
		local aSeal = ease(0.34, 0.28) -- 1216
		local kSeal = 1 + 1.5 * (1 - aSeal) -- 1217
		introSeal.opacity = aSeal -- 1218
		introSeal.size = Size(38 * kSeal, 38 * kSeal) -- 1219
		introSeal.anchor = Vec2(0.5, 0.5) -- 1220
		introSeal.position = Vec2(131, H - 215) -- 1221
		introSealLb.opacity = aSeal -- 1222
		introQian.opacity = aSeal -- 1223
		local aTitle = ease(0.46, 0.55) -- 1226
		introTitle.opacity = aTitle -- 1227
		introTitle.position = Vec2(96 + (1 - aTitle) * 44, H - (342 - 105)) -- 1228
		local aRule = ease(0.74, 0.42) -- 1231
		introRule.size = Size( -- 1232
			math.max(1, 128 * aRule), -- 1232
			4 -- 1232
		) -- 1232
		introRule.anchor = Vec2(0, 1) -- 1233
		local function lineIn(t0, lb, y) -- 1236
			local a = ease(t0, 0.5) -- 1237
			lb.opacity = a -- 1238
			lb.position = Vec2(112, H - (y + (1 - a) * 12) + 22) -- 1239
		end -- 1236
		lineIn(0.88, introL1, 434) -- 1241
		lineIn(1.02, introL2, 474) -- 1242
		local aSep = ease(1.18, 0.42) -- 1245
		introSep.size = Size( -- 1246
			math.max(1, 448 * aSep), -- 1246
			2 -- 1246
		) -- 1246
		introSep.anchor = Vec2(0, 1) -- 1247
		local aHint = ease(1.34, 0.5) -- 1250
		introH1.opacity = aHint -- 1251
		introH2.opacity = aHint -- 1252
		local aBtn = ease(1.52, 0.5) -- 1255
		local pulse = 0.5 + 0.5 * math.sin(introT * 2.3) -- 1256
		local kBtn = 0.9 + 0.1 * aBtn -- 1257
		local bcx = 112 + 120 -- 1258
		local bcy = 640 + 30 -- 1258
		local inBtn = ptrX >= 112 and ptrX <= 352 and ptrY >= 640 and ptrY <= 700 -- 1262
		btnHov = approach(btnHov, inBtn and 1 or 0, dt * 8) -- 1263
		btnPrs = approach(btnPrs, inBtn and ptrDown and 1 or 0, dt * 14) -- 1264
		local be = btnHov * btnHov * (3 - 2 * btnHov) -- 1265
		local boff = 3 * be + 2 * btnPrs -- 1266
		local bdim = be * 0.55 + btnPrs * 0.35 -- 1267
		local list = { -- 1269
			introBtnShadow, -- 1269
			introBtn, -- 1269
			introBtnTint, -- 1269
			introBtnEdge[1], -- 1270
			introBtnEdge[2], -- 1270
			introBtnEdge[3], -- 1270
			introBtnEdge[4] -- 1270
		} -- 1270
		local sw = { -- 1271
			240, -- 1271
			240, -- 1271
			236, -- 1271
			237, -- 1271
			237, -- 1271
			3, -- 1271
			3 -- 1271
		} -- 1271
		local sh = { -- 1272
			60, -- 1272
			60, -- 1272
			56, -- 1272
			3, -- 1272
			3, -- 1272
			57, -- 1272
			57 -- 1272
		} -- 1272
		local ox = { -- 1273
			8, -- 1273
			0, -- 1273
			2, -- 1273
			1.5, -- 1273
			1.5, -- 1273
			1.5, -- 1273
			237.5 -- 1273
		} -- 1273
		local oy = { -- 1274
			8, -- 1274
			0, -- 1274
			2, -- 1274
			1.5, -- 1274
			56.5, -- 1274
			1.5, -- 1274
			1.5 -- 1274
		} -- 1274
		do -- 1274
			local i = 0 -- 1275
			while i < 7 do -- 1275
				local s = list[i + 1] -- 1276
				s.size = Size(sw[i + 1] * kBtn, sh[i + 1] * kBtn) -- 1277
				s.anchor = Vec2(0, 1) -- 1278
				local mv = i == 0 and 0 or boff -- 1280
				s.position = Vec2(bcx - 120 * kBtn + ox[i + 1] * kBtn + mv, H - (bcy - 30 * kBtn + oy[i + 1] * kBtn - mv)) -- 1281
				if i == 2 then -- 1281
					s.opacity = aBtn * (0.1 + 0.14 * pulse) -- 1286
				else -- 1286
					s.opacity = aBtn -- 1288
				end -- 1288
				i = i + 1 -- 1275
			end -- 1275
		end -- 1275
		introBtn.color = Color( -- 1293
			math.floor(243 - bdim * 37 + 0.5), -- 1294
			math.floor(234 - bdim * 31 + 0.5), -- 1294
			math.floor(211 - bdim * 27 + 0.5), -- 1294
			255 -- 1294
		) -- 1294
		introBtnLb.opacity = aBtn -- 1296
		introBtnLb.position = Vec2(bcx + boff, H - 678 + 21 - boff) -- 1297
		introTip.opacity = aBtn * 0.9 -- 1298
		local aFoot = ease(1.75, 0.6) -- 1300
		introHorizon.opacity = 0.55 * aFoot -- 1301
		introFoot.opacity = aFoot -- 1302
	end -- 1193
	endRoot = Node() -- 1311
	endRoot.size = Size(W, H) -- 1312
	endRoot.anchor = Vec2(0, 0) -- 1313
	endRoot.position = Vec2(0, 0) -- 1314
	endRoot.visible = false -- 1315
	endRoot:addTo(layer) -- 1316
	block( -- 1319
		endRoot, -- 1319
		0, -- 1319
		0, -- 1319
		W, -- 1319
		H, -- 1319
		Color(255, 248, 228, 255), -- 1319
		0.3 -- 1319
	) -- 1319
	img( -- 1321
		endRoot, -- 1321
		"Image/StartUI/lv2_dawn.png", -- 1321
		0, -- 1321
		0, -- 1321
		W, -- 1321
		H -- 1321
	) -- 1321
	block( -- 1325
		endRoot, -- 1325
		0, -- 1325
		BASE_T - 1.5, -- 1325
		W, -- 1325
		3, -- 1325
		C_INK, -- 1325
		0.55 -- 1325
	) -- 1325
	local endSeal = block( -- 1328
		endRoot, -- 1328
		112, -- 1328
		196, -- 1328
		38, -- 1328
		38, -- 1328
		C_VERM -- 1328
	) -- 1328
	local endSealLb = label( -- 1330
		endRoot, -- 1330
		FONT_B, -- 1330
		28, -- 1330
		C_PAPER2, -- 1330
		131, -- 1330
		215, -- 1330
		0.5, -- 1330
		0 -- 1330
	) -- 1330
	endSealLb.text = "胜" -- 1331
	local endTag = label( -- 1332
		endRoot, -- 1332
		FONT_B, -- 1332
		14, -- 1332
		Color(36, 73, 70, 140), -- 1332
		162, -- 1332
		224, -- 1332
		0, -- 1332
		4 -- 1332
	) -- 1332
	endTag.text = "关 后" -- 1333
	local GX = 538 -- 1336
	local GY = 190 -- 1336
	local GS = 44 -- 1336
	local GW = 2.6 -- 1336
	local endGradeEdges = { -- 1337
		block( -- 1338
			endRoot, -- 1338
			GX, -- 1338
			GY, -- 1338
			GS, -- 1338
			GW, -- 1338
			C_VERM -- 1338
		), -- 1338
		block( -- 1339
			endRoot, -- 1339
			GX, -- 1339
			GY + GS - GW, -- 1339
			GS, -- 1339
			GW, -- 1339
			C_VERM -- 1339
		), -- 1339
		block( -- 1340
			endRoot, -- 1340
			GX, -- 1340
			GY, -- 1340
			GW, -- 1340
			GS, -- 1340
			C_VERM -- 1340
		), -- 1340
		block( -- 1341
			endRoot, -- 1341
			GX + GS - GW, -- 1341
			GY, -- 1341
			GW, -- 1341
			GS, -- 1341
			C_VERM -- 1341
		) -- 1341
	} -- 1341
	local endGradeLb = label( -- 1343
		endRoot, -- 1343
		FONT_B, -- 1343
		26, -- 1343
		C_VERM, -- 1343
		GX + GS / 2, -- 1343
		GY + GS / 2 + 9, -- 1343
		0.5, -- 1343
		0 -- 1343
	) -- 1343
	endGradeLb.text = "甲" -- 1344
	local endGradeTip = label( -- 1345
		endRoot, -- 1345
		FONT_R, -- 1345
		10, -- 1345
		Color(36, 73, 70, 115), -- 1345
		GX + GS / 2, -- 1345
		GY + 56, -- 1345
		0.5, -- 1345
		2 -- 1345
	) -- 1345
	endGradeTip.text = "今夜评级" -- 1346
	local endTitle = img( -- 1349
		endRoot, -- 1349
		"Image/StartUI/lv2_title_end.png", -- 1349
		82, -- 1349
		322 - 78, -- 1349
		380, -- 1349
		100 -- 1349
	) -- 1349
	endTitle.opacity = 0 -- 1350
	local endRule = block( -- 1353
		endRoot, -- 1353
		112, -- 1353
		346, -- 1353
		1, -- 1353
		4, -- 1353
		C_VERM -- 1353
	) -- 1353
	local endL1 = label( -- 1354
		endRoot, -- 1354
		FONT_B, -- 1354
		22, -- 1354
		Color(36, 73, 70, 224), -- 1354
		112, -- 1354
		402, -- 1354
		0, -- 1354
		1.4 -- 1354
	) -- 1354
	endL1.text = "那一夜，砻就没停过。" -- 1355
	local endL2 = label( -- 1356
		endRoot, -- 1356
		FONT_B, -- 1356
		22, -- 1356
		Color(36, 73, 70, 224), -- 1356
		112, -- 1356
		440, -- 1356
		0, -- 1356
		1.4 -- 1356
	) -- 1356
	endL2.text = "停一下，外面就听出来了。" -- 1357
	local endSep = block( -- 1358
		endRoot, -- 1358
		112, -- 1358
		482, -- 1358
		1, -- 1358
		2, -- 1358
		C_INK, -- 1358
		0.32 -- 1358
	) -- 1358
	local STAT_K = {"命中", "漏击", "最大连击", "疑心峰值"} -- 1361
	local STAT_Y = {516, 541, 566, 591} -- 1362
	local endStatK = {} -- 1363
	local endStatV = {} -- 1364
	local endStatBg = {} -- 1365
	local endStatFill = {} -- 1366
	do -- 1366
		local i = 0 -- 1367
		while i < 4 do -- 1367
			local y = STAT_Y[i + 1] -- 1368
			local k = label( -- 1369
				endRoot, -- 1369
				FONT_R, -- 1369
				14, -- 1369
				Color(36, 73, 70, 153), -- 1369
				112, -- 1369
				y, -- 1369
				0, -- 1369
				1.2 -- 1369
			) -- 1369
			k.text = STAT_K[i + 1] -- 1370
			local v = label( -- 1371
				endRoot, -- 1371
				FONT_B, -- 1371
				15, -- 1371
				C_INK, -- 1371
				300, -- 1371
				y, -- 1371
				1, -- 1371
				0.8 -- 1371
			) -- 1371
			endStatK[#endStatK + 1] = k -- 1372
			endStatV[#endStatV + 1] = v -- 1373
			endStatBg[#endStatBg + 1] = block( -- 1374
				endRoot, -- 1374
				320, -- 1374
				y - 12, -- 1374
				180, -- 1374
				5, -- 1374
				C_INK, -- 1374
				0.1 -- 1374
			) -- 1374
			endStatFill[#endStatFill + 1] = block( -- 1375
				endRoot, -- 1375
				320, -- 1375
				y - 12, -- 1375
				1, -- 1375
				5, -- 1375
				C_INK, -- 1375
				0.62 -- 1375
			) -- 1375
			i = i + 1 -- 1367
		end -- 1367
	end -- 1367
	local endL3 = label( -- 1379
		endRoot, -- 1379
		FONT_B, -- 1379
		16, -- 1379
		Color(36, 73, 70, 204), -- 1379
		112, -- 1379
		630, -- 1379
		0, -- 1379
		1.2 -- 1379
	) -- 1379
	endL3.text = "可光靠耳朵骗不住人，城里得真有粮。" -- 1380
	local ebtns = {} -- 1388
	local EBTN = {{ -- 1389
		x = 112, -- 1390
		y = 660, -- 1390
		w = 240, -- 1390
		h = 60, -- 1390
		label = "好", -- 1390
		sub = "去看看他们的田" -- 1390
	}, { -- 1390
		x = 376, -- 1391
		y = 660, -- 1391
		w = 168, -- 1391
		h = 60, -- 1391
		label = "再来一次", -- 1391
		sub = "按 R" -- 1391
	}} -- 1391
	for ____, d in ipairs(EBTN) do -- 1393
		local sh = block( -- 1394
			endRoot, -- 1394
			d.x + 8, -- 1394
			d.y + 8, -- 1394
			d.w, -- 1394
			d.h, -- 1394
			C_INK, -- 1394
			0.88 -- 1394
		) -- 1394
		local pn = block( -- 1395
			endRoot, -- 1395
			d.x, -- 1395
			d.y, -- 1395
			d.w, -- 1395
			d.h, -- 1395
			Color(246, 240, 223, 255) -- 1395
		) -- 1395
		local ed = { -- 1396
			block( -- 1397
				endRoot, -- 1397
				d.x + 1.5, -- 1397
				d.y + 1.5, -- 1397
				d.w - 3, -- 1397
				3, -- 1397
				C_INK, -- 1397
				0.95 -- 1397
			), -- 1397
			block( -- 1398
				endRoot, -- 1398
				d.x + 1.5, -- 1398
				d.y + d.h - 4.5, -- 1398
				d.w - 3, -- 1398
				3, -- 1398
				C_INK, -- 1398
				0.95 -- 1398
			), -- 1398
			block( -- 1399
				endRoot, -- 1399
				d.x + 1.5, -- 1399
				d.y + 1.5, -- 1399
				3, -- 1399
				d.h - 3, -- 1399
				C_INK, -- 1399
				0.95 -- 1399
			), -- 1399
			block( -- 1400
				endRoot, -- 1400
				d.x + d.w - 4.5, -- 1400
				d.y + 1.5, -- 1400
				3, -- 1400
				d.h - 3, -- 1400
				C_INK, -- 1400
				0.95 -- 1400
			) -- 1400
		} -- 1400
		local lb = label( -- 1402
			endRoot, -- 1402
			FONT_B, -- 1402
			20, -- 1402
			C_INK, -- 1402
			d.x + d.w / 2, -- 1402
			d.y + 22, -- 1402
			0.5, -- 1402
			10 -- 1402
		) -- 1402
		lb.text = d.label -- 1403
		local sb = label( -- 1404
			endRoot, -- 1404
			FONT_R, -- 1404
			9, -- 1404
			Color(36, 73, 70, 128), -- 1404
			d.x + d.w / 2, -- 1404
			d.y + 46, -- 1404
			0.5, -- 1404
			0.6 -- 1404
		) -- 1404
		sb.text = d.sub -- 1405
		ebtns[#ebtns + 1] = { -- 1406
			x = d.x, -- 1406
			y = d.y, -- 1406
			w = d.w, -- 1406
			h = d.h, -- 1406
			sh = sh, -- 1406
			pn = pn, -- 1406
			ed = ed, -- 1406
			lb = lb, -- 1406
			sb = sb -- 1406
		} -- 1406
	end -- 1406
	local ebHov = {0, 0} -- 1408
	local ebPrs = {0, 0} -- 1409
	local endFoot = label( -- 1412
		endRoot, -- 1412
		FONT_R, -- 1412
		11, -- 1412
		Color(36, 73, 70, 102), -- 1412
		112, -- 1412
		764, -- 1412
		0, -- 1412
		1.2 -- 1412
	) -- 1412
	endFoot.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 1413
	local function endBtnAt(mx, my) -- 1415
		do -- 1415
			local i = 0 -- 1416
			while i < #ebtns do -- 1416
				local b = ebtns[i + 1] -- 1417
				if mx >= b.x and mx <= b.x + b.w and my >= b.y and my <= b.y + b.h then -- 1417
					return i -- 1418
				end -- 1418
				i = i + 1 -- 1416
			end -- 1416
		end -- 1416
		return -1 -- 1420
	end -- 1415
	local function setEndStats() -- 1424
		local s = {hits, misses, maxCombo, suspPeak} -- 1425
		local texts = { -- 1426
			(tostring(hits) .. " / ") .. tostring(hits + misses), -- 1427
			tostring(misses) .. " 次", -- 1428
			tostring(maxCombo), -- 1429
			tostring(math.floor(suspPeak + 0.5)) .. "%" -- 1430
		} -- 1430
		local rates = { -- 1432
			hits / math.max(1, hits + misses), -- 1432
			misses / math.max(1, hits + misses), -- 1432
			0, -- 1432
			suspPeak / 100 -- 1432
		} -- 1432
		do -- 1432
			local i = 0 -- 1433
			while i < 4 do -- 1433
				endStatV[i + 1].text = texts[i + 1] -- 1434
				local w = rates[i + 1] > 0 and math.max(2, 180 * rates[i + 1]) or 1 -- 1435
				endStatFill[i + 1].size = Size(w, 5) -- 1436
				endStatFill[i + 1].anchor = Vec2(0, 1) -- 1437
				endStatFill[i + 1].color = i == 3 and C_VERM or C_INK -- 1438
				i = i + 1 -- 1433
			end -- 1433
		end -- 1433
		endStatFill[3].opacity = 0 -- 1440
	end -- 1424
	syncEnd = function() -- 1443
		setEndStats() -- 1444
		local sp = ease3(endT, 0.1, 0.26) -- 1447
		endSeal.opacity = sp -- 1448
		endSealLb.opacity = sp -- 1449
		endTag.opacity = sp -- 1450
		local ks = 1 + 1.4 * (1 - sp) -- 1451
		endSeal.size = Size(38 * ks, 38 * ks) -- 1452
		endSeal.anchor = Vec2(0.5, 0.5) -- 1453
		endSeal.position = Vec2(131, H - 215) -- 1454
		local gp = ease3(endT, 1.3, 0.26) -- 1457
		for ____, e in ipairs(endGradeEdges) do -- 1458
			e.opacity = gp -- 1458
		end -- 1458
		endGradeLb.opacity = gp -- 1459
		endGradeTip.opacity = gp * 0.9 -- 1460
		local gk = 1 + 1.4 * (1 - gp) -- 1461
		local gw2 = 44 * gk -- 1462
		local gcx = GX + GS / 2 -- 1463
		local gcy = GY + GS / 2 -- 1463
		endGradeEdges[1].size = Size(gw2, GW) -- 1464
		endGradeEdges[1].anchor = Vec2(0.5, 0.5) -- 1465
		endGradeEdges[1].position = Vec2(gcx, H - (gcy - gw2 / 2 + GW / 2)) -- 1466
		endGradeEdges[2].size = Size(gw2, GW) -- 1467
		endGradeEdges[2].anchor = Vec2(0.5, 0.5) -- 1468
		endGradeEdges[2].position = Vec2(gcx, H - (gcy + gw2 / 2 - GW / 2)) -- 1469
		endGradeEdges[3].size = Size(GW, gw2) -- 1470
		endGradeEdges[3].anchor = Vec2(0.5, 0.5) -- 1471
		endGradeEdges[3].position = Vec2(gcx - gw2 / 2 + GW / 2, H - gcy) -- 1472
		endGradeEdges[4].size = Size(GW, gw2) -- 1473
		endGradeEdges[4].anchor = Vec2(0.5, 0.5) -- 1474
		endGradeEdges[4].position = Vec2(gcx + gw2 / 2 - GW / 2, H - gcy) -- 1475
		local tp = ease3(endT, 0.3, 0.42) -- 1478
		endTitle.opacity = tp -- 1479
		endTitle.position = Vec2(82 + (1 - tp) * 30, H - (322 - 78)) -- 1480
		local rp = ease3(endT, 0.52, 0.42) -- 1483
		endRule.size = Size( -- 1484
			math.max(1, 128 * rp), -- 1484
			4 -- 1484
		) -- 1484
		endRule.anchor = Vec2(0, 1) -- 1485
		endRule.position = Vec2(112, H - 346) -- 1486
		local l1 = ease3(endT, 0.7, 0.5) -- 1489
		endL1.opacity = l1 -- 1490
		endL1.position = Vec2(112, H - 402 + (1 - l1) * 12) -- 1491
		local l2 = ease3(endT, 0.84, 0.5) -- 1492
		endL2.opacity = l2 -- 1493
		endL2.position = Vec2(112, H - 440 + (1 - l2) * 12) -- 1494
		local sep = ease3(endT, 1, 0.42) -- 1497
		endSep.size = Size( -- 1498
			math.max(1, 448 * sep), -- 1498
			2 -- 1498
		) -- 1498
		endSep.anchor = Vec2(0, 1) -- 1499
		endSep.position = Vec2(112, H - 482) -- 1500
		do -- 1500
			local i = 0 -- 1503
			while i < 4 do -- 1503
				local a = ease3(endT, 1 + i * 0.1, 0.42) -- 1504
				endStatK[i + 1].opacity = a -- 1505
				endStatV[i + 1].opacity = a -- 1506
				endStatBg[i + 1].opacity = 0.1 * a -- 1507
				if i ~= 2 then -- 1507
					endStatFill[i + 1].opacity = 0.62 * a -- 1508
				end -- 1508
				endStatK[i + 1].position = Vec2(112, H - STAT_Y[i + 1] + (1 - a) * 8) -- 1509
				endStatV[i + 1].position = Vec2(300, H - STAT_Y[i + 1] + (1 - a) * 8) -- 1510
				i = i + 1 -- 1503
			end -- 1503
		end -- 1503
		local l3 = ease3(endT, 1.3, 0.5) -- 1514
		endL3.opacity = l3 -- 1515
		local ap = ease3(endT, 1.5, 0.5) -- 1518
		local idx = endBtnAt(ptrX, ptrY) -- 1519
		do -- 1519
			local i = 0 -- 1520
			while i < #ebtns do -- 1520
				local b = ebtns[i + 1] -- 1521
				ebHov[i + 1] = approach(ebHov[i + 1], idx == i and 1 or 0, 0.1) -- 1522
				ebPrs[i + 1] = approach(ebPrs[i + 1], idx == i and ptrDown and 1 or 0, 0.16) -- 1523
				local e = ebHov[i + 1] * ebHov[i + 1] * (3 - 2 * ebHov[i + 1]) -- 1524
				local off = 3 * e + 2 * ebPrs[i + 1] -- 1525
				local dim = e * 0.55 + ebPrs[i + 1] * 0.35 -- 1526
				local k = 0.92 + 0.08 * ap -- 1527
				b.sh.opacity = ap -- 1528
				b.pn.opacity = ap -- 1529
				b.pn.color = Color(246 - dim * 40, 240 - dim * 34, 223 - dim * 28, 255) -- 1530
				local bx = b.x + off -- 1533
				local by = b.y + off -- 1533
				b.pn.size = Size(b.w, b.h) -- 1534
				b.pn.anchor = Vec2(0, 1) -- 1535
				b.pn.position = Vec2(bx, H - by) -- 1536
				b.ed[1].size = Size(b.w - 3, 3) -- 1537
				b.ed[1].anchor = Vec2(0, 1) -- 1538
				b.ed[1].position = Vec2(bx + 1.5, H - (by + 1.5)) -- 1539
				b.ed[2].size = Size(b.w - 3, 3) -- 1540
				b.ed[2].anchor = Vec2(0, 1) -- 1541
				b.ed[2].position = Vec2(bx + 1.5, H - (by + b.h - 4.5)) -- 1542
				b.ed[3].size = Size(3, b.h - 3) -- 1543
				b.ed[3].anchor = Vec2(0, 1) -- 1544
				b.ed[3].position = Vec2(bx + 1.5, H - (by + 1.5)) -- 1545
				b.ed[4].size = Size(3, b.h - 3) -- 1546
				b.ed[4].anchor = Vec2(0, 1) -- 1547
				b.ed[4].position = Vec2(bx + b.w - 4.5, H - (by + 1.5)) -- 1548
				do -- 1548
					local j = 0 -- 1549
					while j < 4 do -- 1549
						b.ed[j + 1].opacity = ap -- 1549
						j = j + 1 -- 1549
					end -- 1549
				end -- 1549
				b.lb.opacity = ap -- 1550
				b.lb.position = Vec2(b.x + b.w / 2 + off, H - (b.y + 22) - off) -- 1551
				b.sb.opacity = ap * 0.9 -- 1552
				b.sb.position = Vec2(b.x + b.w / 2 + off, H - (b.y + 46) - off) -- 1553
				i = i + 1 -- 1520
			end -- 1520
		end -- 1520
		endFoot.opacity = ease3(endT, 1.8, 0.6) -- 1557
	end -- 1443
	notes = buildChart() -- 1561
	startBeat = opts.startAt ~= nil and opts.startAt or 0 -- 1562
	elapsed = -PREROLL -- 1563
	state = 0 -- 1564
	if startBeat > 0 then -- 1564
		for ____, n in ipairs(notes) do -- 1567
			if n.t < startBeat * SPB then -- 1567
				n.judged = true -- 1568
				n.result = -1 -- 1568
			end -- 1568
		end -- 1568
	end -- 1568
	if opts.immediate == true then -- 1568
		state = 1 -- 1574
		introRoot.visible = false -- 1575
		playRoot.visible = true -- 1576
		elapsed = startBeat * SPB -- 1577
		if opts.debugView == "panel" then -- 1577
			showSet = true -- 1578
			setRoot.visible = true -- 1578
		end -- 1578
		if opts.debugView == "pause" then -- 1578
			paused = true -- 1579
			pauseRoot.visible = true -- 1579
		end -- 1579
	else -- 1579
		playRoot.visible = false -- 1582
		if opts.debugView == "btn" then -- 1582
			ptrX = 200 -- 1584
			ptrY = 660 -- 1584
			ptrDown = true -- 1584
		end -- 1584
		if opts.debugView == "hov" then -- 1584
			ptrX = 200 -- 1585
			ptrY = 660 -- 1585
			ptrDown = false -- 1585
		end -- 1585
	end -- 1585
	beginPlay = function() -- 1589
		if state ~= 0 then -- 1589
			return -- 1590
		end -- 1590
		state = 1 -- 1591
		introRoot.visible = false -- 1592
		playRoot.visible = true -- 1593
		elapsed = -PREROLL -- 1594
	end -- 1589
	local play = { -- 1597
		update = function(____, dt) -- 1598
			update(dt) -- 1599
			draw() -- 1600
		end, -- 1598
		destroy = function() -- 1602
			Audio:stopAll() -- 1603
			layer:removeFromParent() -- 1604
		end, -- 1602
		setPointer = function(____, x, y, down) -- 1606
			ptrX = x -- 1608
			ptrY = y -- 1608
			ptrDown = down -- 1608
		end, -- 1606
		hoverAt = function(____, x, y) -- 1610
			ptrX = x -- 1613
			ptrY = y -- 1613
		end, -- 1610
		tapAt = function(____, x, y) -- 1615
			if paused then -- 1615
				paused = false -- 1617
				pauseRoot.visible = false -- 1617
				Audio:setPauseAllCurrent(false) -- 1617
				return true -- 1617
			end -- 1617
			if state == 1 and x >= 1192 and x <= 1236 and y >= 14 and y <= 58 then -- 1617
				showSet = not showSet -- 1620
				setRoot.visible = showSet -- 1621
				return true -- 1622
			end -- 1622
			if showSet then -- 1622
				if y >= SET_Y + 36 and y <= SET_Y + 62 and x >= IX and x <= IX + IW then -- 1622
					audioBgm = math.min( -- 1627
						1, -- 1627
						math.max(0, (x - IX) / IW) -- 1627
					) -- 1627
					syncSet() -- 1628
					return true -- 1629
				end -- 1629
				if y >= SET_Y + 102 and y <= SET_Y + 128 and x >= IX and x <= IX + IW then -- 1629
					audioSfx = math.min( -- 1632
						1, -- 1632
						math.max(0, (x - IX) / IW) -- 1632
					) -- 1632
					syncSet() -- 1633
					return true -- 1634
				end -- 1634
				if y >= SET_Y + 152 and y <= SET_Y + 188 and x >= IX and x <= IX + IW then -- 1634
					stopLevelTrack() -- 1637
					if opts.onQuit ~= nil then -- 1637
						opts:onQuit() -- 1638
					end -- 1638
					return true -- 1639
				end -- 1639
				return true -- 1641
			end -- 1641
			if state == 0 then -- 1641
				beginPlay() -- 1643
				return true -- 1643
			end -- 1643
			if state == 2 then -- 1643
				local bi = endBtnAt(x, y) -- 1645
				if bi == 0 then -- 1645
					stopLevelTrack() -- 1646
					if opts.onNext ~= nil then -- 1646
						opts:onNext() -- 1646
					end -- 1646
					return true -- 1646
				end -- 1646
				if bi == 1 then -- 1646
					if opts.onRestart ~= nil then -- 1646
						opts:onRestart() -- 1647
					end -- 1647
					return true -- 1647
				end -- 1647
				return true -- 1650
			end -- 1650
			if state ~= 1 then -- 1650
				return false -- 1652
			end -- 1652
			if y < RM_T then -- 1652
				return false -- 1653
			end -- 1653
			local best = 0 -- 1654
			local bd = 1000000000 -- 1654
			do -- 1654
				local i = 0 -- 1655
				while i < 3 do -- 1655
					local d = math.abs(x - LANE_CX[i + 1]) -- 1656
					if d < bd then -- 1656
						bd = d -- 1657
						best = i -- 1657
					end -- 1657
					i = i + 1 -- 1655
				end -- 1655
			end -- 1655
			hit(best) -- 1659
			return true -- 1660
		end, -- 1615
		hit = function(____, lane) -- 1662
			hit(lane) -- 1662
		end, -- 1662
		skip = function() -- 1663
			if paused then -- 1663
				paused = false -- 1665
				pauseRoot.visible = false -- 1665
				Audio:setPauseAllCurrent(false) -- 1665
			end -- 1665
			if showSet then -- 1665
				showSet = false -- 1666
				setRoot.visible = false -- 1666
			end -- 1666
			if state == 0 then -- 1666
				beginPlay() -- 1667
				return -- 1667
			end -- 1667
			if state == 2 then -- 1667
				stopLevelTrack() -- 1671
				if opts.onNext ~= nil then -- 1671
					opts:onNext() -- 1672
				end -- 1672
				return -- 1673
			end -- 1673
			state = 2 -- 1675
			wangzi.visible = false -- 1676
			wangziLaugh.visible = true -- 1677
			wangziLaugh.size = Size(300, 400) -- 1679
			wangziLaugh.anchor = Vec2(0, 1) -- 1680
			wangziLaugh.position = Vec2(856, H - 350) -- 1681
			for ____, jl in ipairs(judgeLine) do -- 1682
				jl.visible = false -- 1682
			end -- 1682
			hudRoot.visible = false -- 1683
			plateRoot.visible = false -- 1684
			endRoot.visible = true -- 1685
			bannerTick.visible = false -- 1686
			for ____, s in ipairs(knockTicks) do -- 1687
				s.visible = false -- 1687
			end -- 1687
			endT = 0 -- 1688
			syncEnd() -- 1689
		end, -- 1663
		isFinished = function() return state == 2 end, -- 1691
		togglePause = function() -- 1692
			if state ~= 1 then -- 1692
				return -- 1693
			end -- 1693
			paused = not paused -- 1694
			pauseRoot.visible = paused -- 1695
			Audio:setPauseAllCurrent(paused) -- 1698
		end, -- 1692
		dragTo = function(____, x, y) -- 1700
			if not showSet then -- 1700
				return false -- 1701
			end -- 1701
			local function at(v) -- 1702
				return math.min( -- 1702
					1, -- 1702
					math.max(0, v) -- 1702
				) -- 1702
			end -- 1702
			if y >= SET_Y + 30 and y <= SET_Y + 70 then -- 1702
				audioBgm = at((x - IX) / IW) -- 1705
				syncSet() -- 1706
				return true -- 1707
			end -- 1707
			if y >= SET_Y + 96 and y <= SET_Y + 136 then -- 1707
				audioSfx = at((x - IX) / IW) -- 1710
				syncSet() -- 1711
				return true -- 1712
			end -- 1712
			return false -- 1714
		end, -- 1700
		isPaused = function() return paused end, -- 1716
		stats = function() return {hits, misses, maxCombo, suspPeak} end, -- 1717
		setPanelOpen = function() return showSet end -- 1718
	} -- 1718
	print("[Level2Play] 开始") -- 1721
	return play -- 1722
end -- 116
return ____exports -- 116