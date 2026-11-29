-- [ts]: Level4Start.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 9
local Color = ____Dora.Color -- 9
local DrawNode = ____Dora.DrawNode -- 9
local Label = ____Dora.Label -- 9
local Rect = ____Dora.Rect -- 9
local Size = ____Dora.Size -- 9
local Sprite = ____Dora.Sprite -- 9
local Vec2 = ____Dora.Vec2 -- 9
local ____SceneFrame = require("Script.SceneFrame") -- 10
local H = ____SceneFrame.H -- 10
local createSceneFrame = ____SceneFrame.createSceneFrame -- 10
local W = 1280 -- 12
local S = "Image/StartUI/" -- 13
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 14
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 15
local C_PAPER = Color(237, 227, 200, 255) -- 17
local C_PAPER2 = Color(243, 234, 211, 255) -- 18
local C_SANDL = Color(227, 218, 186, 255) -- 19
local C_SEAM = Color(168, 159, 127, 255) -- 20
local C_INK = Color(36, 73, 70, 255) -- 21
local C_DEEP = Color(23, 51, 48, 255) -- 22
local C_VERM = Color(163, 59, 42, 255) -- 23
local PX = 112 -- 26
local PY = 86 -- 26
local PW = 1056 -- 26
local PH = 514 -- 26
local ART_H = math.floor(PW * 330 / 1040 + 0.5) -- 27
local ROAD_Y = PY + ART_H -- 28
local BX = 112 -- 31
local BY = 640 -- 31
local BW = 240 -- 31
local BH = 60 -- 31
local function clamp01(v) -- 33
	return v < 0 and 0 or (v > 1 and 1 or v) -- 33
end -- 33
local function ease(v) -- 34
	local t = clamp01(v) -- 34
	return t * t * (3 - 2 * t) -- 34
end -- 34
local function rgb(c, a) -- 35
	return Color( -- 35
		c.r, -- 35
		c.g, -- 35
		c.b, -- 35
		math.floor(clamp01(a) * 255 + 0.5) -- 35
	) -- 35
end -- 35
local function Y(v) -- 36
	return H - v -- 36
