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
local FAILS = {stone = { -- 54
	title = "撞上石头", -- 55
	stamp = "咚！", -- 55
	face = "dizzy", -- 55
	accent = C_DEEP, -- 55
	l1 = "走道上的碎石，跨过去就行。", -- 56
	l2 = "别连按 —— 跳一次就够，跳多了反而落地就撞。", -- 56
	tip = "先看清，再跳。" -- 56
}, low = { -- 56
	title = "挨了一箭", -- 57
	stamp = "嗖！", -- 57
	face = "dot", -- 57
	accent = C_VERM, -- 57
	l1 = "贴地的低箭，必须跳过去。", -- 58
	l2 = "低箭要跳，高箭要站 —— 看它飞的高度决定。", -- 58
	tip = "箭有高低，跳只有一个答案。" -- 58
}, high = { -- 58
	title = "挨了一箭", -- 59
	stamp = "啪！", -- 59
	face = "dot", -- 59
	accent = C_VERM, -- 59
	l1 = "高箭从头顶掠过，跳起来正好撞上。", -- 60
	l2 = "它冲着你胸口来的时候，站着别动。", -- 60
	tip = "不动，也是一种操作。" -- 60
}, torch = { -- 60
	title = "火灭了", -- 61
	stamp = "嗤—", -- 61
	face = "smile", -- 61
	accent = C_GOLD, -- 61
	l1 = "人在空中的时候，火把烧得更快。", -- 62
	l2 = "小石点一下就过；能不跳，就别跳。", -- 62
	tip = "省着跳，就是省着烧。" -- 62
}} -- 62
function ____exports.startLevel4Result(res, opts) -- 65
	local close -- 65
	Audio:play(res.won and "Audio/sfx_win.wav" or "Audio/sfx_lose.wav") -- 66
	local won = res.won -- 68
	local F = FAILS[res.failKind] ~= nil and FAILS[res.failKind] or FAILS.stone -- 69
	local frame = createSceneFrame(0.18) -- 70
	local root = frame.inner -- 71
	local function block(p, x, y, w, h, c, al) -- 73
		if al == nil then -- 73
			al = 1 -- 73
		end -- 73
		local s = Sprite(S .. "white.png") -- 74
		s.size = Size( -- 75
			math.abs(w), -- 75
			math.abs(h) -- 75
		) -- 75
		s.anchor = Vec2(0, 1) -- 76
		s.color = c -- 77
		s.opacity = al -- 78
		s.position = Vec2( -- 79
			x, -- 79
			Y(y) -- 79
		) -- 79
		s:addTo(p) -- 80
		return s -- 81
	end -- 73
	local function img(p, f, x, y, w, h) -- 83
		local s = Sprite(f) -- 84
		s.size = Size(w, h) -- 85
		s.anchor = Vec2(0, 1) -- 86
		s.position = Vec2( -- 87
			x, -- 87
			Y(y) -- 87
		) -- 87
		s:addTo(p) -- 88
		return s -- 89
	end -- 83
	local function label(p, font, size, c, x, y, ax, ls) -- 91
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 92
		lb.color = c -- 93
		lb.anchor = Vec2(ax, 1) -- 94
		lb.scaleX = 0.71 -- 95
		lb.scaleY = 0.71 -- 95
		lb.position = Vec2( -- 96
			x, -- 96
			Y(y) + size -- 96
		) -- 96
		lb.opacity = 0 -- 97
		if ls > 0 then -- 97
			lb.spacing = math.floor(ls * 2 + 0.5) -- 98
		end -- 98
		lb:addTo(p) -- 99
		return lb -- 100
	end -- 91
	local layer = Node() -- 103
	layer.size = Size(W, H) -- 104
	layer.anchor = Vec2(0, 0) -- 105
	layer.position = Vec2(0, 0) -- 106
	layer:addTo(root) -- 107
	img( -- 110
		layer, -- 110
		S .. "lv2_paper.png", -- 110
		0, -- 110
		0, -- 110
		W, -- 110
		H + 4 -- 110
	) -- 110
	local HZ = 470 -- 115
	local hillA = {Vec2( -- 117
		0, -- 117
		Y(HZ + 40) -- 117
	)} -- 117
	do -- 117
		local x = 0 -- 118
		while x <= W do -- 118
			hillA[#hillA + 1] = Vec2( -- 119
				x, -- 119
				Y(HZ - 30 - math.sin(x * 0.004) * 26 - math.sin(x * 0.011) * 12) -- 119
			) -- 119
			x = x + 40 -- 118
		end -- 118
	end -- 118
	hillA[#hillA + 1] = Vec2( -- 121
		W, -- 121
		Y(HZ + 40) -- 121
	) -- 121
	local hillDn = DrawNode() -- 122
	hillDn:addTo(layer) -- 123
	do -- 123
		local vv = {} -- 125
		for ____, v in ipairs(hillA) do -- 126
			vv[#vv + 1] = { -- 126
				v, -- 126
				Color(197, 188, 156, 120) -- 126
			} -- 126
		end -- 126
		hillDn:drawVertices(vv) -- 127
	end -- 127
	do -- 127
		hillDn:drawCircle( -- 131
			Vec2( -- 131
				760, -- 131
				Y(200) -- 131
			), -- 131
			28, -- 131
			Color(223, 210, 172, 150) -- 131
		) -- 131
		hillDn:drawRing( -- 132
			Vec2( -- 132
				760, -- 132
				Y(200) -- 132
			), -- 132
			27, -- 132
			28.6, -- 132
			Color(36, 73, 70, 40) -- 132
		) -- 132
	end -- 132
	local WALL_T = 430 -- 136
	local WALL_B = 620 -- 136
	block( -- 137
		layer, -- 137
		0, -- 137
		WALL_T, -- 137
		W, -- 137
		WALL_B - WALL_T, -- 137
		mixCol(C_SANDD, C_PAPER2, 0.78) -- 137
	) -- 137
	block( -- 138
		layer, -- 138
		0, -- 138
		WALL_T, -- 138
		W, -- 138
		2, -- 138
		Color(36, 73, 70, 45) -- 138
	) -- 138
	do -- 138
		local y = WALL_T + 40 -- 139
		while y < WALL_B do -- 139
			block( -- 140
				layer, -- 140
				0, -- 140
				y, -- 140
				W, -- 140
				1.2, -- 140
				C_SEAM, -- 140
				0.1 -- 140
			) -- 140
			y = y + 44 -- 139
		end -- 139
	end -- 139
	block( -- 143
		layer, -- 143
		0, -- 143
		WALL_B, -- 143
		W, -- 143
		H - WALL_B, -- 143
		mixCol(C_SANDD, C_PAPER, 0.62) -- 143
	) -- 143
	block( -- 144
		layer, -- 144
		0, -- 144
		WALL_B - 1.5, -- 144
		W, -- 144
		3, -- 144
		Color(36, 73, 70, 110) -- 144
	) -- 144
	block( -- 147
		layer, -- 147
		560, -- 147
		WALL_B - 58, -- 147
		34, -- 147
		58, -- 147
		mixCol(C_GOLD, C_PAPER2, 0.55) -- 147
	) -- 147
	block( -- 148
		layer, -- 148
		552, -- 148
		WALL_B - 66, -- 148
		50, -- 148
		10, -- 148
		mixCol(C_GOLD, C_PAPER2, 0.4) -- 148
	) -- 148
	block( -- 149
		layer, -- 149
		690, -- 149
		WALL_B - 44, -- 149
		20, -- 149
		44, -- 149
		mixCol(C_GOLD, C_PAPER2, 0.42) -- 149
	) -- 149
	block( -- 150
		layer, -- 150
		686, -- 150
		WALL_B - 54, -- 150
		28, -- 150
		12, -- 150
		mixCol(C_GOLD, C_PAPER2, 0.3) -- 150
	) -- 150
	local faceName = won and "laugh" or "dizzy" -- 154
	local face = img( -- 155
		layer, -- 155
		((S .. "face_") .. faceName) .. ".png", -- 155
		880, -- 155
		400, -- 155
		240, -- 155
		320 -- 155
	) -- 155
	hillDn:drawEllipse( -- 156
		Vec2( -- 156
			1000, -- 156
			Y(718) -- 156
		), -- 156
		78, -- 156
		10, -- 156
		Color(23, 51, 48, 38) -- 156
	) -- 156
	local burst = DrawNode() -- 159
	burst:addTo(layer) -- 160
	do -- 160
		local i = 0 -- 161
		while i < 40 do -- 161
			local ang = i / 40 * math.pi * 2 + 0.31 -- 162
			local j = i * 37 % 11 / 11 -- 163
			local r0 = 210 * (0.86 + 0.3 * j) -- 164
			local r1 = 340 * (0.72 + 0.46 * j) -- 165
			burst:drawSegment( -- 166
				Vec2( -- 167
					250 + math.cos(ang) * r0, -- 167
					Y(330 + math.sin(ang) * r0) -- 167
				), -- 167
				Vec2( -- 168
					250 + math.cos(ang) * r1, -- 168
					Y(330 + math.sin(ang) * r1) -- 168
				), -- 168
				0.8, -- 169
				Color(36, 73, 70, 30) -- 169
			) -- 169
			i = i + 1 -- 161
		end -- 161
	end -- 161
	local WASH_X1 = 900 -- 176
	local WASH_N = 30 -- 177
	do -- 177
		local i = 0 -- 178
		while i < WASH_N do -- 178
			local k = i / (WASH_N - 1) -- 179
			local a = 0.94 * (1 - k * k) -- 180
			block( -- 181
				layer, -- 181
				WASH_X1 * i / WASH_N, -- 181
				0, -- 181
				WASH_X1 / WASH_N + 1, -- 181
				H, -- 181
				C_PAPER, -- 181
				a -- 181
			) -- 181
			i = i + 1 -- 178
		end -- 178
	end -- 178
	local sealBox = block( -- 185
		layer, -- 185
		112, -- 185
		196, -- 185
		38, -- 185
		38, -- 185
		C_VERM -- 185
	) -- 185
	local sealEdge = { -- 186
		block( -- 187
			layer, -- 187
			112, -- 187
			196, -- 187
			38, -- 187
			3, -- 187
			C_DEEP, -- 187
			0.9 -- 187
		), -- 187
		block( -- 188
			layer, -- 188
			112, -- 188
			231, -- 188
			38, -- 188
			3, -- 188
			C_DEEP, -- 188
			0.9 -- 188
		), -- 188
		block( -- 189
			layer, -- 189
			112, -- 189
			196, -- 189
			3, -- 189
			38, -- 189
			C_DEEP, -- 189
			0.9 -- 189
		), -- 189
		block( -- 190
			layer, -- 190
			147, -- 190
			196, -- 190
			3, -- 190
			38, -- 190
			C_DEEP, -- 190
			0.9 -- 190
		) -- 190
	} -- 190
	local sealTxt = label( -- 192
		layer, -- 192
		FONT_B, -- 192
		21, -- 192
		C_PAPER2, -- 192
		131, -- 192
		224, -- 192
		0.5, -- 192
		0 -- 192
	) -- 192
	sealTxt.text = won and "胜" or "败" -- 193
	local sealSub = label( -- 194
		layer, -- 194
		FONT_B, -- 194
		14, -- 194
		Color(36, 73, 70, 140), -- 194
		162, -- 194
		225, -- 194
		0, -- 194
		4 -- 194
	) -- 194
	sealSub.text = "关 后" -- 195
	local title = label( -- 197
		layer, -- 197
		FONT_B, -- 197
		88, -- 197
		won and C_INK or F.accent, -- 197
		82, -- 197
		344, -- 197
		0, -- 197
		6 -- 197
	) -- 197
	title.text = won and "到了城楼" or F.title -- 198
	local boxDn = DrawNode() -- 201
	boxDn:addTo(layer) -- 202
	local fxStamp = label( -- 203
		layer, -- 203
		FONT_B, -- 203
		34, -- 203
		C_VERM, -- 203
		0, -- 203
		0, -- 203
		0.5, -- 203
		1 -- 203
	) -- 203
	fxStamp.text = F.stamp -- 204
	fxStamp.angle = -6 -- 205
	local rule = block( -- 207
		layer, -- 207
		112, -- 207
		358, -- 207
		1, -- 207
		6, -- 207
		C_VERM -- 207
	) -- 207
	local l1 = label( -- 209
		layer, -- 209
		FONT_B, -- 209
		22, -- 209
		Color(36, 73, 70, 224), -- 209
		106, -- 209
		424, -- 209
		0, -- 209
		1.2 -- 209
	) -- 209
	l1.text = won and "十二座台，一路亮到了城楼。" or F.l1 -- 210
	local l2 = label( -- 211
		layer, -- 211
		FONT_B, -- 211
		22, -- 211
		Color(36, 73, 70, 224), -- 211
		106, -- 211
		462, -- 211
		0, -- 211
		1.2 -- 211
	) -- 211
	l2.text = won and "身后还亮着的，就是这一次的烽数。" or F.l2 -- 212
	local sep = block( -- 214
		layer, -- 214
		112, -- 214
		482, -- 214
		1, -- 214
		2, -- 214
		Color(36, 73, 70, 110) -- 214
	) -- 214
	local rowsK = won and ({"用时", "点过", "最险"}) or ({"跑到", "点过", "用时", "火把"}) -- 216
	local rowsV = won and ({ -- 217
		__TS__NumberToFixed(res.secs, 1) .. " 秒", -- 218
		tostring(res.fires) .. " / 12 座", -- 218
		tostring(math.floor(res.minTorch * 100 + 0.5)) .. " %" -- 218
	}) or ({ -- 218
		("第 " .. tostring(res.passed)) .. " 座", -- 219
		tostring(res.fires) .. " 座", -- 219
		__TS__NumberToFixed(res.secs, 1) .. " 秒", -- 219
		tostring(math.floor(res.torch * 100 + 0.5)) .. " %" -- 219
	}) -- 219
	local statK = {} -- 220
	local statV = {} -- 221
	do -- 221
		local i = 0 -- 222
		while i < #rowsK do -- 222
			statK[#statK + 1] = label( -- 223
				layer, -- 223
				FONT_R, -- 223
				15, -- 223
				Color(36, 73, 70, 150), -- 223
				112, -- 223
				530 + i * 26, -- 223
				0, -- 223
				1.2 -- 223
			) -- 223
			statV[#statV + 1] = label( -- 224
				layer, -- 224
				FONT_B, -- 224
				16, -- 224
				C_INK, -- 224
				300, -- 224
				530 + i * 26, -- 224
				1, -- 224
				0.8 -- 224
			) -- 224
			statK[i + 1].text = rowsK[i + 1] -- 225
			statV[i + 1].text = rowsV[i + 1] -- 226
			i = i + 1 -- 222
		end -- 222
	end -- 222
	local tip = label( -- 229
		layer, -- 229
		FONT_B, -- 229
		17, -- 229
		Color(36, 73, 70, 205), -- 229
		112, -- 229
		646, -- 229
		0, -- 229
		1.2 -- 229
	) -- 229
	tip.text = won and "城头有火，城里就知道。" or F.tip -- 230
	local grade = label( -- 232
		layer, -- 232
		FONT_B, -- 232
		26, -- 232
		C_VERM, -- 232
		560, -- 232
		220, -- 232
		0.5, -- 232
		0 -- 232
	) -- 232
	grade.text = not won and "丙" or (res.fires >= 9 and "甲" or (res.fires >= 8 and "乙" or "丙")) -- 233
	local gradeSub = label( -- 234
		layer, -- 234
		FONT_R, -- 234
		10, -- 234
		Color(36, 73, 70, 115), -- 234
		560, -- 234
		264, -- 234
		0.5, -- 234
		2 -- 234
	) -- 234
	gradeSub.text = "今夜评级" -- 235
	local BW1 = won and 200 or 260 -- 238
	local BW2 = 260 -- 238
	local b1Shadow = block( -- 239
		layer, -- 239
		112 + 9, -- 239
		660 + 9, -- 239
		BW1, -- 239
		60, -- 239
		C_DEEP, -- 239
		0.85 -- 239
	) -- 239
	local b1Paper = block( -- 240
		layer, -- 240
		112, -- 240
		660, -- 240
		BW1, -- 240
		60, -- 240
		C_PAPER2 -- 240
	) -- 240
	local b1Edge = { -- 241
		block( -- 242
			layer, -- 242
			112, -- 242
			660, -- 242
			BW1, -- 242
			3, -- 242
			C_DEEP -- 242
		), -- 242
		block( -- 242
			layer, -- 242
			112, -- 242
			717, -- 242
			BW1, -- 242
			3, -- 242
			C_DEEP -- 242
		), -- 242
		block( -- 243
			layer, -- 243
			112, -- 243
			660, -- 243
			3, -- 243
			60, -- 243
			C_DEEP -- 243
		), -- 243
		block( -- 243
			layer, -- 243
			112 + BW1 - 3, -- 243
			660, -- 243
			3, -- 243
			60, -- 243
			C_DEEP -- 243
		) -- 243
	} -- 243
	local b1Txt = label( -- 245
		layer, -- 245
		FONT_B, -- 245
		20, -- 245
		C_DEEP, -- 245
		112 + BW1 / 2, -- 245
		694, -- 245
		0.5, -- 245
		2 -- 245
	) -- 245
	b1Txt.text = won and "好" or "再来一次" -- 246
	local b2Shadow = block( -- 248
		layer, -- 248
		340 + 9, -- 248
		660 + 9, -- 248
		BW2, -- 248
		60, -- 248
		C_DEEP, -- 248
		0.85 -- 248
	) -- 248
	local b2Paper = block( -- 249
		layer, -- 249
		340, -- 249
		660, -- 249
		BW2, -- 249
		60, -- 249
		C_PAPER2 -- 249
	) -- 249
	local b2Edge = { -- 250
		block( -- 251
			layer, -- 251
			340, -- 251
			660, -- 251
			BW2, -- 251
			3, -- 251
			C_DEEP -- 251
		), -- 251
		block( -- 251
			layer, -- 251
			340, -- 251
			717, -- 251
			BW2, -- 251
			3, -- 251
			C_DEEP -- 251
		), -- 251
		block( -- 252
			layer, -- 252
			340, -- 252
			660, -- 252
			3, -- 252
			60, -- 252
			C_DEEP -- 252
		), -- 252
		block( -- 252
			layer, -- 252
			340 + BW2 - 3, -- 252
			660, -- 252
			3, -- 252
			60, -- 252
			C_DEEP -- 252
		) -- 252
	} -- 252
	local b2Txt = label( -- 254
		layer, -- 254
		FONT_B, -- 254
		20, -- 254
		C_DEEP, -- 254
		340 + BW2 / 2, -- 254
		694, -- 254
		0.5, -- 254
		2 -- 254
	) -- 254
	b2Txt.text = "再跑一次" -- 255
	if not won then -- 255
		b2Shadow.visible = false -- 256
		b2Paper.visible = false -- 256
		for ____, e in ipairs(b2Edge) do -- 256
			e.visible = false -- 256
		end -- 256
		b2Txt.visible = false -- 256
	end -- 256
	local foot = label( -- 258
		layer, -- 258
		FONT_R, -- 258
		12, -- 258
		Color(36, 73, 70, 105), -- 258
		112, -- 258
		764, -- 258
		0, -- 258
		1.2 -- 258
	) -- 258
	foot.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 259
	local time = 0 -- 262
	local hov1 = 0 -- 263
	local hov2 = 0 -- 263
	local prs1 = 0 -- 263
	local prs2 = 0 -- 263
	local hovered = 0 -- 263
	local pressT = -1 -- 263
	local pressedBtn = 0 -- 264
	local function at(t0, dur) -- 265
		local v = (time - t0) / dur -- 266
		return v <= 0 and 0 or (v >= 1 and 1 or v * v * (3 - 2 * v)) -- 267
	end -- 265
	local function tick(dt) -- 270
		time = time + dt -- 271
		local aSeal = at(0.3, 0.28) -- 273
		local ks = 1 + 0.9 * (1 - aSeal) -- 274
		sealBox.opacity = aSeal -- 275
		sealBox.size = Size(38 * ks, 38 * ks) -- 276
		sealBox.anchor = Vec2(0, 1) -- 277
		sealBox.position = Vec2( -- 278
			131 - 19 * ks, -- 278
			Y(215 - 19 * ks) -- 278
		) -- 278
		do -- 278
			local i = 0 -- 279
			while i < 4 do -- 279
				sealEdge[i + 1].opacity = aSeal * 0.9 -- 279
				i = i + 1 -- 279
			end -- 279
		end -- 279
		sealTxt.opacity = aSeal -- 280
		sealSub.opacity = aSeal * 0.55 -- 281
		local aTitle = at(0.44, 0.55) -- 283
		title.opacity = aTitle -- 284
		title.position = Vec2( -- 285
			82 + (1 - aTitle) * 44, -- 285
			Y(330) + 88 -- 285
		) -- 285
		boxDn:clear() -- 287
		local st = time - 0.62 -- 288
		if not won and st > 0 then -- 288
			local bx = 106 + 372 + 46 -- 290
			local ao = math.min(1, st * 4) -- 291
			fxStamp.visible = true -- 292
			fxStamp.position = Vec2( -- 293
				bx - 26, -- 293
				Y(338) -- 293
			) -- 293
			fxStamp.opacity = ao -- 294
		else -- 294
			fxStamp.visible = false -- 296
		end -- 296
		local aRule = at(0.72, 0.42) -- 299
		rule.size = Size( -- 300
			math.max(1, 128 * aRule), -- 300
			4 -- 300
		) -- 300
		rule.anchor = Vec2(0, 1) -- 301
		rule.position = Vec2( -- 302
			112, -- 302
			Y(358) -- 302
		) -- 302
		rule.opacity = aRule > 0 and 1 or 0 -- 303
		local a1 = at(0.84, 0.5) -- 305
		l1.opacity = a1 -- 306
		l1.position = Vec2( -- 307
			106, -- 307
			Y(402 + (1 - a1) * 12) + 22 -- 307
		) -- 307
		local a2 = at(0.98, 0.5) -- 308
		l2.opacity = a2 -- 309
		l2.position = Vec2( -- 310
			106, -- 310
			Y(440 + (1 - a2) * 12) + 22 -- 310
		) -- 310
		local aSep = at(1.08, 0.42) -- 312
		sep.size = Size( -- 313
			math.max(1, 448 * aSep), -- 313
			2 -- 313
		) -- 313
		sep.anchor = Vec2(0, 1) -- 314
		sep.position = Vec2( -- 315
			112, -- 315
			Y(482) -- 315
		) -- 315
		sep.opacity = aSep > 0 and 1 or 0 -- 316
		do -- 316
			local i = 0 -- 318
			while i < #statK do -- 318
				local a = at(1.08 + i * 0.1, 0.42) -- 319
				statK[i + 1].opacity = a -- 320
				statV[i + 1].opacity = a -- 321
				statK[i + 1].position = Vec2( -- 322
					112, -- 322
					Y(516 + i * 26 + (1 - a) * 8) + 15 -- 322
				) -- 322
				statV[i + 1].position = Vec2( -- 323
					300, -- 323
					Y(516 + i * 26 + (1 - a) * 8) + 16 -- 323
				) -- 323
				i = i + 1 -- 318
			end -- 318
		end -- 318
		tip.opacity = at(1.3, 0.5) -- 326
		local aG = at(1.46, 0.26) -- 328
		grade.opacity = aG -- 329
		if aG > 0 then -- 329
			boxDn:drawSegment( -- 331
				Vec2( -- 331
					538, -- 331
					Y(190) -- 331
				), -- 331
				Vec2( -- 331
					582, -- 331
					Y(190) -- 331
				), -- 331
				1.3, -- 331
				Color( -- 331
					163, -- 331
					59, -- 331
					42, -- 331
					math.floor(aG * 235 + 0.5) -- 331
				) -- 331
			) -- 331
			boxDn:drawSegment( -- 332
				Vec2( -- 332
					538, -- 332
					Y(234) -- 332
				), -- 332
				Vec2( -- 332
					582, -- 332
					Y(234) -- 332
				), -- 332
				1.3, -- 332
				Color( -- 332
					163, -- 332
					59, -- 332
					42, -- 332
					math.floor(aG * 235 + 0.5) -- 332
				) -- 332
			) -- 332
			boxDn:drawSegment( -- 333
				Vec2( -- 333
					538, -- 333
					Y(190) -- 333
				), -- 333
				Vec2( -- 333
					538, -- 333
					Y(234) -- 333
				), -- 333
				1.3, -- 333
				Color( -- 333
					163, -- 333
					59, -- 333
					42, -- 333
					math.floor(aG * 235 + 0.5) -- 333
				) -- 333
			) -- 333
			boxDn:drawSegment( -- 334
				Vec2( -- 334
					582, -- 334
					Y(190) -- 334
				), -- 334
				Vec2( -- 334
					582, -- 334
					Y(234) -- 334
				), -- 334
				1.3, -- 334
				Color( -- 334
					163, -- 334
					59, -- 334
					42, -- 334
					math.floor(aG * 235 + 0.5) -- 334
				) -- 334
			) -- 334
		end -- 334
		gradeSub.opacity = at(1.52, 0.4) -- 336
		local aBtn = at(1.72, 0.5) -- 339
		hov1 = math.max( -- 340
			0, -- 340
			math.min(1, hov1 + (hovered == 1 and dt / 0.14 or -dt / 0.14)) -- 340
		) -- 340
		hov2 = math.max( -- 341
			0, -- 341
			math.min(1, hov2 + (hovered == 2 and dt / 0.14 or -dt / 0.14)) -- 341
		) -- 341
		prs1 = math.max( -- 342
			0, -- 342
			math.min(1, prs1 + (pressT >= 0 and hovered == 1 and dt / 0.08 or -dt / 0.08)) -- 342
		) -- 342
		prs2 = math.max( -- 343
			0, -- 343
			math.min(1, prs2 + (pressT >= 0 and hovered == 2 and dt / 0.08 or -dt / 0.08)) -- 343
		) -- 343
		local he1 = hov1 * hov1 * (3 - 2 * hov1) -- 344
		local he2 = hov2 * hov2 * (3 - 2 * hov2) -- 345
		local off1 = 3 * he1 + 2 * prs1 -- 346
		local off2 = 3 * he2 + 2 * prs2 -- 347
		b1Paper.position = Vec2( -- 349
			112 + off1, -- 349
			Y(660 + off1) -- 349
		) -- 349
		b1Edge[1].position = Vec2( -- 350
			112 + off1, -- 350
			Y(660 + off1) -- 350
		) -- 350
		b1Edge[2].position = Vec2( -- 351
			112 + off1, -- 351
			Y(717 + off1) -- 351
		) -- 351
		b1Edge[3].position = Vec2( -- 352
			112 + off1, -- 352
			Y(660 + off1) -- 352
		) -- 352
		b1Edge[4].position = Vec2( -- 353
			112 + BW1 - 3 + off1, -- 353
			Y(660 + off1) -- 353
		) -- 353
		b1Txt.position = Vec2( -- 354
			112 + BW1 / 2 + off1, -- 354
			Y(694 + off1) + 20 -- 354
		) -- 354
		b1Paper.color = mixCol( -- 355
			C_PAPER2, -- 355
			Color(214, 202, 172, 255), -- 355
			he1 * 0.55 + prs1 * 0.35 -- 355
		) -- 355
		b1Shadow.opacity = aBtn * 0.85 -- 356
		b1Paper.opacity = aBtn -- 357
		for ____, e in ipairs(b1Edge) do -- 358
			e.opacity = aBtn -- 358
		end -- 358
		b1Txt.opacity = aBtn -- 359
		b2Shadow.visible = won -- 361
		b2Paper.visible = won -- 362
		b2Txt.visible = won -- 363
		for ____, e in ipairs(b2Edge) do -- 364
			e.visible = won -- 364
		end -- 364
		if won then -- 364
			b2Paper.position = Vec2( -- 366
				340 + off2, -- 366
				Y(660 + off2) -- 366
			) -- 366
			b2Edge[1].position = Vec2( -- 367
				340 + off2, -- 367
				Y(660 + off2) -- 367
			) -- 367
			b2Edge[2].position = Vec2( -- 368
				340 + off2, -- 368
				Y(717 + off2) -- 368
			) -- 368
			b2Edge[3].position = Vec2( -- 369
				340 + off2, -- 369
				Y(660 + off2) -- 369
			) -- 369
			b2Edge[4].position = Vec2( -- 370
				340 + BW2 - 3 + off2, -- 370
				Y(660 + off2) -- 370
			) -- 370
			b2Txt.position = Vec2( -- 371
				340 + BW2 / 2 + off2, -- 371
				Y(694 + off2) + 20 -- 371
			) -- 371
			b2Paper.color = mixCol( -- 372
				C_PAPER2, -- 372
				Color(214, 202, 172, 255), -- 372
				he2 * 0.55 + prs2 * 0.35 -- 372
			) -- 372
			b2Shadow.opacity = aBtn * 0.85 -- 374
			b2Paper.opacity = aBtn -- 375
			b2Txt.opacity = aBtn -- 376
			for ____, e in ipairs(b2Edge) do -- 377
				e.opacity = aBtn -- 377
			end -- 377
		end -- 377
		face.opacity = at(0.18, 0.72) -- 380
		face.position = Vec2( -- 381
			856, -- 381
			Y(348 + (1 - at(0.18, 0.72)) * 30) -- 381
		) -- 381
		foot.opacity = at(1.95, 0.6) -- 382
		if pressT >= 0 then -- 382
			pressT = pressT - dt -- 385
			if pressT <= 0 then -- 385
				pressT = -999 -- 387
				local goNext = pressedBtn == 1 and won -- 389
				close(function() -- 390
					if goNext then -- 390
						opts.onNext() -- 390
					else -- 390
						opts.onRetry() -- 390
					end -- 390
				end) -- 390
			end -- 390
		end -- 390
		return false -- 393
	end -- 270
	root:schedule(tick) -- 395
	tick(0) -- 398
	local function inRect(x, y, rx, ry, rw, rh) -- 401
		return x > rx - 8 and x < rx + rw + 8 and y > ry - 8 and y < ry + rh + 8 -- 402
	end -- 401
	frame.input:onMouseMove(function(touch) -- 403
		local x = touch.location.x -- 404
		local y = H - touch.location.y -- 404
		if inRect( -- 404
			x, -- 405
			y, -- 405
			112, -- 405
			660, -- 405
			BW1, -- 405
			60 -- 405
		) then -- 405
			hovered = 1 -- 405
			return -- 405
		end -- 405
		if won and inRect( -- 405
			x, -- 406
			y, -- 406
			340, -- 406
			660, -- 406
			BW2, -- 406
			60 -- 406
		) then -- 406
			hovered = 2 -- 406
			return -- 406
		end -- 406
		hovered = 0 -- 407
	end) -- 403
	frame.input:onTapBegan(function(touch) -- 409
		if pressT >= 0 then -- 409
			return -- 410
		end -- 410
		local x = touch.location.x -- 411
		local y = H - touch.location.y -- 411
		if inRect( -- 411
			x, -- 412
			y, -- 412
			112, -- 412
			660, -- 412
			BW1, -- 412
			60 -- 412
		) then -- 412
			pressT = 0.1 -- 412
			hovered = 1 -- 412
			pressedBtn = 1 -- 412
			return -- 412
		end -- 412
		if won and inRect( -- 412
			x, -- 413
			y, -- 413
			340, -- 413
			660, -- 413
			BW2, -- 413
			60 -- 413
		) then -- 413
			pressT = 0.1 -- 413
			hovered = 2 -- 413
			pressedBtn = 2 -- 413
		end -- 413
	end) -- 409
	frame.input:onTapEnded(function() -- 415
		hovered = 0 -- 415
	end) -- 415
	close = function(fn) -- 416
		root:unschedule() -- 417
		frame:destroy() -- 418
		fn() -- 419
	end -- 416
	root:onKeyDown(function(key) -- 421
		if key == "Space" or key == "Return" then -- 421
			if pressT < 0 then -- 421
				pressT = 0.1 -- 423
				hovered = 0 -- 423
			end -- 423
			return true -- 424
		end -- 424
		return false -- 426
	end) -- 421
	print("[Level4Result] " .. (won and "通关" or "失败")) -- 429
end -- 65
return ____exports -- 65