-- [ts]: Level5Start.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 9
local Color = ____Dora.Color -- 9
local DrawNode = ____Dora.DrawNode -- 9
local Label = ____Dora.Label -- 9
local Rect = ____Dora.Rect -- 9
local Size = ____Dora.Size -- 9
local Sprite = ____Dora.Sprite -- 9
local Vec2 = ____Dora.Vec2 -- 9
local ____Bgm = require("Script.Bgm") -- 10
local stopBgm = ____Bgm.stopBgm -- 10
local ____SceneFrame = require("Script.SceneFrame") -- 11
local H = ____SceneFrame.H -- 11
local createSceneFrame = ____SceneFrame.createSceneFrame -- 11
local W = 1280 -- 13
local S = "Image/StartUI/" -- 14
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 15
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 16
local C_PAPER = Color(237, 227, 200, 255) -- 18
local C_PAPER2 = Color(243, 234, 211, 255) -- 19
local C_SANDL = Color(227, 218, 186, 255) -- 20
local C_SEAM = Color(168, 159, 127, 255) -- 21
local C_INK = Color(36, 73, 70, 255) -- 22
local C_DEEP = Color(23, 51, 48, 255) -- 23
local C_VERM = Color(163, 59, 42, 255) -- 24
local PX = 112 -- 27
local PY = 86 -- 27
local PW = 1056 -- 27
local PH = 514 -- 27
local ART_H = math.floor(PW * 330 / 1040 + 0.5) -- 28
local ROAD_Y = PY + ART_H -- 29
local BX = 112 -- 32
local BY = 640 -- 32
local BW = 240 -- 32
local BH = 60 -- 32
local function clamp01(v) -- 34
	return v < 0 and 0 or (v > 1 and 1 or v) -- 34
end -- 34
local function ease(v) -- 35
	local t = clamp01(v) -- 35
	return t * t * (3 - 2 * t) -- 35
end -- 35
local function rgb(c, a) -- 36
	return Color( -- 36
		c.r, -- 36
		c.g, -- 36
		c.b, -- 36
		math.floor(clamp01(a) * 255 + 0.5) -- 36
	) -- 36
end -- 36
local function Y(v) -- 37
	return H - v -- 37