end -- 36
function ____exports.startLevel4Start(opts) -- 44
	local frame = createSceneFrame(0.18) -- 45
	local root = frame.inner -- 46
	local function block(p, x, y, w, h, c, a) -- 49
		if a == nil then -- 49
			a = 1 -- 49
		end -- 49
		local s = Sprite(S .. "white.png") -- 50
		s.size = Size( -- 51
			math.abs(w), -- 51
			math.abs(h) -- 51
		) -- 51
		s.anchor = Vec2(0, 1) -- 52
		s.color = c -- 53
		s.opacity = a -- 54
		s.position = Vec2( -- 55
			x, -- 55
			Y(y) -- 55
		) -- 55
		s:addTo(p) -- 56
		return s -- 57
	end -- 49
	local function label(p, font, size, c, x, y, ax, ls) -- 59
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 60
		lb.color = c -- 61
		lb.anchor = Vec2(ax, 1) -- 62
		lb.scaleX = 0.71 -- 63
		lb.scaleY = 0.71 -- 63
		lb.position = Vec2( -- 64
			x, -- 64
			Y(y) + size -- 64
		) -- 64
		if ls > 0 then -- 64
			lb.spacing = math.floor(ls * 2 + 0.5) -- 65
		end -- 65
		lb:addTo(p) -- 66
		return lb -- 67
	end -- 59
	local function img(p, f, x, y, w, h) -- 69
		local s = Sprite(f) -- 70
		s.size = Size(w, h) -- 71
		s.anchor = Vec2(0, 1) -- 72
		s.position = Vec2( -- 73
			x, -- 73
			Y(y) -- 73
		) -- 73
		s:addTo(p) -- 74
		return s -- 75
	end -- 69
	img( -- 79
		root, -- 79
		S .. "lv2_paper.png", -- 79
		0, -- 79
		0, -- 79
		W, -- 79
		H + 4 -- 79
	) -- 79
	img( -- 82
		root, -- 82
		S .. "lv4_scene.png", -- 82
		PX, -- 82
		PY, -- 82
		PW, -- 82
		ART_H -- 82
	) -- 82
	block( -- 83
		root, -- 83
		PX, -- 83
		ROAD_Y, -- 83
		PW, -- 83
		PY + PH - ROAD_Y, -- 83
		C_SANDL -- 83
	) -- 83
	do -- 83
		local y = ROAD_Y + 30 -- 84
		while y < PY + PH do -- 84
			block( -- 85
				root, -- 85
				PX, -- 85
				y, -- 85
				PW, -- 85
				1.4, -- 85
				C_SEAM, -- 85
				0.45 -- 85
			) -- 85
			y = y + 30 -- 84
		end -- 84
	end -- 84
	block( -- 87
		root, -- 87
		PX, -- 87
		ROAD_Y, -- 87
		PW, -- 87
		4, -- 87
		C_INK, -- 87
		0.92 -- 87
	) -- 87
	do -- 87
		local wash = DrawNode() -- 92
		wash:addTo(root) -- 93
		local X1 = 940 -- 94
		local N = 36 -- 94
		do -- 94
			local i = 0 -- 95
			while i < N do -- 95
				local k = i / (N - 1) -- 96
				local a = 0.96 * (1 - k * k * k) -- 97
				local x0 = X1 * i / N -- 98
				wash:drawRect( -- 99
					Rect(x0, 0, X1 / N + 1, H), -- 99
					rgb(C_PAPER, a) -- 99
				) -- 99
				i = i + 1 -- 95
			end -- 95
		end -- 95
	end -- 95
	local inkDn = DrawNode() -- 104
	inkDn:addTo(root) -- 105
	local function drawIntroShapes() -- 106
		do -- 106
			local i = 0 -- 108
			while i < 40 do -- 108
				local ang = i / 40 * math.pi * 2 + 0.31 -- 109
				local j = i * 37 % 11 / 11 -- 110
				local r0 = 210 * (0.86 + 0.3 * j) -- 111
				local r1 = 360 * (0.72 + 0.46 * j) -- 112
				inkDn:drawSegment( -- 113
					Vec2( -- 114
						250 + math.cos(ang) * r0, -- 114
						Y(330 + math.sin(ang) * r0) -- 114
					), -- 114
					Vec2( -- 115
						250 + math.cos(ang) * r1, -- 115
						Y(330 + math.sin(ang) * r1) -- 115
					), -- 115
					1.6, -- 116
					rgb(C_INK, 0.1) -- 116
				) -- 116
				i = i + 1 -- 108
			end -- 108
		end -- 108
		inkDn:drawRect( -- 119
			Rect( -- 119
				112, -- 119
				Y(196 + 38), -- 119
				38, -- 119
				38 -- 119
			), -- 119
			C_VERM -- 119
		) -- 119
		inkDn:drawRect( -- 120
			Rect( -- 120
				112, -- 120
				Y(196 + 3), -- 120
				38, -- 120
				3 -- 120
			), -- 120
			rgb(C_DEEP, 0.9) -- 120
		) -- 120
		inkDn:drawRect( -- 121
			Rect( -- 121
				112, -- 121
				Y(231 + 3), -- 121
				38, -- 121
				3 -- 121
			), -- 121
			rgb(C_DEEP, 0.9) -- 121
		) -- 121
		inkDn:drawRect( -- 122
			Rect( -- 122
				112, -- 122
				Y(196 + 38), -- 122
				3, -- 122
				38 -- 122
			), -- 122
			rgb(C_DEEP, 0.9) -- 122
		) -- 122
		inkDn:drawRect( -- 123
			Rect( -- 123
				147, -- 123
				Y(196 + 38), -- 123
				3, -- 123
				38 -- 123
			), -- 123
			rgb(C_DEEP, 0.9) -- 123
		) -- 123
	end -- 106
	drawIntroShapes() -- 125
	local sealTxt = label( -- 128
		root, -- 128
		FONT_B, -- 128
		21, -- 128
		C_PAPER2, -- 128
		131, -- 128
		224, -- 128
		0.5, -- 128
		0 -- 128
	) -- 128
	sealTxt.text = "肆" -- 129
	local sealSub = label( -- 130
		root, -- 130
		FONT_B, -- 130
		14, -- 130
		rgb(C_INK, 0.55), -- 130
		162, -- 130
		225, -- 130
		0, -- 130
		4 -- 130
	) -- 130
	sealSub.text = "关 前" -- 131
	local WZ_W = 268 -- 134
	local WZ_H = math.floor(WZ_W * 900 / 655 + 0.5) -- 134
	local WZ_X = 918 -- 134
	local WZ_BOT = 706 -- 134
	local shadowDn = DrawNode() -- 135
	shadowDn:addTo(root) -- 136
	local wz = img( -- 137
		root, -- 137
		S .. "face_wave.png", -- 137
		WZ_X, -- 137
		WZ_BOT - WZ_H, -- 137
		WZ_W, -- 137
		WZ_H -- 137
	) -- 137
	wz.opacity = 0 -- 138
	local titleBase = 96 -- 142
	local titleWant = 82 -- 142
	local titleScale = 0.71 -- 146
	local title = Label(((FONT_B .. ";") .. tostring(math.floor(titleBase * 2 + 0.5))) .. ";true") -- 147
	title.color = C_INK -- 148
	title.anchor = Vec2(0, 1) -- 149
	title.scaleX = titleScale -- 150
	title.scaleY = titleScale -- 151
	title.spacing = math.floor(12 * 2 + 0.5) -- 152
	title.position = Vec2( -- 153
		72, -- 153
		Y(320) + titleWant -- 153
	) -- 153
	title.text = "敌 台" -- 154
	title.opacity = 0 -- 155
	title:addTo(root) -- 156
	local rule = block( -- 158
		root, -- 158
		112, -- 158
		366, -- 158
		1, -- 158
		4, -- 158
		C_VERM -- 158
	) -- 158
	local line1 = label( -- 160
		root, -- 160
		FONT_B, -- 160
		22, -- 160
		rgb(C_INK, 0.86), -- 160
		112, -- 160
		434, -- 160
		0, -- 160
		1.4 -- 160
	) -- 160
	line1.text = "城墙上凸出来那十二座，是传消息的。" -- 161
	line1.opacity = 0 -- 162
	local line2 = label( -- 163
		root, -- 163
		FONT_B, -- 163
		22, -- 163
		rgb(C_INK, 0.86), -- 163
		112, -- 163
		474, -- 163
		0, -- 163
		1.4 -- 163
	) -- 163
	line2.text = "白天烧烟，夜里举火，一座接一座。" -- 164
	line2.opacity = 0 -- 165
	local sep = block( -- 167
		root, -- 167
		112, -- 167
		516, -- 167
		1, -- 167
		2, -- 167
		rgb(C_INK, 0.32) -- 167
	) -- 167
	local hint1 = label( -- 169
		root, -- 169
		FONT_B, -- 169
		14, -- 169
		rgb(C_INK, 0.64), -- 169
		112, -- 169
		558, -- 169
		0, -- 169
		0.8 -- 169
	) -- 169
	hint1.text = "空格 / 点击　起跳。按住不放，跳得更高、在空中更久。" -- 170
	hint1.opacity = 0 -- 171
	local hint2 = label( -- 172
		root, -- 172
		FONT_R, -- 172
		14, -- 172
		rgb(C_INK, 0.64), -- 172
		112, -- 172
		586, -- 172
		0, -- 172
		0.5 -- 172
	) -- 172
	hint2.text = "小石点一下；大石要按住。高箭从头顶过，站着别动。" -- 173
	hint2.opacity = 0 -- 174
	local foot = label( -- 176
		root, -- 176
		FONT_R, -- 176
		11, -- 176
		rgb(C_INK, 0.4), -- 176
		112, -- 176
		764, -- 176
		0, -- 176
		1.2 -- 176
	) -- 176
	foot.text = "永昌堡 · 嘉靖四十年 · 五月" -- 177
	foot.opacity = 0 -- 178
	local btnShadow = block( -- 181
		root, -- 181
		BX + 8, -- 181
		BY + 8, -- 181
		BW, -- 181
		BH, -- 181
		rgb(C_DEEP, 0.9), -- 181
		0 -- 181
	) -- 181
	local btnPaper = block( -- 182
		root, -- 182
		BX, -- 182
		BY, -- 182
		BW, -- 182
		BH, -- 182
		C_PAPER2, -- 182
		0 -- 182
	) -- 182
	local btnFace = block( -- 183
		root, -- 183
		BX + 3, -- 183
		BY + 3, -- 183
		BW - 6, -- 183
		BH - 6, -- 183
		rgb(C_VERM, 0.5), -- 183
		0 -- 183
	) -- 183
	local btnEdge = { -- 184
		block( -- 185
			root, -- 185
			BX, -- 185
			BY, -- 185
			BW, -- 185
			3, -- 185
			rgb(C_INK, 0.95), -- 185
			0 -- 185
		), -- 185
		block( -- 186
			root, -- 186
			BX, -- 186
			BY + BH - 3, -- 186
			BW, -- 186
			3, -- 186
			rgb(C_INK, 0.95), -- 186
			0 -- 186
		), -- 186
		block( -- 187
			root, -- 187
			BX, -- 187
			BY, -- 187
			3, -- 187
			BH, -- 187
			rgb(C_INK, 0.95), -- 187
			0 -- 187
		), -- 187
		block( -- 188
			root, -- 188
			BX + BW - 3, -- 188
			BY, -- 188
			3, -- 188
			BH, -- 188
			rgb(C_INK, 0.95), -- 188
			0 -- 188
		) -- 188
	} -- 188
	local btnTxt = label( -- 190
		root, -- 190
		FONT_B, -- 190
		21, -- 190
		C_INK, -- 190
		BX + BW / 2, -- 190
		BY + 38, -- 190
		0.5, -- 190
		10 -- 190
	) -- 190
	btnTxt.text = "开 始" -- 191
	btnTxt.opacity = 0 -- 192
	local btnHint = label( -- 193
		root, -- 193
		FONT_R, -- 193
		13, -- 193
		rgb(C_INK, 0.52), -- 193
		BX + BW + 26, -- 193
		BY + 37, -- 193
		0, -- 193
		1.6 -- 193
	) -- 193
	btnHint.text = "点任意处 / 空格" -- 194
	btnHint.opacity = 0 -- 195
	local parts = { -- 198
		{n = btnPaper, x = BX, y = H - BY}, -- 199
		{n = btnFace, x = BX + 3, y = H - (BY + 3)}, -- 200
		{n = btnEdge[1], x = BX, y = H - BY}, -- 201
		{n = btnEdge[2], x = BX, y = H - (BY + BH - 3)}, -- 202
		{n = btnEdge[3], x = BX, y = H - BY}, -- 203
		{n = btnEdge[4], x = BX + BW - 3, y = H - BY}, -- 204
		{n = btnTxt, x = BX + BW / 2, y = H - (BY + 38) + 21} -- 205
	} -- 205
	local time = 0 -- 209
	local hov = 0 -- 210
	local prs = 0 -- 210
	local hovered = false -- 210
	local pressT = -1 -- 210
	local done = false -- 210
	local function tick(dt) -- 211
		time = time + dt -- 212
		local function at(t0, dur) -- 213
			return ease((time - t0) / dur) -- 213
		end -- 213
		local aL = at(0.1, 0.75) -- 216
		inkDn.opacity = aL -- 217
		local aWz = at(0.16, 0.72) -- 220
		wz.opacity = 0.98 * aWz -- 221
		wz.position = Vec2( -- 222
			WZ_X + (1 - aWz) * 48, -- 222
			Y(WZ_BOT - WZ_H + math.sin(time * 1.45) * 2.2) -- 222
		) -- 222
		shadowDn:clear() -- 223
		if aWz > 0 then -- 223
			shadowDn:drawEllipse( -- 225
				Vec2( -- 225
					1060 + (1 - aWz) * 48, -- 225
					Y(712) -- 225
				), -- 225
				96, -- 225
				13, -- 225
				rgb(C_INK, 0.16 * aWz) -- 225
			) -- 225
		end -- 225
		local aSeal = at(0.34, 0.28) -- 229
		local k = 1 + 0.5 * (1 - aSeal) -- 230
		local sw = 38 * k -- 231
		local sh = 38 * k -- 231
		sealTxt.opacity = aSeal -- 232
		sealTxt.scaleX = 0.5 * k -- 233
		sealTxt.scaleY = 0.5 * k -- 234
		sealSub.opacity = aSeal * 0.55 -- 235
		local aTitle = at(0.46, 0.55) -- 238
		title.opacity = aTitle -- 239
		title.position = Vec2( -- 240
			72 + (1 - aTitle) * 44, -- 240
			Y(320) + 82 -- 240
		) -- 240
		local aRule = at(0.74, 0.42) -- 243
		rule.size = Size( -- 244
			math.max(1, 128 * aRule), -- 244
			4 -- 244
		) -- 244
		rule.anchor = Vec2(0, 1) -- 245
		rule.position = Vec2( -- 246
			112, -- 246
			Y(366) -- 246
		) -- 246
		rule.opacity = aRule > 0 and 1 or 0 -- 247
		local l1 = at(0.88, 0.5) -- 250
		line1.opacity = l1 -- 251
		line1.position = Vec2( -- 252
			112, -- 252
			Y(434 + (1 - l1) * 12) + 22 -- 252
		) -- 252
		local l2 = at(1.02, 0.5) -- 253
		line2.opacity = l2 -- 254
		line2.position = Vec2( -- 255
			112, -- 255
			Y(474 + (1 - l2) * 12) + 22 -- 255
		) -- 255
		local aSep = at(1.18, 0.42) -- 258
		sep.size = Size( -- 259
			math.max(1, 448 * aSep), -- 259
			2 -- 259
		) -- 259
		sep.anchor = Vec2(0, 1) -- 260
		sep.position = Vec2( -- 261
			112, -- 261
			Y(516) -- 261
		) -- 261
		sep.opacity = aSep > 0 and 1 or 0 -- 262
		local aHint = at(1.34, 0.5) -- 265
		hint1.opacity = aHint -- 266
		hint2.opacity = aHint -- 267
		local aBtn = at(1.52, 0.5) -- 270
		hov = clamp01(hov + (hovered and dt / 0.14 or -dt / 0.14)) -- 271
		prs = clamp01(prs + (pressT >= 0 and dt / 0.08 or -dt / 0.08)) -- 272
		local he = hov * hov * (3 - 2 * hov) -- 273
		local off = 3 * he + 2 * prs -- 274
		for ____, p in ipairs(parts) do -- 275
			p.n.position = Vec2(p.x + off, p.y - off) -- 275
		end -- 275
		btnShadow.opacity = aBtn * 0.9 -- 276
		btnPaper.opacity = aBtn -- 277
		btnFace.opacity = aBtn -- 278
		for ____, e in ipairs(btnEdge) do -- 279
			e.opacity = aBtn -- 279
		end -- 279
		btnTxt.color = he > 0.5 and C_PAPER2 or C_INK -- 280
		btnTxt.opacity = aBtn -- 281
		local pulse = 0.5 + 0.5 * math.sin(time * 2.3) -- 282
		local fill = (0.4 + 0.26 * pulse) * (1 - he) + 0.82 * he -- 283
		btnFace.color = C_VERM -- 284
		btnFace.opacity = aBtn * fill -- 285
		btnHint.opacity = aBtn * 0.9 -- 286
		foot.opacity = at(1.75, 0.6) -- 288
		if pressT >= 0 then -- 288
			pressT = pressT - dt -- 292
			if pressT <= 0 and not done then -- 292
				done = true -- 293
				opts.onStart() -- 293
			end -- 293
		end -- 293
		return false -- 295
	end -- 211
	root:schedule(tick) -- 297
	tick(0) -- 300
	local function inBtn(x, y) -- 303
		return x > BX - 10 and x < BX + BW + 10 and y > BY - 10 and y < BY + BH + 10 -- 304
	end -- 303
	frame.input:onMouseMove(function(touch) -- 305
		hovered = inBtn(touch.location.x, H - touch.location.y) -- 306
	end) -- 305
	frame.input:onTapBegan(function(touch) -- 308
		if pressT >= 0 then -- 308
			return -- 309
		end -- 309
		if time < 0.3 then -- 309
			return -- 310
		end -- 310
		if inBtn(touch.location.x, H - touch.location.y) then -- 310
			hovered = true -- 312
		end -- 312
		pressT = 0.1 -- 313
	end) -- 308
	frame.input:onTapEnded(function() -- 315
		hovered = false -- 315
	end) -- 315
	root:onKeyDown(function(key) -- 316
		if key == "Space" or key == "Return" then -- 316
			if time > 0.3 and pressT < 0 and not done then -- 316
				pressT = 0.1 -- 318
			end -- 318
			return true -- 319
		end -- 319
		return false -- 321
	end) -- 316
	print("[Level4Start] 开始界面") -- 324
	return {destroy = function() -- 325
		root:unschedule() -- 326
		frame:destroy() -- 326
	end} -- 326
end -- 44
return ____exports -- 44