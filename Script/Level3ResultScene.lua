-- [ts]: Level3ResultScene.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local Color = ____Dora.Color -- 12
local DrawNode = ____Dora.DrawNode -- 13
local Label = ____Dora.Label -- 15
local Node = ____Dora.Node -- 16
local Size = ____Dora.Size -- 18
local Sprite = ____Dora.Sprite -- 19
local Vec2 = ____Dora.Vec2 -- 20
local ____Dora = require("Dora") -- 22
local Audio = ____Dora.Audio -- 22
local ____SceneFrame = require("Script.SceneFrame") -- 23
local createSceneFrame = ____SceneFrame.createSceneFrame -- 23
local W = 1280 -- 25
local H = 800 -- 25
local CT_T = 72 -- 28
local CT_B = 170 -- 28
local RM_T = 170 -- 29
local FOOT_T = 678 -- 29
local FOOT_B = 702 -- 29
local BASE_T = 702 -- 30
local LANE_X0 = 364 -- 31
local LANE_W = 168 -- 31
local LANE_GAP = 24 -- 31
local LANE_R = LANE_X0 + 3 * LANE_W + 2 * LANE_GAP -- 32
local C_PAPER = Color(237, 227, 200, 255) -- 35
local C_PAPER2 = Color(243, 234, 211, 255) -- 36
local C_SAND = Color(212, 203, 171, 255) -- 37
local C_SANDD = Color(197, 188, 156, 255) -- 38
local C_SEAM = Color(168, 159, 127, 255) -- 39
local C_TRAY = Color(186, 176, 144, 255) -- 40
local C_TEAL = Color(90, 121, 104, 255) -- 41
local C_INK = Color(36, 73, 70, 255) -- 42
local C_DEEP = Color(23, 51, 48, 255) -- 43
local C_VERM = Color(163, 59, 42, 255) -- 44
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 46
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 47
local function mixColor(a, b, t) -- 49
	return Color( -- 50
		math.floor(a.r + (b.r - a.r) * t + 0.5), -- 51
		math.floor(a.g + (b.g - a.g) * t + 0.5), -- 52
		math.floor(a.b + (b.b - a.b) * t + 0.5), -- 53
		math.floor(a.a + (b.a - a.a) * t + 0.5) -- 54
	) -- 54
end -- 49
local function approach(v, target, step) -- 57
	if v < target then -- 57
		return math.min(target, v + step) -- 58
	end -- 58
	if v > target then -- 58
		return math.max(target, v - step) -- 59
	end -- 59
	return v -- 60
