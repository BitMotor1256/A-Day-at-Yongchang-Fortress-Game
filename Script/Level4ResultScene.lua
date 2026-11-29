-- [ts]: Level4ResultScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 9
local Color = ____Dora.Color -- 9
local DrawNode = ____Dora.DrawNode -- 9
local Label = ____Dora.Label -- 9
local Node = ____Dora.Node -- 9
local Size = ____Dora.Size -- 9
local Sprite = ____Dora.Sprite -- 9
local Vec2 = ____Dora.Vec2 -- 9
local ____SceneFrame = require("Script.SceneFrame") -- 15
local H = ____SceneFrame.H -- 15
local createSceneFrame = ____SceneFrame.createSceneFrame -- 15
local nvg = require("nvg") -- 14
local W = 1280 -- 17
local S = "Image/StartUI/" -- 18
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 19
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 20
local C_PAPER = Color(237, 227, 200, 255) -- 22
local C_PAPER2 = Color(243, 234, 211, 255) -- 23
local C_SAND = Color(212, 203, 171, 255) -- 24
local C_SANDL = Color(227, 218, 186, 255) -- 25
local C_SANDD = Color(197, 188, 156, 255) -- 26
local C_SEAM = Color(168, 159, 127, 255) -- 27
local C_INK = Color(36, 73, 70, 255) -- 28
local C_DEEP = Color(23, 51, 48, 255) -- 29
local C_VERM = Color(163, 59, 42, 255) -- 30
local C_GOLD = Color(176, 138, 66, 255) -- 31
local function Y(v) -- 33
	return H - v -- 33
end -- 33
local function mixCol(a, b, t) -- 34
	return Color( -- 34
		math.floor(a.r + (b.r - a.r) * t + 0.5), -- 35
		math.floor(a.g + (b.g - a.g) * t + 0.5), -- 35
		math.floor(a.b + (b.b - a.b) * t + 0.5), -- 36
		255 -- 36
	) -- 36
