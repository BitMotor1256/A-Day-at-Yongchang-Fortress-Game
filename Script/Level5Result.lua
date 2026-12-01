-- [ts]: Level5Result.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 9
local Color = ____Dora.Color -- 9
local DrawNode = ____Dora.DrawNode -- 9
local Label = ____Dora.Label -- 9
local Node = ____Dora.Node -- 9
local Size = ____Dora.Size -- 9
local Sprite = ____Dora.Sprite -- 9
local Vec2 = ____Dora.Vec2 -- 9
local ____Dora = require("Dora") -- 10
local Audio = ____Dora.Audio -- 10
local ____SceneFrame = require("Script.SceneFrame") -- 16
local H = ____SceneFrame.H -- 16
local createSceneFrame = ____SceneFrame.createSceneFrame -- 16
local nvg = require("nvg") -- 15
local W = 1280 -- 18
local S = "Image/StartUI/" -- 19
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 20
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 21
local C_PAPER = Color(237, 227, 200, 255) -- 23
local C_PAPER2 = Color(243, 234, 211, 255) -- 24
local C_SAND = Color(212, 203, 171, 255) -- 25
local C_SANDL = Color(227, 218, 186, 255) -- 26
local C_SANDD = Color(197, 188, 156, 255) -- 27
local C_SEAM = Color(168, 159, 127, 255) -- 28
local C_INK = Color(36, 73, 70, 255) -- 29
local C_DEEP = Color(23, 51, 48, 255) -- 30
local C_VERM = Color(163, 59, 42, 255) -- 31
local C_GOLD = Color(176, 138, 66, 255) -- 32
local function Y(v) -- 34
	return H - v -- 34
end -- 34
local function mixCol(a, b, t) -- 35
	return Color( -- 35
		math.floor(a.r + (b.r - a.r) * t + 0.5), -- 36
		math.floor(a.g + (b.g - a.g) * t + 0.5), -- 36
		math.floor(a.b + (b.b - a.b) * t + 0.5), -- 37
		255 -- 37
	) -- 37