end -- 57
function ____exports.startLevel3Result(res, opts) -- 74
	Audio:play(res.dead > 0 and "Audio/sfx_lose.wav" or "Audio/sfx_win.wav") -- 75
	local failed = res.dead > 0 -- 77
	local frame = createSceneFrame() -- 78
	local root = frame.inner -- 79
	local function block(p, x, y, w, h, c, al) -- 82
		if al == nil then -- 82
			al = 1 -- 83
		end -- 83
		local s = Sprite("Image/StartUI/white.png") -- 85
		s.size = Size( -- 86
			math.abs(w), -- 86
			math.abs(h) -- 86
		) -- 86
		s.anchor = Vec2(0, 1) -- 87
		s.color = c -- 88
		s.opacity = al -- 89
		s.position = Vec2(x, H - y) -- 90
		s:addTo(p) -- 91
		return s -- 92
	end -- 82
	local function img(p, f, x, y, w, h) -- 94
		local s = Sprite(f) -- 95
		s.size = Size(w, h) -- 96
		s.anchor = Vec2(0, 1) -- 97
		s.position = Vec2(x, H - y) -- 98
		s:addTo(p) -- 99
		return s -- 100
	end -- 94
	local function label(p, font, size, c, x, y, ax, ls) -- 102
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 106
		lb.color = c -- 107
		lb.anchor = Vec2(ax, 1) -- 108
		lb.scaleX = 0.5 -- 109
		lb.scaleY = 0.5 -- 110
		lb.position = Vec2(x, H - y + size) -- 111
		if ls > 0 then -- 111
			lb.spacing = math.floor(ls * 2 + 0.5) -- 112
		end -- 112
		lb:addTo(p) -- 113
		return lb -- 114
	end -- 102
	local layer = Node() -- 117
	layer.size = Size(W, H) -- 118
	layer.anchor = Vec2(0, 0) -- 119
	layer.position = Vec2(0, 0) -- 120
	layer:addTo(root) -- 121
	img( -- 124
		layer, -- 124
		"Image/StartUI/lv2_paper.png", -- 124
		0, -- 124
		0, -- 124
		W, -- 124
		H + 4 -- 124
	) -- 124
	local wallFill = mixColor(C_SAND, C_PAPER, 0.34) -- 127
	block( -- 128
		layer, -- 128
		0, -- 128
		CT_T, -- 128
		W, -- 128
		CT_B - CT_T, -- 128
		wallFill -- 128
	) -- 128
	block( -- 129
		layer, -- 129
		0, -- 129
		CT_T, -- 129
		W, -- 129
		32, -- 129
		mixColor(C_PAPER, C_TEAL, 0.21) -- 129
	) -- 129
	local teeth = {} -- 132
	do -- 132
		local x = -16 -- 133
		while x < W + 80 do -- 133
			teeth[#teeth + 1] = x + 20 -- 133
			x = x + 112 -- 133
		end -- 133
	end -- 133
	for ____, bx in ipairs(teeth) do -- 134
		block( -- 134
			layer, -- 134
			bx, -- 134
			CT_T, -- 134
			64, -- 134
			32, -- 134
			wallFill -- 134
		) -- 134
	end -- 134
	local crenelDn = DrawNode() -- 137
	crenelDn:addTo(layer) -- 138
	for ____, bx in ipairs(teeth) do -- 139
		crenelDn:drawSegment( -- 140
			Vec2(bx, H - (CT_T + 32)), -- 140
			Vec2(bx, H - CT_T), -- 140
			1.2, -- 140
			Color(36, 73, 70, 184) -- 140
		) -- 140
		crenelDn:drawSegment( -- 141
			Vec2(bx, H - CT_T), -- 141
			Vec2(bx + 64, H - CT_T), -- 141
			1.2, -- 141
			Color(36, 73, 70, 184) -- 141
		) -- 141
		crenelDn:drawSegment( -- 142
			Vec2(bx + 64, H - CT_T), -- 142
			Vec2(bx + 64, H - (CT_T + 32)), -- 142
			1.2, -- 142
			Color(36, 73, 70, 184) -- 142
		) -- 142
	end -- 142
	local wtop = CT_T + 32 -- 144
	do -- 144
		local y = wtop + 26 -- 145
		while y < CT_B - 8 do -- 145
			block( -- 146
				layer, -- 146
				0, -- 146
				y - 0.7, -- 146
				W, -- 146
				1.4, -- 146
				C_SEAM, -- 146
				0.62 -- 146
			) -- 146
			y = y + 26 -- 145
		end -- 145
	end -- 145
	local function shade(y0, y1, al) -- 150
		local steps = {{0, 120, 1}, {120, 220, 0.55}, {220, 300, 0.22}} -- 151
		for ____, st in ipairs(steps) do -- 152
			block( -- 153
				layer, -- 153
				st[1], -- 153
				y0, -- 153
				st[2] - st[1], -- 153
				y1 - y0, -- 153
				C_INK, -- 153
				al * st[3] -- 153
			) -- 153
			block( -- 154
				layer, -- 154
				W - st[2], -- 154
				y0, -- 154
				st[2] - st[1], -- 154
				y1 - y0, -- 154
				C_INK, -- 154
				al * st[3] -- 154
			) -- 154
		end -- 154
	end -- 150
	shade(wtop, CT_B, 0.12) -- 157
	block( -- 160
		layer, -- 160
		0, -- 160
		RM_T, -- 160
		W, -- 160
		FOOT_B - RM_T, -- 160
		C_SANDD -- 160
	) -- 160
	do -- 160
		local y = RM_T + 96 -- 161
		while y < FOOT_T do -- 161
			block( -- 161
				layer, -- 161
				0, -- 161
				y, -- 161
				W, -- 161
				1.8, -- 161
				C_SEAM, -- 161
				0.22 -- 161
			) -- 161
			y = y + 116 -- 161
		end -- 161
	end -- 161
	do -- 161
		local x = 0 -- 162
		while x < W do -- 162
			block( -- 162
				layer, -- 162
				x, -- 162
				RM_T, -- 162
				58, -- 162
				FOOT_T - RM_T, -- 162
				C_SEAM, -- 162
				0.035 -- 162
			) -- 162
			x = x + 96 -- 162
		end -- 162
	end -- 162
	for ____, cx in ipairs({318, 944}) do -- 164
		block( -- 165
			layer, -- 165
			cx, -- 165
			RM_T, -- 165
			18, -- 165
			FOOT_T - RM_T, -- 165
			mixColor(C_TRAY, C_INK, 0.18) -- 165
		) -- 165
		block( -- 166
			layer, -- 166
			cx + 2, -- 166
			RM_T, -- 166
			3, -- 166
			FOOT_T - RM_T, -- 166
			C_PAPER, -- 166
			0.3 -- 166
		) -- 166
		block( -- 167
			layer, -- 167
			cx, -- 167
			RM_T, -- 167
			2.2, -- 167
			FOOT_T - RM_T, -- 167
			C_INK, -- 167
			0.5 -- 167
		) -- 167
		block( -- 168
			layer, -- 168
			cx + 15.8, -- 168
			RM_T, -- 168
			2.2, -- 168
			FOOT_T - RM_T, -- 168
			C_INK, -- 168
			0.5 -- 168
		) -- 168
	end -- 168
	block( -- 171
		layer, -- 171
		0, -- 171
		FOOT_T, -- 171
		W, -- 171
		FOOT_B - FOOT_T, -- 171
		mixColor(C_SANDD, C_INK, 0.14) -- 171
	) -- 171
	block( -- 172
		layer, -- 172
		0, -- 172
		FOOT_T + 2, -- 172
		W, -- 172
		3, -- 172
		C_PAPER, -- 172
		0.16 -- 172
	) -- 172
	block( -- 173
		layer, -- 173
		0, -- 173
		FOOT_T - 1.3, -- 173
		W, -- 173
		2.6, -- 173
		C_INK, -- 173
		0.78 -- 173
	) -- 173
	shade(RM_T, FOOT_T, 0.16) -- 174
	block( -- 177
		layer, -- 177
		0, -- 177
		140, -- 177
		W, -- 177
		30, -- 177
		mixColor(C_TRAY, C_INK, 0.74) -- 177
	) -- 177
	block( -- 178
		layer, -- 178
		0, -- 178
		141, -- 178
		W, -- 178
		3, -- 178
		C_PAPER, -- 178
		0.42 -- 178
	) -- 178
	block( -- 179
		layer, -- 179
		0, -- 179
		149, -- 179
		W, -- 179
		1.4, -- 179
		C_INK, -- 179
		0.16 -- 179
	) -- 179
	block( -- 180
		layer, -- 180
		0, -- 180
		157, -- 180
		W, -- 180
		1.4, -- 180
		C_INK, -- 180
		0.16 -- 180
	) -- 180
	block( -- 181
		layer, -- 181
		0, -- 181
		168.4, -- 181
		W, -- 181
		3.2, -- 181
		C_INK, -- 181
		0.95 -- 181
	) -- 181
	for ____, seg in ipairs({{0, LANE_X0}, {LANE_R, W - LANE_R}}) do -- 183
		block( -- 184
			layer, -- 184
			seg[1], -- 184
			CT_B, -- 184
			seg[2] - seg[1], -- 184
			20, -- 184
			C_INK, -- 184
			0.2 -- 184
		) -- 184
		block( -- 185
			layer, -- 185
			seg[1], -- 185
			CT_B + 20, -- 185
			seg[2] - seg[1], -- 185
			20, -- 185
			C_INK, -- 185
			0.11 -- 185
		) -- 185
		block( -- 186
			layer, -- 186
			seg[1], -- 186
			CT_B + 40, -- 186
			seg[2] - seg[1], -- 186
			18, -- 186
			C_INK, -- 186
			0.05 -- 186
		) -- 186
	end -- 186
	img( -- 193
		layer, -- 193
		"Image/StartUI/lv3_dawn.png", -- 193
		0, -- 193
		CT_B, -- 193
		W, -- 193
		H - CT_B -- 193
	) -- 193
	block( -- 196
		layer, -- 196
		0, -- 196
		BASE_T, -- 196
		W, -- 196
		H - BASE_T, -- 196
		C_TRAY -- 196
	) -- 196
	block( -- 197
		layer, -- 197
		0, -- 197
		BASE_T - 2, -- 197
		W, -- 197
		4, -- 197
		C_INK, -- 197
		0.95 -- 197
	) -- 197
	do -- 197
		local x = 26 -- 198
		while x < W do -- 198
			block( -- 198
				layer, -- 198
				x, -- 198
				BASE_T + 12, -- 198
				1.8, -- 198
				H - BASE_T - 12, -- 198
				C_INK, -- 198
				0.09 -- 198
			) -- 198
			x = x + 168 -- 198
		end -- 198
	end -- 198
	local face = img( -- 201
		layer, -- 201
		failed and "Image/StartUI/face_dot.png" or "Image/StartUI/face_laugh.png", -- 201
		856, -- 201
		350, -- 201
		300, -- 201
		400 -- 201
	) -- 201
	block( -- 202
		layer, -- 202
		914, -- 202
		736, -- 202
		192, -- 202
		12, -- 202
		C_INK, -- 202
		0.16 -- 202
	) -- 202
	local burstDn = DrawNode() -- 205
	burstDn:addTo(layer) -- 206
	do -- 206
		local i = 0 -- 207
		while i < 40 do -- 207
			local ang = i / 40 * math.pi * 2 + 0.31 -- 208
			local j = i * 37 % 11 / 11 -- 209
			local r0 = 210 * (0.86 + 0.3 * j) -- 210
			local r1 = 340 * (0.72 + 0.46 * j) -- 211
			burstDn:drawSegment( -- 212
				Vec2( -- 213
					250 + math.cos(ang) * r0, -- 213
					H - (330 + math.sin(ang) * r0) -- 213
				), -- 213
				Vec2( -- 214
					250 + math.cos(ang) * r1, -- 214
					H - (330 + math.sin(ang) * r1) -- 214
				), -- 214
				0.8, -- 215
				Color(36, 73, 70, 28) -- 215
			) -- 215
			i = i + 1 -- 207
		end -- 207
	end -- 207
	local WASH_N = 16 -- 220
	local WASH_X1 = 1080 -- 220
	local WASH_MID = WASH_X1 * 0.58 -- 220
	do -- 220
		local i = 0 -- 221
		while i < WASH_N do -- 221
			local x0 = WASH_X1 * i / WASH_N -- 222
			local x1 = WASH_X1 * (i + 1) / WASH_N -- 223
			local mid = (x0 + x1) / 2 -- 224
			local a = mid <= WASH_MID and 0.97 - 0.05 * (mid / WASH_MID) or 0.92 * (1 - (mid - WASH_MID) / (WASH_X1 - WASH_MID)) -- 225
			block( -- 228
				layer, -- 228
				x0, -- 228
				CT_B, -- 228
				x1 - x0 + 1, -- 228
				H - CT_B, -- 228
				C_PAPER, -- 228
				a -- 228
			) -- 228
			i = i + 1 -- 221
		end -- 221
	end -- 221
	block( -- 232
		layer, -- 232
		0, -- 232
		BASE_T - 1.5, -- 232
		W, -- 232
		3, -- 232
		C_INK, -- 232
		0.55 -- 232
	) -- 232
	local TITLE = failed and "田 荒 了" or (res.done >= 8 and "八块都收了" or ("收了 " .. tostring(res.done)) .. " 块") -- 235
	local L1 = failed and "水断了三天，那块田就干了。" or "水从水门进来，绕了八块田。" -- 236
	local L2 = failed and "八块田，一块都不能断水。" or "最后一块熟的时候，天快亮了。" -- 237
	local FOOT = failed and "田一荒，城里的米就断了。" or "城里有粮，围多久都撑得住。" -- 238
	local GRADE = failed and "丙" or (res.secs <= 100 and "甲" or (res.secs <= 150 and "乙" or "丙")) -- 239
	local iSealBg = block( -- 241
		layer, -- 241
		112, -- 241
		196, -- 241
		38, -- 241
		38, -- 241
		C_VERM -- 241
	) -- 241
	local iSealTx = label( -- 242
		layer, -- 242
		FONT_B, -- 242
		27, -- 242
		C_PAPER2, -- 242
		131, -- 242
		226, -- 242
		0.5, -- 242
		0 -- 242
	) -- 242
	iSealTx.text = failed and "败" or "胜" -- 243
	local iTag = label( -- 244
		layer, -- 244
		FONT_B, -- 244
		18, -- 244
		Color(36, 73, 70, 140), -- 244
		158, -- 244
		226, -- 244
		0, -- 244
		4 -- 244
	) -- 244
	iTag.text = "关 后" -- 245
	local iTitle = label( -- 247
		layer, -- 247
		FONT_B, -- 247
		72, -- 247
		failed and C_DEEP or C_INK, -- 247
		106, -- 247
		322, -- 247
		0, -- 247
		11 -- 247
	) -- 247
	iTitle.text = TITLE -- 248
	local iRule = block( -- 250
		layer, -- 250
		112, -- 250
		346, -- 250
		128, -- 250
		4, -- 250
		C_VERM -- 250
	) -- 250
	local iL1 = label( -- 252
		layer, -- 252
		FONT_B, -- 252
		24, -- 252
		Color(36, 73, 70, 224), -- 252
		112, -- 252
		402, -- 252
		0, -- 252
		1.4 -- 252
	) -- 252
	iL1.text = L1 -- 253
	local iL2 = label( -- 254
		layer, -- 254
		FONT_B, -- 254
		24, -- 254
		Color(36, 73, 70, 224), -- 254
		112, -- 254
		440, -- 254
		0, -- 254
		1.4 -- 254
	) -- 254
	iL2.text = L2 -- 255
	local iSep = block( -- 257
		layer, -- 257
		112, -- 257
		482, -- 257
		448, -- 257
		2, -- 257
		C_INK, -- 257
		0.32 -- 257
	) -- 257
	local stats = { -- 260
		{ -- 261
			"用时", -- 261
			tostring(res.secs) .. " 秒", -- 261
			math.min( -- 261
				1, -- 261
				90 / math.max(30, res.secs) -- 261
			) -- 261
		}, -- 261
		{ -- 262
			"灌熟", -- 262
			tostring(res.done) .. " / 8 块", -- 262
			res.done / 8 -- 262
		}, -- 262
		{"最长水头", failed and "4 格" or "6 格", failed and 0.55 or 0.8}, -- 263
		{ -- 264
			"荒田", -- 264
			tostring(res.dead) .. " 块", -- 264
			res.dead > 0 and 0.4 or 0 -- 264
		} -- 264
	} -- 264
	local statKeys = {} -- 266
	local statVals = {} -- 267
	local statBars = {} -- 268
	local statBarBg = {} -- 269
	do -- 269
		local i = 0 -- 270
		while i < #stats do -- 270
			local y = 516 + i * 25 -- 271
			statKeys[#statKeys + 1] = label( -- 272
				layer, -- 272
				FONT_R, -- 272
				16, -- 272
				Color(36, 73, 70, 153), -- 272
				112, -- 272
				y + 4, -- 272
				0, -- 272
				1.2 -- 272
			) -- 272
			statKeys[i + 1].text = stats[i + 1][1] -- 273
			statVals[#statVals + 1] = label( -- 274
				layer, -- 274
				FONT_B, -- 274
				17, -- 274
				C_INK, -- 274
				300, -- 274
				y + 4, -- 274
				1, -- 274
				0.8 -- 274
			) -- 274
			statVals[i + 1].text = stats[i + 1][2] -- 275
			statBarBg[#statBarBg + 1] = block( -- 276
				layer, -- 276
				320, -- 276
				y - 9, -- 276
				180, -- 276
				5, -- 276
				C_INK, -- 276
				0.1 -- 276
			) -- 276
			statBars[#statBars + 1] = block( -- 277
				layer, -- 277
				320, -- 277
				y - 9, -- 277
				180, -- 277
				5, -- 277
				C_INK, -- 277
				0.62 -- 277
			) -- 277
			i = i + 1 -- 270
		end -- 270
	end -- 270
	local iFoot = label( -- 280
		layer, -- 280
		FONT_B, -- 280
		18, -- 280
		Color(36, 73, 70, 204), -- 280
		112, -- 280
		630, -- 280
		0, -- 280
		1.2 -- 280
	) -- 280
	iFoot.text = FOOT -- 281
	local gs = 44 -- 284
	local gx = 560 - gs / 2 -- 284
	local gy = 190 -- 284
	local gradeParts = { -- 285
		block( -- 286
			layer, -- 286
			gx, -- 286
			gy, -- 286
			gs, -- 286
			2.6, -- 286
			C_VERM -- 286
		), -- 286
		block( -- 287
			layer, -- 287
			gx, -- 287
			gy + gs - 2.6, -- 287
			gs, -- 287
			2.6, -- 287
			C_VERM -- 287
		), -- 287
		block( -- 288
			layer, -- 288
			gx, -- 288
			gy, -- 288
			2.6, -- 288
			gs, -- 288
			C_VERM -- 288
		), -- 288
		block( -- 289
			layer, -- 289
			gx + gs - 2.6, -- 289
			gy, -- 289
			2.6, -- 289
			gs, -- 289
			C_VERM -- 289
		) -- 289
	} -- 289
	local gradeTx = label( -- 291
		layer, -- 291
		FONT_B, -- 291
		30, -- 291
		C_VERM, -- 291
		560, -- 291
		gy + 34, -- 291
		0.5, -- 291
		0 -- 291
	) -- 291
	gradeTx.text = GRADE -- 292
	local gradeCap = label( -- 293
		layer, -- 293
		FONT_R, -- 293
		13, -- 293
		Color(36, 73, 70, 115), -- 293
		560, -- 293
		264, -- 293
		0.5, -- 293
		2 -- 293
	) -- 293
	gradeCap.text = "今夜评级" -- 294
	local function mkBtn(x, y, w, h, main, sub) -- 302
		local parts = {} -- 303
		parts[#parts + 1] = block( -- 304
			layer, -- 304
			x + 8, -- 304
			y + 8, -- 304
			w, -- 304
			h, -- 304
			C_INK, -- 304
			0.88 -- 304
		) -- 304
		parts[#parts + 1] = block( -- 305
			layer, -- 305
			x, -- 305
			y, -- 305
			w, -- 305
			h, -- 305
			C_PAPER2 -- 305
		) -- 305
		parts[#parts + 1] = block( -- 306
			layer, -- 306
			x, -- 306
			y, -- 306
			w, -- 306
			3, -- 306
			C_INK, -- 306
			0.95 -- 306
		) -- 306
		parts[#parts + 1] = block( -- 307
			layer, -- 307
			x, -- 307
			y + h - 3, -- 307
			w, -- 307
			3, -- 307
			C_INK, -- 307
			0.95 -- 307
		) -- 307
		parts[#parts + 1] = block( -- 308
			layer, -- 308
			x, -- 308
			y, -- 308
			3, -- 308
			h, -- 308
			C_INK, -- 308
			0.95 -- 308
		) -- 308
		parts[#parts + 1] = block( -- 309
			layer, -- 309
			x + w - 3, -- 309
			y, -- 309
			3, -- 309
			h, -- 309
			C_INK, -- 309
			0.95 -- 309
		) -- 309
		local lb = label( -- 310
			layer, -- 310
			FONT_B, -- 310
			24, -- 310
			C_INK, -- 310
			x + w / 2, -- 310
			y + 38, -- 310
			0.5, -- 310
			10 -- 310
		) -- 310
		lb.text = main -- 311
		local sb = label( -- 312
			layer, -- 312
			FONT_R, -- 312
			13, -- 312
			Color(36, 73, 70, 128), -- 312
			x + w / 2, -- 312
			y + 56, -- 312
			0.5, -- 312
			0.6 -- 312
		) -- 312
		sb.text = sub -- 313
		return { -- 314
			x = x, -- 314
			y = y, -- 314
			w = w, -- 314
			h = h, -- 314
			parts = parts, -- 314
			lb = lb, -- 314
			sub = sb, -- 314
			hov = 0, -- 314
			prs = 0 -- 314
		} -- 314
	end -- 302
	local btns = { -- 317
		failed and mkBtn( -- 318
			112, -- 319
			660, -- 319
			200, -- 319
			60, -- 319
			"重 来", -- 319
			"按 R" -- 319
		) or mkBtn( -- 319
			112, -- 320
			660, -- 320
			200, -- 320
			60, -- 320
			"好", -- 320
			"去看守城的人" -- 320
		), -- 320
		failed and mkBtn( -- 321
			340, -- 322
			660, -- 322
			260, -- 322
			60, -- 322
			"王梓来帮你", -- 322
			"自动演示一遍" -- 322
		) or mkBtn( -- 322
			340, -- 323
			660, -- 323
			260, -- 323
			60, -- 323
			"再打一次", -- 323
			"按 R" -- 323
		) -- 323
	} -- 323
	local iFootLine = label( -- 326
		layer, -- 326
		FONT_R, -- 326
		13, -- 326
		Color(36, 73, 70, 102), -- 326
		112, -- 326
		764, -- 326
		0, -- 326
		1.2 -- 326
	) -- 326
	iFootLine.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 327
	local T = 0 -- 330
	local ptrX = -999 -- 331
	local ptrY = -999 -- 331
	local ptrDown = false -- 331
	local function ease(t0, dur) -- 333
		local k = math.min( -- 334
			1, -- 334
			math.max(0, (T - t0) / dur) -- 334
		) -- 334
		return 1 - (1 - k) ^ 3 -- 335
	end -- 333
	local function sync(dt) -- 338
		local aWz = ease(0.16, 0.72) -- 340
		face.opacity = aWz -- 341
		face.position = Vec2( -- 342
			856 + (1 - aWz) * 48, -- 342
			H - (350 + math.sin(T * 1.45) * 2.2) -- 342
		) -- 342
		burstDn.opacity = ease(0.1, 0.75) -- 344
		local aSeal = ease(0.34, 0.28) -- 346
		iSealBg.opacity = aSeal -- 347
		iSealTx.opacity = aSeal -- 348
		iTag.opacity = ease(0.42, 0.4) -- 349
		local aTitle = ease(0.46, 0.55) -- 351
		iTitle.opacity = aTitle -- 352
		iTitle.position = Vec2(106 + (1 - aTitle) * 44, H - 322 + 72) -- 353
		iRule.scaleX = math.max( -- 355
			0.01, -- 355
			ease(0.74, 0.42) -- 355
		) -- 355
		iL1.opacity = ease(0.86, 0.5) -- 356
		iL2.opacity = ease(1, 0.5) -- 357
		iSep.scaleX = math.max( -- 358
			0.01, -- 358
			ease(1.1, 0.42) -- 358
		) -- 358
		do -- 358
			local i = 0 -- 360
			while i < #stats do -- 360
				local a = ease(1.1 + i * 0.1, 0.42) -- 361
				statKeys[i + 1].opacity = a -- 362
				statVals[i + 1].opacity = a -- 363
				statBarBg[i + 1].opacity = 0.1 * a -- 364
				statBars[i + 1].opacity = 0.62 * a -- 365
				statBars[i + 1].scaleX = math.max(0.01, stats[i + 1][3] * a) -- 366
				i = i + 1 -- 360
			end -- 360
		end -- 360
		iFoot.opacity = ease(1.3, 0.5) -- 369
		local aG = ease(1.46, 0.26) -- 371
		for ____, gp in ipairs(gradeParts) do -- 372
			gp.opacity = aG -- 372
		end -- 372
		gradeTx.opacity = aG -- 373
		gradeCap.opacity = ease(1.52, 0.4) -- 374
		local aBtn = ease(1.72, 0.5) -- 376
		for ____, b in ipairs(btns) do -- 377
			local inRect = ptrX >= b.x and ptrX <= b.x + b.w and ptrY >= b.y and ptrY <= b.y + b.h -- 378
			b.hov = approach(b.hov, inRect and 1 or 0, dt / 0.14) -- 379
			b.prs = approach(b.prs, inRect and ptrDown and 1 or 0, dt / 0.08) -- 380
			local hv = b.hov * b.hov * (3 - 2 * b.hov) -- 381
			local off = 3 * hv + 2 * b.prs -- 382
			b.parts[2].position = Vec2(b.x + off, H - (b.y + off)) -- 384
			b.parts[3].position = Vec2(b.x + off, H - (b.y + off)) -- 385
			b.parts[4].position = Vec2(b.x + off, H - (b.y + b.h - 3 + off)) -- 386
			b.parts[5].position = Vec2(b.x + off, H - (b.y + off)) -- 387
			b.parts[6].position = Vec2(b.x + b.w - 3 + off, H - (b.y + off)) -- 388
			b.lb.position = Vec2(b.x + b.w / 2 + off, H - (b.y + 38 + off) + 24) -- 389
			b.sub.position = Vec2(b.x + b.w / 2 + off, H - (b.y + 56 + off) + 13) -- 390
			b.parts[2].color = mixColor( -- 391
				C_PAPER2, -- 391
				Color(206, 206, 206, 255), -- 391
				hv * 0.55 + b.prs * 0.35 -- 391
			) -- 391
			local a = aBtn -- 392
			do -- 392
				local k = 0 -- 393
				while k < #b.parts do -- 393
					b.parts[k + 1].opacity = (k == 0 and 0.88 or 1) * a -- 393
					k = k + 1 -- 393
				end -- 393
			end -- 393
			b.lb.opacity = a -- 394
			b.sub.opacity = a -- 395
		end -- 395
		iFootLine.opacity = ease(1.95, 0.6) -- 398
	end -- 338
	local function hitBtn(x, y) -- 402
		do -- 402
			local i = 0 -- 403
			while i < #btns do -- 403
				local b = btns[i + 1] -- 404
				if x >= b.x and x <= b.x + b.w and y >= b.y and y <= b.y + b.h then -- 404
					return i -- 405
				end -- 405
				i = i + 1 -- 403
			end -- 403
		end -- 403
		return -1 -- 407
	end -- 402
	local pendingAct = -1 -- 414
	local function activate(i) -- 416
		if i < 0 or pendingAct >= 0 then -- 416
			return -- 417
		end -- 417
		pendingAct = i -- 418
	end -- 416
	local function runPending() -- 421
		if pendingAct < 0 then -- 421
			return false -- 422
		end -- 422
		local i = pendingAct -- 423
		pendingAct = -1 -- 424
		local goNext = not failed and i == 0 -- 425
		local goAuto = failed and i == 1 and opts.onAuto ~= nil -- 426
		frame:destroy() -- 427
		if goNext then -- 427
			opts.onNext() -- 428
		elseif goAuto and opts.onAuto ~= nil then -- 428
			opts.onAuto() -- 429
		else -- 429
			opts.onRetry() -- 430
		end -- 430
		return true -- 431
	end -- 421
	frame.input:onMouseMove(function(touch) -- 434
		ptrX = touch.location.x -- 435
		ptrY = 800 - touch.location.y -- 436
	end) -- 434
	frame.input:onTapBegan(function(touch) -- 438
		ptrX = touch.location.x -- 439
		ptrY = 800 - touch.location.y -- 440
		ptrDown = true -- 441
	end) -- 438
	frame.input:onTapEnded(function() -- 443
		ptrDown = false -- 443
	end) -- 443
	frame.input:onTapped(function(touch) -- 444
		local ty = 800 - touch.location.y -- 445
		if T < 1 then -- 445
			return -- 446
		end -- 446
		activate(hitBtn(touch.location.x, ty)) -- 447
	end) -- 444
	frame.root:onKeyDown(function(key) -- 450
		if key == "R" then -- 450
			activate(1) -- 451
			return -- 451
		end -- 451
		if key == "Return" or key == "Space" then -- 451
			if T < 1 then -- 451
				return -- 453
			end -- 453
			activate(0) -- 454
		end -- 454
	end) -- 450
	frame.root:schedule(function(dt) -- 458
		if runPending() then -- 458
			return true -- 459
		end -- 459
		frame:fit() -- 460
		T = T + dt -- 461
		sync(dt) -- 462
		return false -- 463
	end) -- 458
	print(((("[Level3Result] " .. (failed and "失败页" or "结算页")) .. " 用时 ") .. tostring(res.secs)) .. "s") -- 466
end -- 74
return ____exports -- 74