end -- 34
local FAILS = {stone = { -- 53
	title = "撞上石头", -- 54
	stamp = "咚！", -- 54
	face = "dizzy", -- 54
	accent = C_DEEP, -- 54
	l1 = "走道上的碎石，跨过去就行。", -- 55
	l2 = "别连按 —— 跳一次就够，跳多了反而落地就撞。", -- 55
	tip = "先看清，再跳。" -- 55
}, low = { -- 55
	title = "挨了一箭", -- 56
	stamp = "嗖！", -- 56
	face = "dot", -- 56
	accent = C_VERM, -- 56
	l1 = "贴地的低箭，必须跳过去。", -- 57
	l2 = "低箭要跳，高箭要站 —— 看它飞的高度决定。", -- 57
	tip = "箭有高低，跳只有一个答案。" -- 57
}, high = { -- 57
	title = "挨了一箭", -- 58
	stamp = "啪！", -- 58
	face = "dot", -- 58
	accent = C_VERM, -- 58
	l1 = "高箭从头顶掠过，跳起来正好撞上。", -- 59
	l2 = "它冲着你胸口来的时候，站着别动。", -- 59
	tip = "不动，也是一种操作。" -- 59
}, torch = { -- 59
	title = "火灭了", -- 60
	stamp = "嗤—", -- 60
	face = "smile", -- 60
	accent = C_GOLD, -- 60
	l1 = "人在空中的时候，火把烧得更快。", -- 61
	l2 = "小石点一下就过；能不跳，就别跳。", -- 61
	tip = "省着跳，就是省着烧。" -- 61
}} -- 61
function ____exports.startLevel4Result(res, opts) -- 64
	local close -- 64
	local won = res.won -- 65
	local F = FAILS[res.failKind] ~= nil and FAILS[res.failKind] or FAILS.stone -- 66
	local frame = createSceneFrame(0.18) -- 67
	local root = frame.inner -- 68
	local function block(p, x, y, w, h, c, al) -- 70
		if al == nil then -- 70
			al = 1 -- 70
		end -- 70
		local s = Sprite(S .. "white.png") -- 71
		s.size = Size( -- 72
			math.abs(w), -- 72
			math.abs(h) -- 72
		) -- 72
		s.anchor = Vec2(0, 1) -- 73
		s.color = c -- 74
		s.opacity = al -- 75
		s.position = Vec2( -- 76
			x, -- 76
			Y(y) -- 76
		) -- 76
		s:addTo(p) -- 77
		return s -- 78
	end -- 70
	local function img(p, f, x, y, w, h) -- 80
		local s = Sprite(f) -- 81
		s.size = Size(w, h) -- 82
		s.anchor = Vec2(0, 1) -- 83
		s.position = Vec2( -- 84
			x, -- 84
			Y(y) -- 84
		) -- 84
		s:addTo(p) -- 85
		return s -- 86
	end -- 80
	local function label(p, font, size, c, x, y, ax, ls) -- 88
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 89
		lb.color = c -- 90
		lb.anchor = Vec2(ax, 1) -- 91
		lb.scaleX = 0.71 -- 92
		lb.scaleY = 0.71 -- 92
		lb.position = Vec2( -- 93
			x, -- 93
			Y(y) + size -- 93
		) -- 93
		lb.opacity = 0 -- 94
		if ls > 0 then -- 94
			lb.spacing = math.floor(ls * 2 + 0.5) -- 95
		end -- 95
		lb:addTo(p) -- 96
		return lb -- 97
	end -- 88
	local layer = Node() -- 100
	layer.size = Size(W, H) -- 101
	layer.anchor = Vec2(0, 0) -- 102
	layer.position = Vec2(0, 0) -- 103
	layer:addTo(root) -- 104
	img( -- 107
		layer, -- 107
		S .. "lv2_paper.png", -- 107
		0, -- 107
		0, -- 107
		W, -- 107
		H + 4 -- 107
	) -- 107
	local HZ = 470 -- 112
	local hillA = {Vec2( -- 114
		0, -- 114
		Y(HZ + 40) -- 114
	)} -- 114
	do -- 114
		local x = 0 -- 115
		while x <= W do -- 115
			hillA[#hillA + 1] = Vec2( -- 116
				x, -- 116
				Y(HZ - 30 - math.sin(x * 0.004) * 26 - math.sin(x * 0.011) * 12) -- 116
			) -- 116
			x = x + 40 -- 115
		end -- 115
	end -- 115
	hillA[#hillA + 1] = Vec2( -- 118
		W, -- 118
		Y(HZ + 40) -- 118
	) -- 118
	local hillDn = DrawNode() -- 119
	hillDn:addTo(layer) -- 120
	do -- 120
		local vv = {} -- 122
		for ____, v in ipairs(hillA) do -- 123
			vv[#vv + 1] = { -- 123
				v, -- 123
				Color(197, 188, 156, 120) -- 123
			} -- 123
		end -- 123
		hillDn:drawVertices(vv) -- 124
	end -- 124
	do -- 124
		hillDn:drawCircle( -- 128
			Vec2( -- 128
				760, -- 128
				Y(200) -- 128
			), -- 128
			28, -- 128
			Color(223, 210, 172, 150) -- 128
		) -- 128
		hillDn:drawRing( -- 129
			Vec2( -- 129
				760, -- 129
				Y(200) -- 129
			), -- 129
			27, -- 129
			28.6, -- 129
			Color(36, 73, 70, 40) -- 129
		) -- 129
	end -- 129
	local WALL_T = 430 -- 133
	local WALL_B = 620 -- 133
	block( -- 134
		layer, -- 134
		0, -- 134
		WALL_T, -- 134
		W, -- 134
		WALL_B - WALL_T, -- 134
		mixCol(C_SANDD, C_PAPER2, 0.78) -- 134
	) -- 134
	block( -- 135
		layer, -- 135
		0, -- 135
		WALL_T, -- 135
		W, -- 135
		2, -- 135
		Color(36, 73, 70, 45) -- 135
	) -- 135
	do -- 135
		local y = WALL_T + 40 -- 136
		while y < WALL_B do -- 136
			block( -- 137
				layer, -- 137
				0, -- 137
				y, -- 137
				W, -- 137
				1.2, -- 137
				C_SEAM, -- 137
				0.1 -- 137
			) -- 137
			y = y + 44 -- 136
		end -- 136
	end -- 136
	block( -- 140
		layer, -- 140
		0, -- 140
		WALL_B, -- 140
		W, -- 140
		H - WALL_B, -- 140
		mixCol(C_SANDD, C_PAPER, 0.62) -- 140
	) -- 140
	block( -- 141
		layer, -- 141
		0, -- 141
		WALL_B - 1.5, -- 141
		W, -- 141
		3, -- 141
		Color(36, 73, 70, 110) -- 141
	) -- 141
	block( -- 144
		layer, -- 144
		560, -- 144
		WALL_B - 58, -- 144
		34, -- 144
		58, -- 144
		mixCol(C_GOLD, C_PAPER2, 0.55) -- 144
	) -- 144
	block( -- 145
		layer, -- 145
		552, -- 145
		WALL_B - 66, -- 145
		50, -- 145
		10, -- 145
		mixCol(C_GOLD, C_PAPER2, 0.4) -- 145
	) -- 145
	block( -- 146
		layer, -- 146
		690, -- 146
		WALL_B - 44, -- 146
		20, -- 146
		44, -- 146
		mixCol(C_GOLD, C_PAPER2, 0.42) -- 146
	) -- 146
	block( -- 147
		layer, -- 147
		686, -- 147
		WALL_B - 54, -- 147
		28, -- 147
		12, -- 147
		mixCol(C_GOLD, C_PAPER2, 0.3) -- 147
	) -- 147
	local faceName = won and "laugh" or "dizzy" -- 151
	local face = img( -- 152
		layer, -- 152
		((S .. "face_") .. faceName) .. ".png", -- 152
		880, -- 152
		400, -- 152
		240, -- 152
		320 -- 152
	) -- 152
	hillDn:drawEllipse( -- 153
		Vec2( -- 153
			1000, -- 153
			Y(718) -- 153
		), -- 153
		78, -- 153
		10, -- 153
		Color(23, 51, 48, 38) -- 153
	) -- 153
	local burst = DrawNode() -- 156
	burst:addTo(layer) -- 157
	do -- 157
		local i = 0 -- 158
		while i < 40 do -- 158
			local ang = i / 40 * math.pi * 2 + 0.31 -- 159
			local j = i * 37 % 11 / 11 -- 160
			local r0 = 210 * (0.86 + 0.3 * j) -- 161
			local r1 = 340 * (0.72 + 0.46 * j) -- 162
			burst:drawSegment( -- 163
				Vec2( -- 164
					250 + math.cos(ang) * r0, -- 164
					Y(330 + math.sin(ang) * r0) -- 164
				), -- 164
				Vec2( -- 165
					250 + math.cos(ang) * r1, -- 165
					Y(330 + math.sin(ang) * r1) -- 165
				), -- 165
				0.8, -- 166
				Color(36, 73, 70, 30) -- 166
			) -- 166
			i = i + 1 -- 158
		end -- 158
	end -- 158
	local WASH_X1 = 900 -- 173
	local WASH_N = 30 -- 174
	do -- 174
		local i = 0 -- 175
		while i < WASH_N do -- 175
			local k = i / (WASH_N - 1) -- 176
			local a = 0.94 * (1 - k * k) -- 177
			block( -- 178
				layer, -- 178
				WASH_X1 * i / WASH_N, -- 178
				0, -- 178
				WASH_X1 / WASH_N + 1, -- 178
				H, -- 178
				C_PAPER, -- 178
				a -- 178
			) -- 178
			i = i + 1 -- 175
		end -- 175
	end -- 175
	local sealBox = block( -- 182
		layer, -- 182
		112, -- 182
		196, -- 182
		38, -- 182
		38, -- 182
		C_VERM -- 182
	) -- 182
	local sealEdge = { -- 183
		block( -- 184
			layer, -- 184
			112, -- 184
			196, -- 184
			38, -- 184
			3, -- 184
			C_DEEP, -- 184
			0.9 -- 184
		), -- 184
		block( -- 185
			layer, -- 185
			112, -- 185
			231, -- 185
			38, -- 185
			3, -- 185
			C_DEEP, -- 185
			0.9 -- 185
		), -- 185
		block( -- 186
			layer, -- 186
			112, -- 186
			196, -- 186
			3, -- 186
			38, -- 186
			C_DEEP, -- 186
			0.9 -- 186
		), -- 186
		block( -- 187
			layer, -- 187
			147, -- 187
			196, -- 187
			3, -- 187
			38, -- 187
			C_DEEP, -- 187
			0.9 -- 187
		) -- 187
	} -- 187
	local sealTxt = label( -- 189
		layer, -- 189
		FONT_B, -- 189
		21, -- 189
		C_PAPER2, -- 189
		131, -- 189
		224, -- 189
		0.5, -- 189
		0 -- 189
	) -- 189
	sealTxt.text = won and "胜" or "败" -- 190
	local sealSub = label( -- 191
		layer, -- 191
		FONT_B, -- 191
		14, -- 191
		Color(36, 73, 70, 140), -- 191
		162, -- 191
		225, -- 191
		0, -- 191
		4 -- 191
	) -- 191
	sealSub.text = "关 后" -- 192
	local title = label( -- 194
		layer, -- 194
		FONT_B, -- 194
		88, -- 194
		won and C_INK or F.accent, -- 194
		82, -- 194
		344, -- 194
		0, -- 194
		6 -- 194
	) -- 194
	title.text = won and "到了城楼" or F.title -- 195
	local boxDn = DrawNode() -- 198
	boxDn:addTo(layer) -- 199
	local fxStamp = label( -- 200
		layer, -- 200
		FONT_B, -- 200
		34, -- 200
		C_VERM, -- 200
		0, -- 200
		0, -- 200
		0.5, -- 200
		1 -- 200
	) -- 200
	fxStamp.text = F.stamp -- 201
	fxStamp.angle = -6 -- 202
	local rule = block( -- 204
		layer, -- 204
		112, -- 204
		358, -- 204
		1, -- 204
		6, -- 204
		C_VERM -- 204
	) -- 204
	local l1 = label( -- 206
		layer, -- 206
		FONT_B, -- 206
		22, -- 206
		Color(36, 73, 70, 224), -- 206
		106, -- 206
		424, -- 206
		0, -- 206
		1.2 -- 206
	) -- 206
	l1.text = won and "十二座台，一路亮到了城楼。" or F.l1 -- 207
	local l2 = label( -- 208
		layer, -- 208
		FONT_B, -- 208
		22, -- 208
		Color(36, 73, 70, 224), -- 208
		106, -- 208
		462, -- 208
		0, -- 208
		1.2 -- 208
	) -- 208
	l2.text = won and "身后还亮着的，就是这一次的烽数。" or F.l2 -- 209
	local sep = block( -- 211
		layer, -- 211
		112, -- 211
		482, -- 211
		1, -- 211
		2, -- 211
		Color(36, 73, 70, 110) -- 211
	) -- 211
	local rowsK = won and ({"用时", "点过", "最险"}) or ({"跑到", "点过", "用时", "火把"}) -- 213
	local rowsV = won and ({ -- 214
		__TS__NumberToFixed(res.secs, 1) .. " 秒", -- 215
		tostring(res.fires) .. " / 12 座", -- 215
		tostring(math.floor(res.minTorch * 100 + 0.5)) .. " %" -- 215
	}) or ({ -- 215
		("第 " .. tostring(res.passed)) .. " 座", -- 216
		tostring(res.fires) .. " 座", -- 216
		__TS__NumberToFixed(res.secs, 1) .. " 秒", -- 216
		tostring(math.floor(res.torch * 100 + 0.5)) .. " %" -- 216
	}) -- 216
	local statK = {} -- 217
	local statV = {} -- 218
	do -- 218
		local i = 0 -- 219
		while i < #rowsK do -- 219
			statK[#statK + 1] = label( -- 220
				layer, -- 220
				FONT_R, -- 220
				15, -- 220
				Color(36, 73, 70, 150), -- 220
				112, -- 220
				530 + i * 26, -- 220
				0, -- 220
				1.2 -- 220
			) -- 220
			statV[#statV + 1] = label( -- 221
				layer, -- 221
				FONT_B, -- 221
				16, -- 221
				C_INK, -- 221
				300, -- 221
				530 + i * 26, -- 221
				1, -- 221
				0.8 -- 221
			) -- 221
			statK[i + 1].text = rowsK[i + 1] -- 222
			statV[i + 1].text = rowsV[i + 1] -- 223
			i = i + 1 -- 219
		end -- 219
	end -- 219
	local tip = label( -- 226
		layer, -- 226
		FONT_B, -- 226
		17, -- 226
		Color(36, 73, 70, 205), -- 226
		112, -- 226
		646, -- 226
		0, -- 226
		1.2 -- 226
	) -- 226
	tip.text = won and "城头有火，城里就知道。" or F.tip -- 227
	local grade = label( -- 229
		layer, -- 229
		FONT_B, -- 229
		26, -- 229
		C_VERM, -- 229
		560, -- 229
		220, -- 229
		0.5, -- 229
		0 -- 229
	) -- 229
	grade.text = not won and "丙" or (res.fires >= 9 and "甲" or (res.fires >= 8 and "乙" or "丙")) -- 230
	local gradeSub = label( -- 231
		layer, -- 231
		FONT_R, -- 231
		10, -- 231
		Color(36, 73, 70, 115), -- 231
		560, -- 231
		264, -- 231
		0.5, -- 231
		2 -- 231
	) -- 231
	gradeSub.text = "今夜评级" -- 232
	local BW1 = won and 200 or 260 -- 235
	local BW2 = 260 -- 235
	local b1Shadow = block( -- 236
		layer, -- 236
		112 + 9, -- 236
		660 + 9, -- 236
		BW1, -- 236
		60, -- 236
		C_DEEP, -- 236
		0.85 -- 236
	) -- 236
	local b1Paper = block( -- 237
		layer, -- 237
		112, -- 237
		660, -- 237
		BW1, -- 237
		60, -- 237
		C_PAPER2 -- 237
	) -- 237
	local b1Edge = { -- 238
		block( -- 239
			layer, -- 239
			112, -- 239
			660, -- 239
			BW1, -- 239
			3, -- 239
			C_DEEP -- 239
		), -- 239
		block( -- 239
			layer, -- 239
			112, -- 239
			717, -- 239
			BW1, -- 239
			3, -- 239
			C_DEEP -- 239
		), -- 239
		block( -- 240
			layer, -- 240
			112, -- 240
			660, -- 240
			3, -- 240
			60, -- 240
			C_DEEP -- 240
		), -- 240
		block( -- 240
			layer, -- 240
			112 + BW1 - 3, -- 240
			660, -- 240
			3, -- 240
			60, -- 240
			C_DEEP -- 240
		) -- 240
	} -- 240
	local b1Txt = label( -- 242
		layer, -- 242
		FONT_B, -- 242
		20, -- 242
		C_DEEP, -- 242
		112 + BW1 / 2, -- 242
		694, -- 242
		0.5, -- 242
		2 -- 242
	) -- 242
	b1Txt.text = won and "好" or "再来一次" -- 243
	local b2Shadow = block( -- 245
		layer, -- 245
		340 + 9, -- 245
		660 + 9, -- 245
		BW2, -- 245
		60, -- 245
		C_DEEP, -- 245
		0.85 -- 245
	) -- 245
	local b2Paper = block( -- 246
		layer, -- 246
		340, -- 246
		660, -- 246
		BW2, -- 246
		60, -- 246
		C_PAPER2 -- 246
	) -- 246
	local b2Edge = { -- 247
		block( -- 248
			layer, -- 248
			340, -- 248
			660, -- 248
			BW2, -- 248
			3, -- 248
			C_DEEP -- 248
		), -- 248
		block( -- 248
			layer, -- 248
			340, -- 248
			717, -- 248
			BW2, -- 248
			3, -- 248
			C_DEEP -- 248
		), -- 248
		block( -- 249
			layer, -- 249
			340, -- 249
			660, -- 249
			3, -- 249
			60, -- 249
			C_DEEP -- 249
		), -- 249
		block( -- 249
			layer, -- 249
			340 + BW2 - 3, -- 249
			660, -- 249
			3, -- 249
			60, -- 249
			C_DEEP -- 249
		) -- 249
	} -- 249
	local b2Txt = label( -- 251
		layer, -- 251
		FONT_B, -- 251
		20, -- 251
		C_DEEP, -- 251
		340 + BW2 / 2, -- 251
		694, -- 251
		0.5, -- 251
		2 -- 251
	) -- 251
	b2Txt.text = "再跑一次" -- 252
	if not won then -- 252
		b2Shadow.visible = false -- 253
		b2Paper.visible = false -- 253
		for ____, e in ipairs(b2Edge) do -- 253
			e.visible = false -- 253
		end -- 253
		b2Txt.visible = false -- 253
	end -- 253
	local foot = label( -- 255
		layer, -- 255
		FONT_R, -- 255
		12, -- 255
		Color(36, 73, 70, 105), -- 255
		112, -- 255
		764, -- 255
		0, -- 255
		1.2 -- 255
	) -- 255
	foot.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 256
	local time = 0 -- 259
	local hov1 = 0 -- 260
	local hov2 = 0 -- 260
	local prs1 = 0 -- 260
	local prs2 = 0 -- 260
	local hovered = 0 -- 260
	local pressT = -1 -- 260
	local pressedBtn = 0 -- 261
	local function at(t0, dur) -- 262
		local v = (time - t0) / dur -- 263
		return v <= 0 and 0 or (v >= 1 and 1 or v * v * (3 - 2 * v)) -- 264
	end -- 262
	local function tick(dt) -- 267
		time = time + dt -- 268
		local aSeal = at(0.3, 0.28) -- 270
		local ks = 1 + 0.9 * (1 - aSeal) -- 271
		sealBox.opacity = aSeal -- 272
		sealBox.size = Size(38 * ks, 38 * ks) -- 273
		sealBox.anchor = Vec2(0, 1) -- 274
		sealBox.position = Vec2( -- 275
			131 - 19 * ks, -- 275
			Y(215 - 19 * ks) -- 275
		) -- 275
		do -- 275
			local i = 0 -- 276
			while i < 4 do -- 276
				sealEdge[i + 1].opacity = aSeal * 0.9 -- 276
				i = i + 1 -- 276
			end -- 276
		end -- 276
		sealTxt.opacity = aSeal -- 277
		sealSub.opacity = aSeal * 0.55 -- 278
		local aTitle = at(0.44, 0.55) -- 280
		title.opacity = aTitle -- 281
		title.position = Vec2( -- 282
			82 + (1 - aTitle) * 44, -- 282
			Y(330) + 88 -- 282
		) -- 282
		boxDn:clear() -- 284
		local st = time - 0.62 -- 285
		if not won and st > 0 then -- 285
			local bx = 106 + 372 + 46 -- 287
			local ao = math.min(1, st * 4) -- 288
			fxStamp.visible = true -- 289
			fxStamp.position = Vec2( -- 290
				bx - 26, -- 290
				Y(338) -- 290
			) -- 290
			fxStamp.opacity = ao -- 291
		else -- 291
			fxStamp.visible = false -- 293
		end -- 293
		local aRule = at(0.72, 0.42) -- 296
		rule.size = Size( -- 297
			math.max(1, 128 * aRule), -- 297
			4 -- 297
		) -- 297
		rule.anchor = Vec2(0, 1) -- 298
		rule.position = Vec2( -- 299
			112, -- 299
			Y(358) -- 299
		) -- 299
		rule.opacity = aRule > 0 and 1 or 0 -- 300
		local a1 = at(0.84, 0.5) -- 302
		l1.opacity = a1 -- 303
		l1.position = Vec2( -- 304
			106, -- 304
			Y(402 + (1 - a1) * 12) + 22 -- 304
		) -- 304
		local a2 = at(0.98, 0.5) -- 305
		l2.opacity = a2 -- 306
		l2.position = Vec2( -- 307
			106, -- 307
			Y(440 + (1 - a2) * 12) + 22 -- 307
		) -- 307
		local aSep = at(1.08, 0.42) -- 309
		sep.size = Size( -- 310
			math.max(1, 448 * aSep), -- 310
			2 -- 310
		) -- 310
		sep.anchor = Vec2(0, 1) -- 311
		sep.position = Vec2( -- 312
			112, -- 312
			Y(482) -- 312
		) -- 312
		sep.opacity = aSep > 0 and 1 or 0 -- 313
		do -- 313
			local i = 0 -- 315
			while i < #statK do -- 315
				local a = at(1.08 + i * 0.1, 0.42) -- 316
				statK[i + 1].opacity = a -- 317
				statV[i + 1].opacity = a -- 318
				statK[i + 1].position = Vec2( -- 319
					112, -- 319
					Y(516 + i * 26 + (1 - a) * 8) + 15 -- 319
				) -- 319
				statV[i + 1].position = Vec2( -- 320
					300, -- 320
					Y(516 + i * 26 + (1 - a) * 8) + 16 -- 320
				) -- 320
				i = i + 1 -- 315
			end -- 315
		end -- 315
		tip.opacity = at(1.3, 0.5) -- 323
		local aG = at(1.46, 0.26) -- 325
		grade.opacity = aG -- 326
		if aG > 0 then -- 326
			boxDn:drawSegment( -- 328
				Vec2( -- 328
					538, -- 328
					Y(190) -- 328
				), -- 328
				Vec2( -- 328
					582, -- 328
					Y(190) -- 328
				), -- 328
				1.3, -- 328
				Color( -- 328
					163, -- 328
					59, -- 328
					42, -- 328
					math.floor(aG * 235 + 0.5) -- 328
				) -- 328
			) -- 328
			boxDn:drawSegment( -- 329
				Vec2( -- 329
					538, -- 329
					Y(234) -- 329
				), -- 329
				Vec2( -- 329
					582, -- 329
					Y(234) -- 329
				), -- 329
				1.3, -- 329
				Color( -- 329
					163, -- 329
					59, -- 329
					42, -- 329
					math.floor(aG * 235 + 0.5) -- 329
				) -- 329
			) -- 329
			boxDn:drawSegment( -- 330
				Vec2( -- 330
					538, -- 330
					Y(190) -- 330
				), -- 330
				Vec2( -- 330
					538, -- 330
					Y(234) -- 330
				), -- 330
				1.3, -- 330
				Color( -- 330
					163, -- 330
					59, -- 330
					42, -- 330
					math.floor(aG * 235 + 0.5) -- 330
				) -- 330
			) -- 330
			boxDn:drawSegment( -- 331
				Vec2( -- 331
					582, -- 331
					Y(190) -- 331
				), -- 331
				Vec2( -- 331
					582, -- 331
					Y(234) -- 331
				), -- 331
				1.3, -- 331
				Color( -- 331
					163, -- 331
					59, -- 331
					42, -- 331
					math.floor(aG * 235 + 0.5) -- 331
				) -- 331
			) -- 331
		end -- 331
		gradeSub.opacity = at(1.52, 0.4) -- 333
		local aBtn = at(1.72, 0.5) -- 336
		hov1 = math.max( -- 337
			0, -- 337
			math.min(1, hov1 + (hovered == 1 and dt / 0.14 or -dt / 0.14)) -- 337
		) -- 337
		hov2 = math.max( -- 338
			0, -- 338
			math.min(1, hov2 + (hovered == 2 and dt / 0.14 or -dt / 0.14)) -- 338
		) -- 338
		prs1 = math.max( -- 339
			0, -- 339
			math.min(1, prs1 + (pressT >= 0 and hovered == 1 and dt / 0.08 or -dt / 0.08)) -- 339
		) -- 339
		prs2 = math.max( -- 340
			0, -- 340
			math.min(1, prs2 + (pressT >= 0 and hovered == 2 and dt / 0.08 or -dt / 0.08)) -- 340
		) -- 340
		local he1 = hov1 * hov1 * (3 - 2 * hov1) -- 341
		local he2 = hov2 * hov2 * (3 - 2 * hov2) -- 342
		local off1 = 3 * he1 + 2 * prs1 -- 343
		local off2 = 3 * he2 + 2 * prs2 -- 344
		b1Paper.position = Vec2( -- 346
			112 + off1, -- 346
			Y(660 + off1) -- 346
		) -- 346
		b1Edge[1].position = Vec2( -- 347
			112 + off1, -- 347
			Y(660 + off1) -- 347
		) -- 347
		b1Edge[2].position = Vec2( -- 348
			112 + off1, -- 348
			Y(717 + off1) -- 348
		) -- 348
		b1Edge[3].position = Vec2( -- 349
			112 + off1, -- 349
			Y(660 + off1) -- 349
		) -- 349
		b1Edge[4].position = Vec2( -- 350
			112 + BW1 - 3 + off1, -- 350
			Y(660 + off1) -- 350
		) -- 350
		b1Txt.position = Vec2( -- 351
			112 + BW1 / 2 + off1, -- 351
			Y(694 + off1) + 20 -- 351
		) -- 351
		b1Paper.color = mixCol( -- 352
			C_PAPER2, -- 352
			Color(214, 202, 172, 255), -- 352
			he1 * 0.55 + prs1 * 0.35 -- 352
		) -- 352
		b1Shadow.opacity = aBtn * 0.85 -- 353
		b1Paper.opacity = aBtn -- 354
		for ____, e in ipairs(b1Edge) do -- 355
			e.opacity = aBtn -- 355
		end -- 355
		b1Txt.opacity = aBtn -- 356
		b2Shadow.visible = won -- 358
		b2Paper.visible = won -- 359
		b2Txt.visible = won -- 360
		for ____, e in ipairs(b2Edge) do -- 361
			e.visible = won -- 361
		end -- 361
		if won then -- 361
			b2Paper.position = Vec2( -- 363
				340 + off2, -- 363
				Y(660 + off2) -- 363
			) -- 363
			b2Edge[1].position = Vec2( -- 364
				340 + off2, -- 364
				Y(660 + off2) -- 364
			) -- 364
			b2Edge[2].position = Vec2( -- 365
				340 + off2, -- 365
				Y(717 + off2) -- 365
			) -- 365
			b2Edge[3].position = Vec2( -- 366
				340 + off2, -- 366
				Y(660 + off2) -- 366
			) -- 366
			b2Edge[4].position = Vec2( -- 367
				340 + BW2 - 3 + off2, -- 367
				Y(660 + off2) -- 367
			) -- 367
			b2Txt.position = Vec2( -- 368
				340 + BW2 / 2 + off2, -- 368
				Y(694 + off2) + 20 -- 368
			) -- 368
			b2Paper.color = mixCol( -- 369
				C_PAPER2, -- 369
				Color(214, 202, 172, 255), -- 369
				he2 * 0.55 + prs2 * 0.35 -- 369
			) -- 369
			b2Shadow.opacity = aBtn * 0.85 -- 371
			b2Paper.opacity = aBtn -- 372
			b2Txt.opacity = aBtn -- 373
			for ____, e in ipairs(b2Edge) do -- 374
				e.opacity = aBtn -- 374
			end -- 374
		end -- 374
		face.opacity = at(0.18, 0.72) -- 377
		face.position = Vec2( -- 378
			856, -- 378
			Y(348 + (1 - at(0.18, 0.72)) * 30) -- 378
		) -- 378
		foot.opacity = at(1.95, 0.6) -- 379
		if pressT >= 0 then -- 379
			pressT = pressT - dt -- 382
			if pressT <= 0 then -- 382
				pressT = -999 -- 384
				local goNext = pressedBtn == 1 and won -- 386
				close(function() -- 387
					if goNext then -- 387
						opts.onNext() -- 387
					else -- 387
						opts.onRetry() -- 387
					end -- 387
				end) -- 387
			end -- 387
		end -- 387
		return false -- 390
	end -- 267
	root:schedule(tick) -- 392
	tick(0) -- 395
	local function inRect(x, y, rx, ry, rw, rh) -- 398
		return x > rx - 8 and x < rx + rw + 8 and y > ry - 8 and y < ry + rh + 8 -- 399
	end -- 398
	frame.input:onMouseMove(function(touch) -- 400
		local x = touch.location.x -- 401
		local y = H - touch.location.y -- 401
		if inRect( -- 401
			x, -- 402
			y, -- 402
			112, -- 402
			660, -- 402
			BW1, -- 402
			60 -- 402
		) then -- 402
			hovered = 1 -- 402
			return -- 402
		end -- 402
		if won and inRect( -- 402
			x, -- 403
			y, -- 403
			340, -- 403
			660, -- 403
			BW2, -- 403
			60 -- 403
		) then -- 403
			hovered = 2 -- 403
			return -- 403
		end -- 403
		hovered = 0 -- 404
	end) -- 400
	frame.input:onTapBegan(function(touch) -- 406
		if pressT >= 0 then -- 406
			return -- 407
		end -- 407
		local x = touch.location.x -- 408
		local y = H - touch.location.y -- 408
		if inRect( -- 408
			x, -- 409
			y, -- 409
			112, -- 409
			660, -- 409
			BW1, -- 409
			60 -- 409
		) then -- 409
			pressT = 0.1 -- 409
			hovered = 1 -- 409
			pressedBtn = 1 -- 409
			return -- 409
		end -- 409
		if won and inRect( -- 409
			x, -- 410
			y, -- 410
			340, -- 410
			660, -- 410
			BW2, -- 410
			60 -- 410
		) then -- 410
			pressT = 0.1 -- 410
			hovered = 2 -- 410
			pressedBtn = 2 -- 410
		end -- 410
	end) -- 406
	frame.input:onTapEnded(function() -- 412
		hovered = 0 -- 412
	end) -- 412
	close = function(fn) -- 413
		root:unschedule() -- 414
		frame:destroy() -- 415
		fn() -- 416
	end -- 413
	root:onKeyDown(function(key) -- 418
		if key == "Space" or key == "Return" then -- 418
			if pressT < 0 then -- 418
				pressT = 0.1 -- 420
				hovered = 0 -- 420
			end -- 420
			return true -- 421
		end -- 421
		return false -- 423
	end) -- 418
	print("[Level4Result] " .. (won and "通关" or "失败")) -- 426
end -- 64
return ____exports -- 64