end -- 35
local FAILS = {gate = { -- 58
	title = "城　破　了", -- 61
	stamp = "塌", -- 61
	face = "dizzy", -- 61
	accent = C_VERM, -- 61
	l1 = "寇贴着墙根啃，一格一格把墙咬穿。", -- 62
	l2 = "贴墙的那几条要优先清 —— 它们不放箭，只啃墙。", -- 63
	tip = "墙根比墙头更急。" -- 64
}, shoot = { -- 64
	title = "中　箭　了", -- 68
	stamp = "嗖", -- 68
	face = "dot", -- 68
	accent = C_DEEP, -- 68
	l1 = "虫头每隔几秒就会朝弓手打一发。", -- 69
	l2 = "箭不快，但站在原地不动就会被连着打。", -- 70
	tip = "边走边射，别停。" -- 71
}} -- 71
function ____exports.startLevel5Result(res, opts) -- 75
	local close -- 75
	Audio:play(res.won and "Audio/sfx_win.wav" or "Audio/sfx_lose.wav") -- 76
	local won = res.won -- 78
	local FK = res.failKind ~= nil and res.failKind ~= "" and res.failKind or "gate" -- 80
	local F = FAILS[FK] ~= nil and FAILS[FK] or FAILS.gate -- 81
	local frame = createSceneFrame(0.18) -- 82
	local root = frame.inner -- 83
	local function block(p, x, y, w, h, c, al) -- 85
		if al == nil then -- 85
			al = 1 -- 85
		end -- 85
		local s = Sprite(S .. "white.png") -- 86
		s.size = Size( -- 87
			math.abs(w), -- 87
			math.abs(h) -- 87
		) -- 87
		s.anchor = Vec2(0, 1) -- 88
		s.color = c -- 89
		s.opacity = al -- 90
		s.position = Vec2( -- 91
			x, -- 91
			Y(y) -- 91
		) -- 91
		s:addTo(p) -- 92
		return s -- 93
	end -- 85
	local function img(p, f, x, y, w, h) -- 95
		local s = Sprite(f) -- 96
		s.size = Size(w, h) -- 97
		s.anchor = Vec2(0, 1) -- 98
		s.position = Vec2( -- 99
			x, -- 99
			Y(y) -- 99
		) -- 99
		s:addTo(p) -- 100
		return s -- 101
	end -- 95
	local function label(p, font, size, c, x, y, ax, ls) -- 103
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 104
		lb.color = c -- 105
		lb.anchor = Vec2(ax, 1) -- 106
		lb.scaleX = 0.71 -- 107
		lb.scaleY = 0.71 -- 107
		lb.position = Vec2( -- 108
			x, -- 108
			Y(y) + size -- 108
		) -- 108
		lb.opacity = 0 -- 109
		if ls > 0 then -- 109
			lb.spacing = math.floor(ls * 2 + 0.5) -- 110
		end -- 110
		lb:addTo(p) -- 111
		return lb -- 112
	end -- 103
	local layer = Node() -- 115
	layer.size = Size(W, H) -- 116
	layer.anchor = Vec2(0, 0) -- 117
	layer.position = Vec2(0, 0) -- 118
	layer:addTo(root) -- 119
	img( -- 122
		layer, -- 122
		S .. "lv2_paper.png", -- 122
		0, -- 122
		0, -- 122
		W, -- 122
		H + 4 -- 122
	) -- 122
	local HZ = 470 -- 127
	local hillA = {Vec2( -- 129
		0, -- 129
		Y(HZ + 40) -- 129
	)} -- 129
	do -- 129
		local x = 0 -- 130
		while x <= W do -- 130
			hillA[#hillA + 1] = Vec2( -- 131
				x, -- 131
				Y(HZ - 30 - math.sin(x * 0.004) * 26 - math.sin(x * 0.011) * 12) -- 131
			) -- 131
			x = x + 40 -- 130
		end -- 130
	end -- 130
	hillA[#hillA + 1] = Vec2( -- 133
		W, -- 133
		Y(HZ + 40) -- 133
	) -- 133
	local hillDn = DrawNode() -- 134
	hillDn:addTo(layer) -- 135
	do -- 135
		local vv = {} -- 137
		for ____, v in ipairs(hillA) do -- 138
			vv[#vv + 1] = { -- 138
				v, -- 138
				Color(197, 188, 156, 120) -- 138
			} -- 138
		end -- 138
		hillDn:drawVertices(vv) -- 139
	end -- 139
	do -- 139
		hillDn:drawCircle( -- 143
			Vec2( -- 143
				760, -- 143
				Y(200) -- 143
			), -- 143
			28, -- 143
			Color(223, 210, 172, 150) -- 143
		) -- 143
		hillDn:drawRing( -- 144
			Vec2( -- 144
				760, -- 144
				Y(200) -- 144
			), -- 144
			27, -- 144
			28.6, -- 144
			Color(36, 73, 70, 40) -- 144
		) -- 144
	end -- 144
	local WALL_T = 430 -- 148
	local WALL_B = 620 -- 148
	block( -- 149
		layer, -- 149
		0, -- 149
		WALL_T, -- 149
		W, -- 149
		WALL_B - WALL_T, -- 149
		mixCol(C_SANDD, C_PAPER2, 0.78) -- 149
	) -- 149
	block( -- 150
		layer, -- 150
		0, -- 150
		WALL_T, -- 150
		W, -- 150
		2, -- 150
		Color(36, 73, 70, 45) -- 150
	) -- 150
	do -- 150
		local y = WALL_T + 40 -- 151
		while y < WALL_B do -- 151
			block( -- 152
				layer, -- 152
				0, -- 152
				y, -- 152
				W, -- 152
				1.2, -- 152
				C_SEAM, -- 152
				0.1 -- 152
			) -- 152
			y = y + 44 -- 151
		end -- 151
	end -- 151
	block( -- 155
		layer, -- 155
		0, -- 155
		WALL_B, -- 155
		W, -- 155
		H - WALL_B, -- 155
		mixCol(C_SANDD, C_PAPER, 0.62) -- 155
	) -- 155
	block( -- 156
		layer, -- 156
		0, -- 156
		WALL_B - 1.5, -- 156
		W, -- 156
		3, -- 156
		Color(36, 73, 70, 110) -- 156
	) -- 156
	block( -- 159
		layer, -- 159
		560, -- 159
		WALL_B - 58, -- 159
		34, -- 159
		58, -- 159
		mixCol(C_GOLD, C_PAPER2, 0.55) -- 159
	) -- 159
	block( -- 160
		layer, -- 160
		552, -- 160
		WALL_B - 66, -- 160
		50, -- 160
		10, -- 160
		mixCol(C_GOLD, C_PAPER2, 0.4) -- 160
	) -- 160
	block( -- 161
		layer, -- 161
		690, -- 161
		WALL_B - 44, -- 161
		20, -- 161
		44, -- 161
		mixCol(C_GOLD, C_PAPER2, 0.42) -- 161
	) -- 161
	block( -- 162
		layer, -- 162
		686, -- 162
		WALL_B - 54, -- 162
		28, -- 162
		12, -- 162
		mixCol(C_GOLD, C_PAPER2, 0.3) -- 162
	) -- 162
	local faceName = won and "laugh" or "dizzy" -- 166
	local face = img( -- 167
		layer, -- 167
		((S .. "face_") .. faceName) .. ".png", -- 167
		880, -- 167
		400, -- 167
		240, -- 167
		320 -- 167
	) -- 167
	hillDn:drawEllipse( -- 168
		Vec2( -- 168
			1000, -- 168
			Y(718) -- 168
		), -- 168
		78, -- 168
		10, -- 168
		Color(23, 51, 48, 38) -- 168
	) -- 168
	local burst = DrawNode() -- 171
	burst:addTo(layer) -- 172
	do -- 172
		local i = 0 -- 173
		while i < 40 do -- 173
			local ang = i / 40 * math.pi * 2 + 0.31 -- 174
			local j = i * 37 % 11 / 11 -- 175
			local r0 = 210 * (0.86 + 0.3 * j) -- 176
			local r1 = 340 * (0.72 + 0.46 * j) -- 177
			burst:drawSegment( -- 178
				Vec2( -- 179
					250 + math.cos(ang) * r0, -- 179
					Y(330 + math.sin(ang) * r0) -- 179
				), -- 179
				Vec2( -- 180
					250 + math.cos(ang) * r1, -- 180
					Y(330 + math.sin(ang) * r1) -- 180
				), -- 180
				0.8, -- 181
				Color(36, 73, 70, 30) -- 181
			) -- 181
			i = i + 1 -- 173
		end -- 173
	end -- 173
	local WASH_X1 = 900 -- 188
	local WASH_N = 30 -- 189
	do -- 189
		local i = 0 -- 190
		while i < WASH_N do -- 190
			local k = i / (WASH_N - 1) -- 191
			local a = 0.94 * (1 - k * k) -- 192
			block( -- 193
				layer, -- 193
				WASH_X1 * i / WASH_N, -- 193
				0, -- 193
				WASH_X1 / WASH_N + 1, -- 193
				H, -- 193
				C_PAPER, -- 193
				a -- 193
			) -- 193
			i = i + 1 -- 190
		end -- 190
	end -- 190
	local sealBox = block( -- 197
		layer, -- 197
		112, -- 197
		196, -- 197
		38, -- 197
		38, -- 197
		C_VERM -- 197
	) -- 197
	local sealEdge = { -- 198
		block( -- 199
			layer, -- 199
			112, -- 199
			196, -- 199
			38, -- 199
			3, -- 199
			C_DEEP, -- 199
			0.9 -- 199
		), -- 199
		block( -- 200
			layer, -- 200
			112, -- 200
			231, -- 200
			38, -- 200
			3, -- 200
			C_DEEP, -- 200
			0.9 -- 200
		), -- 200
		block( -- 201
			layer, -- 201
			112, -- 201
			196, -- 201
			3, -- 201
			38, -- 201
			C_DEEP, -- 201
			0.9 -- 201
		), -- 201
		block( -- 202
			layer, -- 202
			147, -- 202
			196, -- 202
			3, -- 202
			38, -- 202
			C_DEEP, -- 202
			0.9 -- 202
		) -- 202
	} -- 202
	local sealTxt = label( -- 204
		layer, -- 204
		FONT_B, -- 204
		21, -- 204
		C_PAPER2, -- 204
		131, -- 204
		224, -- 204
		0.5, -- 204
		0 -- 204
	) -- 204
	sealTxt.text = won and "胜" or "败" -- 205
	local sealSub = label( -- 206
		layer, -- 206
		FONT_B, -- 206
		14, -- 206
		Color(36, 73, 70, 140), -- 206
		162, -- 206
		225, -- 206
		0, -- 206
		4 -- 206
	) -- 206
	sealSub.text = "关 后" -- 207
	local title = label( -- 209
		layer, -- 209
		FONT_B, -- 209
		88, -- 209
		won and C_INK or F.accent, -- 209
		82, -- 209
		344, -- 209
		0, -- 209
		6 -- 209
	) -- 209
	title.text = won and "守　住　了" or F.title -- 210
	local boxDn = DrawNode() -- 213
	boxDn:addTo(layer) -- 214
	local fxStamp = label( -- 215
		layer, -- 215
		FONT_B, -- 215
		34, -- 215
		C_VERM, -- 215
		0, -- 215
		0, -- 215
		0.5, -- 215
		1 -- 215
	) -- 215
	fxStamp.text = F.stamp -- 216
	fxStamp.angle = -6 -- 217
	local rule = block( -- 219
		layer, -- 219
		112, -- 219
		358, -- 219
		1, -- 219
		6, -- 219
		C_VERM -- 219
	) -- 219
	local l1 = label( -- 221
		layer, -- 221
		FONT_B, -- 221
		22, -- 221
		Color(36, 73, 70, 224), -- 221
		106, -- 221
		424, -- 221
		0, -- 221
		1.2 -- 221
	) -- 221
	l1.text = won and "三队寇，全填在这座瓮城里了。" or F.l1 -- 222
	local l2 = label( -- 223
		layer, -- 223
		FONT_B, -- 223
		22, -- 223
		Color(36, 73, 70, 224), -- 223
		106, -- 223
		462, -- 223
		0, -- 223
		1.2 -- 223
	) -- 223
	l2.text = won and "墙还立着，门还没破。" or F.l2 -- 224
	local sep = block( -- 226
		layer, -- 226
		112, -- 226
		482, -- 226
		1, -- 226
		2, -- 226
		Color(36, 73, 70, 110) -- 226
	) -- 226
	local rowsK = won and ({"清掉的寇", "射出的箭", "守到的队"}) or ({"清掉的寇", "射出的箭", "丢的墙格"}) -- 228
	local K = res.kills ~= nil and res.kills or (res.fires or 0) -- 229
	local S2 = res.shots ~= nil and res.shots or (res.passed or 0) -- 230
	local W2 = res.waves ~= nil and res.waves or 1 -- 231
	local HP2 = res.hpLeft ~= nil and res.hpLeft or 5 -- 232
	local rowsV = won and ({ -- 233
		tostring(K) .. " 人", -- 234
		tostring(S2) .. " 支", -- 234
		tostring(W2) .. " / 3 队" -- 234
	}) or ({ -- 234
		tostring(K) .. " 人", -- 235
		tostring(S2) .. " 支", -- 235
		tostring(5 - HP2) .. " 格" -- 235
	}) -- 235
	local statK = {} -- 236
	local statV = {} -- 237
	do -- 237
		local i = 0 -- 238
		while i < #rowsK do -- 238
			statK[#statK + 1] = label( -- 239
				layer, -- 239
				FONT_R, -- 239
				15, -- 239
				Color(36, 73, 70, 150), -- 239
				112, -- 239
				530 + i * 26, -- 239
				0, -- 239
				1.2 -- 239
			) -- 239
			statV[#statV + 1] = label( -- 240
				layer, -- 240
				FONT_B, -- 240
				16, -- 240
				C_INK, -- 240
				300, -- 240
				530 + i * 26, -- 240
				1, -- 240
				0.8 -- 240
			) -- 240
			statK[i + 1].text = rowsK[i + 1] -- 241
			statV[i + 1].text = rowsV[i + 1] -- 242
			i = i + 1 -- 238
		end -- 238
	end -- 238
	local tip = label( -- 245
		layer, -- 245
		FONT_B, -- 245
		17, -- 245
		Color(36, 73, 70, 205), -- 245
		112, -- 245
		646, -- 245
		0, -- 245
		1.2 -- 245
	) -- 245
	tip.text = won and "墙在，城就在。" or F.tip -- 246
	local grade = label( -- 248
		layer, -- 248
		FONT_B, -- 248
		26, -- 248
		C_VERM, -- 248
		560, -- 248
		220, -- 248
		0.5, -- 248
		0 -- 248
	) -- 248
	grade.text = not won and "丙" or ((res.fires or 0) >= 9 and "甲" or ((res.fires or 0) >= 8 and "乙" or "丙")) -- 249
	local gradeSub = label( -- 250
		layer, -- 250
		FONT_R, -- 250
		10, -- 250
		Color(36, 73, 70, 115), -- 250
		560, -- 250
		264, -- 250
		0.5, -- 250
		2 -- 250
	) -- 250
	gradeSub.text = "本次评级" -- 251
	local BW1 = won and 200 or 260 -- 254
	local BW2 = 260 -- 254
	local b1Shadow = block( -- 255
		layer, -- 255
		112 + 9, -- 255
		660 + 9, -- 255
		BW1, -- 255
		60, -- 255
		C_DEEP, -- 255
		0.85 -- 255
	) -- 255
	local b1Paper = block( -- 256
		layer, -- 256
		112, -- 256
		660, -- 256
		BW1, -- 256
		60, -- 256
		C_PAPER2 -- 256
	) -- 256
	local b1Edge = { -- 257
		block( -- 258
			layer, -- 258
			112, -- 258
			660, -- 258
			BW1, -- 258
			3, -- 258
			C_DEEP -- 258
		), -- 258
		block( -- 258
			layer, -- 258
			112, -- 258
			717, -- 258
			BW1, -- 258
			3, -- 258
			C_DEEP -- 258
		), -- 258
		block( -- 259
			layer, -- 259
			112, -- 259
			660, -- 259
			3, -- 259
			60, -- 259
			C_DEEP -- 259
		), -- 259
		block( -- 259
			layer, -- 259
			112 + BW1 - 3, -- 259
			660, -- 259
			3, -- 259
			60, -- 259
			C_DEEP -- 259
		) -- 259
	} -- 259
	local b1Txt = label( -- 261
		layer, -- 261
		FONT_B, -- 261
		20, -- 261
		C_DEEP, -- 261
		112 + BW1 / 2, -- 261
		694, -- 261
		0.5, -- 261
		2 -- 261
	) -- 261
	b1Txt.text = won and "好" or "再来一次" -- 262
	local b2Shadow = block( -- 264
		layer, -- 264
		340 + 9, -- 264
		660 + 9, -- 264
		BW2, -- 264
		60, -- 264
		C_DEEP, -- 264
		0.85 -- 264
	) -- 264
	local b2Paper = block( -- 265
		layer, -- 265
		340, -- 265
		660, -- 265
		BW2, -- 265
		60, -- 265
		C_PAPER2 -- 265
	) -- 265
	local b2Edge = { -- 266
		block( -- 267
			layer, -- 267
			340, -- 267
			660, -- 267
			BW2, -- 267
			3, -- 267
			C_DEEP -- 267
		), -- 267
		block( -- 267
			layer, -- 267
			340, -- 267
			717, -- 267
			BW2, -- 267
			3, -- 267
			C_DEEP -- 267
		), -- 267
		block( -- 268
			layer, -- 268
			340, -- 268
			660, -- 268
			3, -- 268
			60, -- 268
			C_DEEP -- 268
		), -- 268
		block( -- 268
			layer, -- 268
			340 + BW2 - 3, -- 268
			660, -- 268
			3, -- 268
			60, -- 268
			C_DEEP -- 268
		) -- 268
	} -- 268
	local b2Txt = label( -- 270
		layer, -- 270
		FONT_B, -- 270
		20, -- 270
		C_DEEP, -- 270
		340 + BW2 / 2, -- 270
		694, -- 270
		0.5, -- 270
		2 -- 270
	) -- 270
	b2Txt.text = "重打一遍" -- 271
	if not won then -- 271
		b2Shadow.visible = false -- 272
		b2Paper.visible = false -- 272
		for ____, e in ipairs(b2Edge) do -- 272
			e.visible = false -- 272
		end -- 272
		b2Txt.visible = false -- 272
	end -- 272
	local foot = label( -- 274
		layer, -- 274
		FONT_R, -- 274
		12, -- 274
		Color(36, 73, 70, 105), -- 274
		112, -- 274
		764, -- 274
		0, -- 274
		1.2 -- 274
	) -- 274
	foot.text = "永昌堡 · 嘉靖四十年 · 五月" -- 275
	local time = 0 -- 278
	local hov1 = 0 -- 279
	local hov2 = 0 -- 279
	local prs1 = 0 -- 279
	local prs2 = 0 -- 279
	local hovered = 0 -- 279
	local pressT = -1 -- 279
	local pressedBtn = 0 -- 280
	local function at(t0, dur) -- 281
		local v = (time - t0) / dur -- 282
		return v <= 0 and 0 or (v >= 1 and 1 or v * v * (3 - 2 * v)) -- 283
	end -- 281
	local function tick(dt) -- 286
		time = time + dt -- 287
		local aSeal = at(0.3, 0.28) -- 289
		local ks = 1 + 0.9 * (1 - aSeal) -- 290
		sealBox.opacity = aSeal -- 291
		sealBox.size = Size(38 * ks, 38 * ks) -- 292
		sealBox.anchor = Vec2(0, 1) -- 293
		sealBox.position = Vec2( -- 294
			131 - 19 * ks, -- 294
			Y(215 - 19 * ks) -- 294
		) -- 294
		do -- 294
			local i = 0 -- 295
			while i < 4 do -- 295
				sealEdge[i + 1].opacity = aSeal * 0.9 -- 295
				i = i + 1 -- 295
			end -- 295
		end -- 295
		sealTxt.opacity = aSeal -- 296
		sealSub.opacity = aSeal * 0.55 -- 297
		local aTitle = at(0.44, 0.55) -- 299
		title.opacity = aTitle -- 300
		title.position = Vec2( -- 301
			82 + (1 - aTitle) * 44, -- 301
			Y(330) + 88 -- 301
		) -- 301
		boxDn:clear() -- 303
		local st = time - 0.62 -- 304
		if not won and st > 0 then -- 304
			local bx = 106 + 372 + 46 -- 306
			local ao = math.min(1, st * 4) -- 307
			fxStamp.visible = true -- 308
			fxStamp.position = Vec2( -- 309
				bx - 26, -- 309
				Y(338) -- 309
			) -- 309
			fxStamp.opacity = ao -- 310
		else -- 310
			fxStamp.visible = false -- 312
		end -- 312
		local aRule = at(0.72, 0.42) -- 315
		rule.size = Size( -- 316
			math.max(1, 128 * aRule), -- 316
			4 -- 316
		) -- 316
		rule.anchor = Vec2(0, 1) -- 317
		rule.position = Vec2( -- 318
			112, -- 318
			Y(358) -- 318
		) -- 318
		rule.opacity = aRule > 0 and 1 or 0 -- 319
		local a1 = at(0.84, 0.5) -- 321
		l1.opacity = a1 -- 322
		l1.position = Vec2( -- 323
			106, -- 323
			Y(402 + (1 - a1) * 12) + 22 -- 323
		) -- 323
		local a2 = at(0.98, 0.5) -- 324
		l2.opacity = a2 -- 325
		l2.position = Vec2( -- 326
			106, -- 326
			Y(440 + (1 - a2) * 12) + 22 -- 326
		) -- 326
		local aSep = at(1.08, 0.42) -- 328
		sep.size = Size( -- 329
			math.max(1, 448 * aSep), -- 329
			2 -- 329
		) -- 329
		sep.anchor = Vec2(0, 1) -- 330
		sep.position = Vec2( -- 331
			112, -- 331
			Y(482) -- 331
		) -- 331
		sep.opacity = aSep > 0 and 1 or 0 -- 332
		do -- 332
			local i = 0 -- 334
			while i < #statK do -- 334
				local a = at(1.08 + i * 0.1, 0.42) -- 335
				statK[i + 1].opacity = a -- 336
				statV[i + 1].opacity = a -- 337
				statK[i + 1].position = Vec2( -- 338
					112, -- 338
					Y(516 + i * 26 + (1 - a) * 8) + 15 -- 338
				) -- 338
				statV[i + 1].position = Vec2( -- 339
					300, -- 339
					Y(516 + i * 26 + (1 - a) * 8) + 16 -- 339
				) -- 339
				i = i + 1 -- 334
			end -- 334
		end -- 334
		tip.opacity = at(1.3, 0.5) -- 342
		local aG = at(1.46, 0.26) -- 344
		grade.opacity = aG -- 345
		if aG > 0 then -- 345
			boxDn:drawSegment( -- 347
				Vec2( -- 347
					538, -- 347
					Y(190) -- 347
				), -- 347
				Vec2( -- 347
					582, -- 347
					Y(190) -- 347
				), -- 347
				1.3, -- 347
				Color( -- 347
					163, -- 347
					59, -- 347
					42, -- 347
					math.floor(aG * 235 + 0.5) -- 347
				) -- 347
			) -- 347
			boxDn:drawSegment( -- 348
				Vec2( -- 348
					538, -- 348
					Y(234) -- 348
				), -- 348
				Vec2( -- 348
					582, -- 348
					Y(234) -- 348
				), -- 348
				1.3, -- 348
				Color( -- 348
					163, -- 348
					59, -- 348
					42, -- 348
					math.floor(aG * 235 + 0.5) -- 348
				) -- 348
			) -- 348
			boxDn:drawSegment( -- 349
				Vec2( -- 349
					538, -- 349
					Y(190) -- 349
				), -- 349
				Vec2( -- 349
					538, -- 349
					Y(234) -- 349
				), -- 349
				1.3, -- 349
				Color( -- 349
					163, -- 349
					59, -- 349
					42, -- 349
					math.floor(aG * 235 + 0.5) -- 349
				) -- 349
			) -- 349
			boxDn:drawSegment( -- 350
				Vec2( -- 350
					582, -- 350
					Y(190) -- 350
				), -- 350
				Vec2( -- 350
					582, -- 350
					Y(234) -- 350
				), -- 350
				1.3, -- 350
				Color( -- 350
					163, -- 350
					59, -- 350
					42, -- 350
					math.floor(aG * 235 + 0.5) -- 350
				) -- 350
			) -- 350
		end -- 350
		gradeSub.opacity = at(1.52, 0.4) -- 352
		local aBtn = at(1.72, 0.5) -- 355
		hov1 = math.max( -- 356
			0, -- 356
			math.min(1, hov1 + (hovered == 1 and dt / 0.14 or -dt / 0.14)) -- 356
		) -- 356
		hov2 = math.max( -- 357
			0, -- 357
			math.min(1, hov2 + (hovered == 2 and dt / 0.14 or -dt / 0.14)) -- 357
		) -- 357
		prs1 = math.max( -- 358
			0, -- 358
			math.min(1, prs1 + (pressT >= 0 and hovered == 1 and dt / 0.08 or -dt / 0.08)) -- 358
		) -- 358
		prs2 = math.max( -- 359
			0, -- 359
			math.min(1, prs2 + (pressT >= 0 and hovered == 2 and dt / 0.08 or -dt / 0.08)) -- 359
		) -- 359
		local he1 = hov1 * hov1 * (3 - 2 * hov1) -- 360
		local he2 = hov2 * hov2 * (3 - 2 * hov2) -- 361
		local off1 = 3 * he1 + 2 * prs1 -- 362
		local off2 = 3 * he2 + 2 * prs2 -- 363
		b1Paper.position = Vec2( -- 365
			112 + off1, -- 365
			Y(660 + off1) -- 365
		) -- 365
		b1Edge[1].position = Vec2( -- 366
			112 + off1, -- 366
			Y(660 + off1) -- 366
		) -- 366
		b1Edge[2].position = Vec2( -- 367
			112 + off1, -- 367
			Y(717 + off1) -- 367
		) -- 367
		b1Edge[3].position = Vec2( -- 368
			112 + off1, -- 368
			Y(660 + off1) -- 368
		) -- 368
		b1Edge[4].position = Vec2( -- 369
			112 + BW1 - 3 + off1, -- 369
			Y(660 + off1) -- 369
		) -- 369
		b1Txt.position = Vec2( -- 370
			112 + BW1 / 2 + off1, -- 370
			Y(694 + off1) + 20 -- 370
		) -- 370
		b1Paper.color = mixCol( -- 371
			C_PAPER2, -- 371
			Color(214, 202, 172, 255), -- 371
			he1 * 0.55 + prs1 * 0.35 -- 371
		) -- 371
		b1Shadow.opacity = aBtn * 0.85 -- 372
		b1Paper.opacity = aBtn -- 373
		for ____, e in ipairs(b1Edge) do -- 374
			e.opacity = aBtn -- 374
		end -- 374
		b1Txt.opacity = aBtn -- 375
		b2Shadow.visible = won -- 377
		b2Paper.visible = won -- 378
		b2Txt.visible = won -- 379
		for ____, e in ipairs(b2Edge) do -- 380
			e.visible = won -- 380
		end -- 380
		if won then -- 380
			b2Paper.position = Vec2( -- 382
				340 + off2, -- 382
				Y(660 + off2) -- 382
			) -- 382
			b2Edge[1].position = Vec2( -- 383
				340 + off2, -- 383
				Y(660 + off2) -- 383
			) -- 383
			b2Edge[2].position = Vec2( -- 384
				340 + off2, -- 384
				Y(717 + off2) -- 384
			) -- 384
			b2Edge[3].position = Vec2( -- 385
				340 + off2, -- 385
				Y(660 + off2) -- 385
			) -- 385
			b2Edge[4].position = Vec2( -- 386
				340 + BW2 - 3 + off2, -- 386
				Y(660 + off2) -- 386
			) -- 386
			b2Txt.position = Vec2( -- 387
				340 + BW2 / 2 + off2, -- 387
				Y(694 + off2) + 20 -- 387
			) -- 387
			b2Paper.color = mixCol( -- 388
				C_PAPER2, -- 388
				Color(214, 202, 172, 255), -- 388
				he2 * 0.55 + prs2 * 0.35 -- 388
			) -- 388
			b2Shadow.opacity = aBtn * 0.85 -- 390
			b2Paper.opacity = aBtn -- 391
			b2Txt.opacity = aBtn -- 392
			for ____, e in ipairs(b2Edge) do -- 393
				e.opacity = aBtn -- 393
			end -- 393
		end -- 393
		face.opacity = at(0.18, 0.72) -- 396
		face.position = Vec2( -- 397
			856, -- 397
			Y(348 + (1 - at(0.18, 0.72)) * 30) -- 397
		) -- 397
		foot.opacity = at(1.95, 0.6) -- 398
		if pressT >= 0 then -- 398
			pressT = pressT - dt -- 401
			if pressT <= 0 then -- 401
				pressT = -999 -- 403
				local goNext = pressedBtn == 1 and won -- 406
				close(function() -- 407
					if goNext then -- 407
						opts.onNext() -- 407
					else -- 407
						opts.onRetry() -- 407
					end -- 407
				end) -- 407
			end -- 407
		end -- 407
		return false -- 410
	end -- 286
	root:schedule(tick) -- 412
	tick(0) -- 415
	local function inRect(x, y, rx, ry, rw, rh) -- 418
		return x > rx - 8 and x < rx + rw + 8 and y > ry - 8 and y < ry + rh + 8 -- 419
	end -- 418
	frame.input:onMouseMove(function(touch) -- 420
		local x = touch.location.x -- 421
		local y = H - touch.location.y -- 421
		if inRect( -- 421
			x, -- 422
			y, -- 422
			112, -- 422
			660, -- 422
			BW1, -- 422
			60 -- 422
		) then -- 422
			hovered = 1 -- 422
			return -- 422
		end -- 422
		if won and inRect( -- 422
			x, -- 423
			y, -- 423
			340, -- 423
			660, -- 423
			BW2, -- 423
			60 -- 423
		) then -- 423
			hovered = 2 -- 423
			return -- 423
		end -- 423
		hovered = 0 -- 424
	end) -- 420
	frame.input:onTapBegan(function(touch) -- 426
		if pressT >= 0 then -- 426
			return -- 427
		end -- 427
		local x = touch.location.x -- 428
		local y = H - touch.location.y -- 428
		if inRect( -- 428
			x, -- 429
			y, -- 429
			112, -- 429
			660, -- 429
			BW1, -- 429
			60 -- 429
		) then -- 429
			pressT = 0.1 -- 429
			hovered = 1 -- 429
			pressedBtn = 1 -- 429
			return -- 429
		end -- 429
		if won and inRect( -- 429
			x, -- 430
			y, -- 430
			340, -- 430
			660, -- 430
			BW2, -- 430
			60 -- 430
		) then -- 430
			pressT = 0.1 -- 430
			hovered = 2 -- 430
			pressedBtn = 2 -- 430
		end -- 430
	end) -- 426
	frame.input:onTapEnded(function() -- 432
		hovered = 0 -- 432
	end) -- 432
	close = function(fn) -- 433
		root:unschedule() -- 434
		frame:destroy() -- 435
		fn() -- 436
	end -- 433
	root:onKeyDown(function(key) -- 438
		if key == "Space" or key == "Return" then -- 438
			if pressT < 0 then -- 438
				pressT = 0.1 -- 440
				hovered = 0 -- 440
				pressedBtn = 1 -- 440
			end -- 440
			return true -- 441
		end -- 441
		return false -- 443
	end) -- 438
	print("[Level5Result] " .. (won and "通关" or "失败")) -- 446
end -- 75
return ____exports -- 75