end -- 37
function ____exports.startLevel5Start(opts) -- 45
	stopBgm() -- 46
	local frame = createSceneFrame(0.18) -- 48
	local root = frame.inner -- 49
	local function block(p, x, y, w, h, c, a) -- 52
		if a == nil then -- 52
			a = 1 -- 52
		end -- 52
		local s = Sprite(S .. "white.png") -- 53
		s.size = Size( -- 54
			math.abs(w), -- 54
			math.abs(h) -- 54
		) -- 54
		s.anchor = Vec2(0, 1) -- 55
		s.color = c -- 56
		s.opacity = a -- 57
		s.position = Vec2( -- 58
			x, -- 58
			Y(y) -- 58
		) -- 58
		s:addTo(p) -- 59
		return s -- 60
	end -- 52
	local function label(p, font, size, c, x, y, ax, ls) -- 62
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 63
		lb.color = c -- 64
		lb.anchor = Vec2(ax, 1) -- 65
		lb.scaleX = 0.71 -- 66
		lb.scaleY = 0.71 -- 66
		lb.position = Vec2( -- 67
			x, -- 67
			Y(y) + size -- 67
		) -- 67
		if ls > 0 then -- 67
			lb.spacing = math.floor(ls * 2 + 0.5) -- 68
		end -- 68
		lb:addTo(p) -- 69
		return lb -- 70
	end -- 62
	local function img(p, f, x, y, w, h) -- 72
		local s = Sprite(f) -- 73
		s.size = Size(w, h) -- 74
		s.anchor = Vec2(0, 1) -- 75
		s.position = Vec2( -- 76
			x, -- 76
			Y(y) -- 76
		) -- 76
		s:addTo(p) -- 77
		return s -- 78
	end -- 72
	img( -- 82
		root, -- 82
		S .. "lv2_paper.png", -- 82
		0, -- 82
		0, -- 82
		W, -- 82
		H + 4 -- 82
	) -- 82
	do -- 82
		local wash = DrawNode() -- 89
		wash:addTo(root) -- 90
		local X1 = 940 -- 91
		local N = 36 -- 91
		do -- 91
			local i = 0 -- 92
			while i < N do -- 92
				local k = i / (N - 1) -- 93
				local a = 0.96 * (1 - k * k * k) -- 94
				local x0 = X1 * i / N -- 95
				wash:drawRect( -- 96
					Rect(x0, 0, X1 / N + 1, H), -- 96
					rgb(C_PAPER, a) -- 96
				) -- 96
				i = i + 1 -- 92
			end -- 92
		end -- 92
	end -- 92
	local inkDn = DrawNode() -- 101
	inkDn:addTo(root) -- 102
	local function drawIntroShapes() -- 103
		do -- 103
			local i = 0 -- 105
			while i < 40 do -- 105
				local ang = i / 40 * math.pi * 2 + 0.31 -- 106
				local j = i * 37 % 11 / 11 -- 107
				local r0 = 210 * (0.86 + 0.3 * j) -- 108
				local r1 = 360 * (0.72 + 0.46 * j) -- 109
				inkDn:drawSegment( -- 110
					Vec2( -- 111
						250 + math.cos(ang) * r0, -- 111
						Y(330 + math.sin(ang) * r0) -- 111
					), -- 111
					Vec2( -- 112
						250 + math.cos(ang) * r1, -- 112
						Y(330 + math.sin(ang) * r1) -- 112
					), -- 112
					1.6, -- 113
					rgb(C_INK, 0.1) -- 113
				) -- 113
				i = i + 1 -- 105
			end -- 105
		end -- 105
		inkDn:drawRect( -- 116
			Rect( -- 116
				112, -- 116
				Y(196 + 38), -- 116
				38, -- 116
				38 -- 116
			), -- 116
			C_VERM -- 116
		) -- 116
		inkDn:drawRect( -- 117
			Rect( -- 117
				112, -- 117
				Y(196 + 3), -- 117
				38, -- 117
				3 -- 117
			), -- 117
			rgb(C_DEEP, 0.9) -- 117
		) -- 117
		inkDn:drawRect( -- 118
			Rect( -- 118
				112, -- 118
				Y(231 + 3), -- 118
				38, -- 118
				3 -- 118
			), -- 118
			rgb(C_DEEP, 0.9) -- 118
		) -- 118
		inkDn:drawRect( -- 119
			Rect( -- 119
				112, -- 119
				Y(196 + 38), -- 119
				3, -- 119
				38 -- 119
			), -- 119
			rgb(C_DEEP, 0.9) -- 119
		) -- 119
		inkDn:drawRect( -- 120
			Rect( -- 120
				147, -- 120
				Y(196 + 38), -- 120
				3, -- 120
				38 -- 120
			), -- 120
			rgb(C_DEEP, 0.9) -- 120
		) -- 120
	end -- 103
	drawIntroShapes() -- 122
	local sealTxt = label( -- 125
		root, -- 125
		FONT_B, -- 125
		21, -- 125
		C_PAPER2, -- 125
		131, -- 125
		224, -- 125
		0.5, -- 125
		0 -- 125
	) -- 125
	sealTxt.text = "伍" -- 126
	local sealSub = label( -- 127
		root, -- 127
		FONT_B, -- 127
		14, -- 127
		rgb(C_INK, 0.55), -- 127
		162, -- 127
		225, -- 127
		0, -- 127
		4 -- 127
	) -- 127
	sealSub.text = "关 前" -- 128
	local WZ_W = 268 -- 131
	local WZ_H = math.floor(WZ_W * 900 / 655 + 0.5) -- 131
	local WZ_X = 918 -- 131
	local WZ_BOT = 706 -- 131
	local shadowDn = DrawNode() -- 132
	shadowDn:addTo(root) -- 133
	local wz = img( -- 134
		root, -- 134
		S .. "face_wave.png", -- 134
		WZ_X, -- 134
		WZ_BOT - WZ_H, -- 134
		WZ_W, -- 134
		WZ_H -- 134
	) -- 134
	wz.opacity = 0 -- 135
	local titleBase = 96 -- 139
	local titleWant = 82 -- 139
	local titleScale = 0.71 -- 143
	local title = Label(((FONT_B .. ";") .. tostring(math.floor(titleBase * 2 + 0.5))) .. ";true") -- 144
	title.color = C_INK -- 145
	title.anchor = Vec2(0, 1) -- 146
	title.scaleX = titleScale -- 147
	title.scaleY = titleScale -- 148
	title.spacing = math.floor(12 * 2 + 0.5) -- 149
	title.position = Vec2( -- 150
		72, -- 150
		Y(320) + titleWant -- 150
	) -- 150
	title.text = "瓮 城" -- 151
	title.opacity = 0 -- 152
	title:addTo(root) -- 153
	local rule = block( -- 155
		root, -- 155
		112, -- 155
		366, -- 155
		1, -- 155
		4, -- 155
		C_VERM -- 155
	) -- 155
	local line1 = label( -- 157
		root, -- 157
		FONT_B, -- 157
		22, -- 157
		rgb(C_INK, 0.86), -- 157
		112, -- 157
		434, -- 157
		0, -- 157
		1.4 -- 157
	) -- 157
	line1.text = "三面墙，一面门。寇从北面下来。" -- 158
	line1.opacity = 0 -- 159
	local line2 = label( -- 160
		root, -- 160
		FONT_B, -- 160
		22, -- 160
		rgb(C_INK, 0.86), -- 160
		112, -- 160
		474, -- 160
		0, -- 160
		1.4 -- 160
	) -- 160
	line2.text = "你手里只有一把弓，站在底墙墙头。" -- 161
	line2.opacity = 0 -- 162
	local sep = block( -- 164
		root, -- 164
		112, -- 164
		516, -- 164
		1, -- 164
		2, -- 164
		rgb(C_INK, 0.32) -- 164
	) -- 164
	local hint1 = label( -- 166
		root, -- 166
		FONT_B, -- 166
		14, -- 166
		rgb(C_INK, 0.64), -- 166
		112, -- 166
		558, -- 166
		0, -- 166
		0.8 -- 166
	) -- 166
	hint1.text = "按住鼠标拖动弓手，沿墙头走。箭自动连发，不用按第二下。" -- 167
	hint1.opacity = 0 -- 168
	local hint2 = label( -- 169
		root, -- 169
		FONT_R, -- 169
		14, -- 169
		rgb(C_INK, 0.64), -- 169
		112, -- 169
		586, -- 169
		0, -- 169
		0.5 -- 169
	) -- 169
	hint2.text = "寇爬到墙根会脱开身子砸墙，一秒一格。二十四格砸光就破。" -- 170
	hint2.opacity = 0 -- 171
	local foot = label( -- 173
		root, -- 173
		FONT_R, -- 173
		11, -- 173
		rgb(C_INK, 0.4), -- 173
		112, -- 173
		764, -- 173
		0, -- 173
		1.2 -- 173
	) -- 173
	foot.text = "永昌堡 · 嘉靖四十年 · 五月" -- 174
	foot.opacity = 0 -- 175
	local btnShadow = block( -- 178
		root, -- 178
		BX + 8, -- 178
		BY + 8, -- 178
		BW, -- 178
		BH, -- 178
		rgb(C_DEEP, 0.9), -- 178
		0 -- 178
	) -- 178
	local btnPaper = block( -- 179
		root, -- 179
		BX, -- 179
		BY, -- 179
		BW, -- 179
		BH, -- 179
		C_PAPER2, -- 179
		0 -- 179
	) -- 179
	local btnFace = block( -- 180
		root, -- 180
		BX + 3, -- 180
		BY + 3, -- 180
		BW - 6, -- 180
		BH - 6, -- 180
		rgb(C_VERM, 0.5), -- 180
		0 -- 180
	) -- 180
	local btnEdge = { -- 181
		block( -- 182
			root, -- 182
			BX, -- 182
			BY, -- 182
			BW, -- 182
			3, -- 182
			rgb(C_INK, 0.95), -- 182
			0 -- 182
		), -- 182
		block( -- 183
			root, -- 183
			BX, -- 183
			BY + BH - 3, -- 183
			BW, -- 183
			3, -- 183
			rgb(C_INK, 0.95), -- 183
			0 -- 183
		), -- 183
		block( -- 184
			root, -- 184
			BX, -- 184
			BY, -- 184
			3, -- 184
			BH, -- 184
			rgb(C_INK, 0.95), -- 184
			0 -- 184
		), -- 184
		block( -- 185
			root, -- 185
			BX + BW - 3, -- 185
			BY, -- 185
			3, -- 185
			BH, -- 185
			rgb(C_INK, 0.95), -- 185
			0 -- 185
		) -- 185
	} -- 185
	local btnTxt = label( -- 187
		root, -- 187
		FONT_B, -- 187
		21, -- 187
		C_INK, -- 187
		BX + BW / 2, -- 187
		BY + 38, -- 187
		0.5, -- 187
		10 -- 187
	) -- 187
	btnTxt.text = "好" -- 188
	btnTxt.opacity = 0 -- 189
	local btnHint = label( -- 190
		root, -- 190
		FONT_R, -- 190
		13, -- 190
		rgb(C_INK, 0.52), -- 190
		BX + BW + 26, -- 190
		BY + 37, -- 190
		0, -- 190
		1.6 -- 190
	) -- 190
	btnHint.text = "点任意处 / 空格" -- 191
	btnHint.opacity = 0 -- 192
	local parts = { -- 195
		{n = btnPaper, x = BX, y = H - BY}, -- 196
		{n = btnFace, x = BX + 3, y = H - (BY + 3)}, -- 197
		{n = btnEdge[1], x = BX, y = H - BY}, -- 198
		{n = btnEdge[2], x = BX, y = H - (BY + BH - 3)}, -- 199
		{n = btnEdge[3], x = BX, y = H - BY}, -- 200
		{n = btnEdge[4], x = BX + BW - 3, y = H - BY}, -- 201
		{n = btnTxt, x = BX + BW / 2, y = H - (BY + 38) + 21} -- 202
	} -- 202
	local time = 0 -- 206
	local hov = 0 -- 207
	local prs = 0 -- 207
	local hovered = false -- 207
	local pressT = -1 -- 207
	local done = false -- 207
	local function tick(dt) -- 208
		time = time + dt -- 209
		local function at(t0, dur) -- 210
			return ease((time - t0) / dur) -- 210
		end -- 210
		local aL = at(0.1, 0.75) -- 213
		inkDn.opacity = aL -- 214
		local aWz = at(0.16, 0.72) -- 217
		wz.opacity = 0.98 * aWz -- 218
		wz.position = Vec2( -- 219
			WZ_X + (1 - aWz) * 48, -- 219
			Y(WZ_BOT - WZ_H + math.sin(time * 1.45) * 2.2) -- 219
		) -- 219
		shadowDn:clear() -- 220
		if aWz > 0 then -- 220
			shadowDn:drawEllipse( -- 222
				Vec2( -- 222
					1060 + (1 - aWz) * 48, -- 222
					Y(712) -- 222
				), -- 222
				96, -- 222
				13, -- 222
				rgb(C_INK, 0.16 * aWz) -- 222
			) -- 222
		end -- 222
		local aSeal = at(0.34, 0.28) -- 226
		local k = 1 + 0.5 * (1 - aSeal) -- 227
		local sw = 38 * k -- 228
		local sh = 38 * k -- 228
		sealTxt.opacity = aSeal -- 229
		sealTxt.scaleX = 0.5 * k -- 230
		sealTxt.scaleY = 0.5 * k -- 231
		sealSub.opacity = aSeal * 0.55 -- 232
		local aTitle = at(0.46, 0.55) -- 235
		title.opacity = aTitle -- 236
		title.position = Vec2( -- 237
			72 + (1 - aTitle) * 44, -- 237
			Y(320) + 82 -- 237
		) -- 237
		local aRule = at(0.74, 0.42) -- 240
		rule.size = Size( -- 241
			math.max(1, 128 * aRule), -- 241
			4 -- 241
		) -- 241
		rule.anchor = Vec2(0, 1) -- 242
		rule.position = Vec2( -- 243
			112, -- 243
			Y(366) -- 243
		) -- 243
		rule.opacity = aRule > 0 and 1 or 0 -- 244
		local l1 = at(0.88, 0.5) -- 247
		line1.opacity = l1 -- 248
		line1.position = Vec2( -- 249
			112, -- 249
			Y(434 + (1 - l1) * 12) + 22 -- 249
		) -- 249
		local l2 = at(1.02, 0.5) -- 250
		line2.opacity = l2 -- 251
		line2.position = Vec2( -- 252
			112, -- 252
			Y(474 + (1 - l2) * 12) + 22 -- 252
		) -- 252
		local aSep = at(1.18, 0.42) -- 255
		sep.size = Size( -- 256
			math.max(1, 448 * aSep), -- 256
			2 -- 256
		) -- 256
		sep.anchor = Vec2(0, 1) -- 257
		sep.position = Vec2( -- 258
			112, -- 258
			Y(516) -- 258
		) -- 258
		sep.opacity = aSep > 0 and 1 or 0 -- 259
		local aHint = at(1.34, 0.5) -- 262
		hint1.opacity = aHint -- 263
		hint2.opacity = aHint -- 264
		local aBtn = at(1.52, 0.5) -- 267
		hov = clamp01(hov + (hovered and dt / 0.14 or -dt / 0.14)) -- 268
		prs = clamp01(prs + (pressT >= 0 and dt / 0.08 or -dt / 0.08)) -- 269
		local he = hov * hov * (3 - 2 * hov) -- 270
		local off = 3 * he + 2 * prs -- 271
		for ____, p in ipairs(parts) do -- 272
			p.n.position = Vec2(p.x + off, p.y - off) -- 272
		end -- 272
		btnShadow.opacity = aBtn * 0.9 -- 273
		btnPaper.opacity = aBtn -- 274
		btnFace.opacity = aBtn -- 275
		for ____, e in ipairs(btnEdge) do -- 276
			e.opacity = aBtn -- 276
		end -- 276
		btnTxt.color = he > 0.5 and C_PAPER2 or C_INK -- 277
		btnTxt.opacity = aBtn -- 278
		local pulse = 0.5 + 0.5 * math.sin(time * 2.3) -- 279
		local fill = (0.4 + 0.26 * pulse) * (1 - he) + 0.82 * he -- 280
		btnFace.color = C_VERM -- 281
		btnFace.opacity = aBtn * fill -- 282
		btnHint.opacity = aBtn * 0.9 -- 283
		foot.opacity = at(1.75, 0.6) -- 285
		if pressT >= 0 then -- 285
			pressT = pressT - dt -- 289
			if pressT <= 0 and not done then -- 289
				done = true -- 290
				opts.onStart() -- 290
			end -- 290
		end -- 290
		return false -- 292
	end -- 208
	root:schedule(tick) -- 294
	tick(0) -- 297
	local function inBtn(x, y) -- 300
		return x > BX - 10 and x < BX + BW + 10 and y > BY - 10 and y < BY + BH + 10 -- 301
	end -- 300
	frame.input:onMouseMove(function(touch) -- 302
		hovered = inBtn(touch.location.x, H - touch.location.y) -- 303
	end) -- 302
	frame.input:onTapBegan(function(touch) -- 305
		if pressT >= 0 then -- 305
			return -- 306
		end -- 306
		if time < 0.3 then -- 306
			return -- 307
		end -- 307
		if inBtn(touch.location.x, H - touch.location.y) then -- 307
			hovered = true -- 309
		end -- 309
		pressT = 0.1 -- 310
	end) -- 305
	frame.input:onTapEnded(function() -- 312
		hovered = false -- 312
	end) -- 312
	root:onKeyDown(function(key) -- 313
		if key == "Space" or key == "Return" then -- 313
			if time > 0.3 and pressT < 0 and not done then -- 313
				pressT = 0.1 -- 315
			end -- 315
			return true -- 316
		end -- 316
		return false -- 318
	end) -- 313
	print("[Level5Start] 开始界面") -- 321
	return {destroy = function() -- 322
		root:unschedule() -- 323
		frame:destroy() -- 323
	end} -- 323
end -- 45
return ____exports -- 45