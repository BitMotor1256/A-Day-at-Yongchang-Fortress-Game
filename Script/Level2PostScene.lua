-- [ts]: Level2PostScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSubstr = ____lualib.__TS__StringSubstr -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 10
local Color = ____Dora.Color -- 10
local Director = ____Dora.Director -- 10
local Label = ____Dora.Label -- 10
local Size = ____Dora.Size -- 10
local Sprite = ____Dora.Sprite -- 10
local Vec2 = ____Dora.Vec2 -- 10
local ____SceneFrame = require("Script.SceneFrame") -- 11
local H = ____SceneFrame.H -- 11
local createSceneFrame = ____SceneFrame.createSceneFrame -- 11
local W = 1280 -- 13
local S = "Image/StartUI/" -- 14
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 15
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 16
local C_PAGE = Color(207, 196, 166, 255) -- 18
local C_CARD = Color(252, 247, 232, 255) -- 19
local C_INK = Color(36, 73, 70, 255) -- 20
local C_INK2 = Color(76, 99, 87, 255) -- 21
local C_VERM = Color(163, 59, 42, 255) -- 22
local LINES = { -- 27
	{t = "那一夜，砻就没停过。停一下，外面就听出来了。", mark = "mill", face = "dot"}, -- 28
	{t = "三台砻，三个音。左边闷，中间沉，右边尖。", mark = "three", face = "curvy"}, -- 29
	{t = "换着碾，声音才不单调。外面听着，就是一城人都在忙。", mark = "three", face = "dot"}, -- 30
	{t = "糠从磨缝里出来。比米轻，风一吹就散。", mark = "flow", face = "dot"}, -- 31
	{t = "可光靠耳朵骗不住人，城里得真有粮。", mark = "grain", face = "curvy"}, -- 32
	{t = "走，去看看他们的田。", mark = "", face = "wave"} -- 33
} -- 33
function ____exports.startLevel2Post(onDone) -- 36
	local state -- 36
	Director.clearColor = C_PAGE -- 37
	local frame = createSceneFrame(0.18) -- 41
	local root = frame.inner -- 42
	local function place(n, x, y) -- 45
		n.position = Vec2(x, H - y) -- 46
	end -- 45
	local function block(p, x, y, w, h, c, a) -- 48
		local s = Sprite("Image/StartUI/white.png") -- 52
		s.size = Size(w, h) -- 53
		s.anchor = Vec2(0, 1) -- 54
		s.color = c -- 55
		s.opacity = a -- 56
		place(s, x, y) -- 57
		s:addTo(p) -- 58
		return s -- 59
	end -- 48
	local function img(p, f, x, y, w, h) -- 61
		local s = Sprite(f) -- 62
		s.size = Size(w, h) -- 63
		s.anchor = Vec2(0, 1) -- 64
		place(s, x, y) -- 65
		s:addTo(p) -- 66
		return s -- 67
	end -- 61
	local function toChars(str) -- 72
		local out = {} -- 73
		local i = 0 -- 74
		while i < #str do -- 74
			local c = __TS__StringCharCodeAt(str, i) -- 76
			local n = 1 -- 77
			if c >= 240 then -- 77
				n = 4 -- 78
			elseif c >= 224 then -- 78
				n = 3 -- 79
			elseif c >= 192 then -- 79
				n = 2 -- 80
			end -- 80
			out[#out + 1] = __TS__StringSubstr(str, i, n) -- 81
			i = i + n -- 82
		end -- 82
		return out -- 84
	end -- 72
	local function label(p, font, size, c, x, y, ax, ls) -- 87
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 91
		lb.color = c -- 92
		lb.anchor = Vec2(ax, 1) -- 93
		lb.scaleX = 0.5 -- 94
		lb.scaleY = 0.5 -- 95
		lb.position = Vec2(x, H - y + size) -- 96
		if ls > 0 then -- 96
			lb.spacing = math.floor(ls * 2 + 0.5) -- 97
		end -- 97
		lb:addTo(p) -- 98
		return lb -- 99
	end -- 87
	img( -- 103
		root, -- 103
		S .. "lv2_post_scene.png", -- 103
		0, -- 103
		0, -- 103
		1, -- 103
		1 -- 103
	).visible = false -- 103
	img( -- 105
		root, -- 105
		S .. "lv2_paper.png", -- 105
		0, -- 105
		0, -- 105
		W, -- 105
		H + 4 -- 105
	) -- 105
	block( -- 107
		root, -- 107
		56, -- 107
		44, -- 107
		W - 112, -- 107
		1.5, -- 107
		C_INK, -- 107
		0.55 -- 107
	) -- 107
	local hd = label( -- 108
		root, -- 108
		FONT_B, -- 108
		18, -- 108
		C_INK2, -- 108
		56, -- 108
		68, -- 108
		0, -- 108
		0.4 -- 108
	) -- 108
	hd.text = "二 · 砻糠计　关后" -- 109
	local SC_X = 120 -- 113
	local SC_Y = 104 -- 113
	local SC_W = 1040 -- 113
	local SC_H = 330 -- 113
	block( -- 114
		root, -- 114
		SC_X + 9, -- 114
		SC_Y + 9, -- 114
		SC_W, -- 114
		SC_H, -- 114
		C_INK, -- 114
		0.9 -- 114
	) -- 114
	img( -- 115
		root, -- 115
		S .. "lv2_post_scene.png", -- 115
		SC_X, -- 115
		SC_Y, -- 115
		SC_W, -- 115
		SC_H -- 115
	) -- 115
	block( -- 117
		root, -- 117
		SC_X, -- 117
		SC_Y, -- 117
		SC_W, -- 117
		3, -- 117
		C_INK, -- 117
		1 -- 117
	) -- 117
	block( -- 118
		root, -- 118
		SC_X, -- 118
		SC_Y + SC_H - 3, -- 118
		SC_W, -- 118
		3, -- 118
		C_INK, -- 118
		1 -- 118
	) -- 118
	block( -- 119
		root, -- 119
		SC_X, -- 119
		SC_Y, -- 119
		3, -- 119
		SC_H, -- 119
		C_INK, -- 119
		1 -- 119
	) -- 119
	block( -- 120
		root, -- 120
		SC_X + SC_W - 3, -- 120
		SC_Y, -- 120
		3, -- 120
		SC_H, -- 120
		C_INK, -- 120
		1 -- 120
	) -- 120
	block( -- 122
		root, -- 122
		SC_X - 3, -- 122
		SC_Y - 3, -- 122
		74, -- 122
		30, -- 122
		C_VERM, -- 122
		1 -- 122
	) -- 122
	local tag = label( -- 123
		root, -- 123
		FONT_B, -- 123
		17, -- 123
		C_CARD, -- 123
		SC_X + 14, -- 123
		SC_Y + 24, -- 123
		0, -- 123
		1.6 -- 123
	) -- 123
	tag.text = "图一" -- 124
	local marks = {mill = {}, three = {}, flow = {}, grain = {}} -- 131
	local markKeys = {"mill", "three", "flow", "grain"} -- 132
	local function mkMark(k, n) -- 133
		local ____marks_k_0 = marks[k] -- 133
		____marks_k_0[#____marks_k_0 + 1] = n -- 133
	end -- 133
	local function mBlock(k, x, y, w, h, c, al) -- 136
		local sp = block( -- 137
			root, -- 137
			SC_X + x, -- 137
			SC_Y + y, -- 137
			w, -- 137
			h, -- 137
			c, -- 137
			al -- 137
		) -- 137
		mkMark(k, sp) -- 138
		return sp -- 139
	end -- 136
	local function mFrame(k, x, y, w, h, al) -- 141
		mBlock( -- 142
			k, -- 142
			x, -- 142
			y, -- 142
			w, -- 142
			3, -- 142
			C_VERM, -- 142
			al -- 142
		) -- 142
		mBlock( -- 143
			k, -- 143
			x, -- 143
			y + h - 3, -- 143
			w, -- 143
			3, -- 143
			C_VERM, -- 143
			al -- 143
		) -- 143
		mBlock( -- 144
			k, -- 144
			x, -- 144
			y, -- 144
			3, -- 144
			h, -- 144
			C_VERM, -- 144
			al -- 144
		) -- 144
		mBlock( -- 145
			k, -- 145
			x + w - 3, -- 145
			y, -- 145
			3, -- 145
			h, -- 145
			C_VERM, -- 145
			al -- 145
		) -- 145
	end -- 141
	local function mTip(k, x, y, str) -- 147
		local w = #str * 24 + 34 -- 148
		mBlock( -- 149
			k, -- 149
			x - 4, -- 149
			y - 4, -- 149
			w + 8, -- 149
			48, -- 149
			C_INK, -- 149
			0.88 -- 149
		) -- 149
		mBlock( -- 150
			k, -- 150
			x, -- 150
			y, -- 150
			w, -- 150
			40, -- 150
			C_CARD, -- 150
			0.99 -- 150
		) -- 150
		mFrame( -- 151
			k, -- 151
			x, -- 151
			y, -- 151
			w, -- 151
			40, -- 151
			1 -- 151
		) -- 151
		local lb = label( -- 152
			root, -- 152
			FONT_B, -- 152
			22, -- 152
			Color(142, 46, 31, 255), -- 152
			SC_X + x + 18, -- 152
			SC_Y + y + 31, -- 152
			0, -- 152
			0.4 -- 152
		) -- 152
		lb.text = str -- 153
		mkMark(k, lb) -- 154
	end -- 147
	mFrame( -- 158
		"mill", -- 158
		106, -- 158
		168, -- 158
		234, -- 158
		156, -- 158
		1 -- 158
	) -- 158
	mFrame( -- 159
		"mill", -- 159
		100, -- 159
		162, -- 159
		246, -- 159
		168, -- 159
		0.4 -- 159
	) -- 159
	mTip("mill", 368, 196, "整夜没停") -- 160
	mBlock( -- 163
		"three", -- 163
		346, -- 163
		250, -- 163
		56, -- 163
		2, -- 163
		C_VERM, -- 163
		0.55 -- 163
	) -- 163
	local toneText = {"左 · 闷", "中 · 沉", "右 · 尖"} -- 164
	local toneDot = { -- 165
		C_VERM, -- 165
		Color(126, 142, 128, 255), -- 165
		Color(76, 99, 87, 255) -- 165
	} -- 165
	do -- 165
		local i = 0 -- 166
		while i < 3 do -- 166
			local ty = 194 + i * 36 -- 167
			mBlock( -- 168
				"three", -- 168
				401, -- 168
				ty - 4, -- 168
				152, -- 168
				48, -- 168
				C_INK, -- 168
				0.88 -- 168
			) -- 168
			mBlock( -- 169
				"three", -- 169
				404, -- 169
				ty, -- 169
				146, -- 169
				40, -- 169
				C_CARD, -- 169
				0.99 -- 169
			) -- 169
			mFrame( -- 170
				"three", -- 170
				404, -- 170
				ty, -- 170
				146, -- 170
				40, -- 170
				1 -- 170
			) -- 170
			mBlock( -- 171
				"three", -- 171
				416, -- 171
				ty + 15, -- 171
				10, -- 171
				10, -- 171
				toneDot[i + 1], -- 171
				1 -- 171
			) -- 171
			local tl = label( -- 172
				root, -- 172
				FONT_B, -- 172
				17, -- 172
				Color(142, 46, 31, 255), -- 172
				SC_X + 436, -- 172
				SC_Y + ty + 29, -- 172
				0, -- 172
				0.3 -- 172
			) -- 172
			tl.text = toneText[i + 1] -- 173
			mkMark("three", tl) -- 174
			i = i + 1 -- 166
		end -- 166
	end -- 166
	mFrame( -- 178
		"flow", -- 178
		106, -- 178
		168, -- 178
		234, -- 178
		156, -- 178
		0.5 -- 178
	) -- 178
	mBlock( -- 179
		"flow", -- 179
		342, -- 179
		300, -- 179
		36, -- 179
		2.5, -- 179
		C_VERM, -- 179
		0.75 -- 179
	) -- 179
	mBlock( -- 180
		"flow", -- 180
		376, -- 180
		274, -- 180
		2.5, -- 180
		28, -- 180
		C_VERM, -- 180
		0.75 -- 180
	) -- 180
	mBlock( -- 181
		"flow", -- 181
		372, -- 181
		274, -- 181
		2.5, -- 181
		13, -- 181
		C_VERM, -- 181
		0.9 -- 181
	) -- 181
	mBlock( -- 182
		"flow", -- 182
		378, -- 182
		281, -- 182
		13, -- 182
		2.5, -- 182
		C_VERM, -- 182
		0.9 -- 182
	) -- 182
	mTip("flow", 404, 128, "糠从磨缝里出来") -- 183
	mFrame( -- 186
		"grain", -- 186
		788, -- 186
		172, -- 186
		190, -- 186
		112, -- 186
		1 -- 186
	) -- 186
	mTip("grain", 752, 92, "城里得真有粮") -- 187
	local textA = 1 -- 191
	local fadeOut = 0 -- 192
	local nextIdx = -1 -- 193
	local curMark = "" -- 194
	local markA = {} -- 195
	for ____, k in ipairs(markKeys) do -- 196
		markA[k] = 0 -- 197
		for ____, sp in ipairs(marks[k]) do -- 198
			sp.visible = false -- 198
			sp.opacity = 0 -- 198
		end -- 198
	end -- 198
	local SAY_X = 120 -- 202
	local SAY_Y = 530 -- 202
	local SAY_W = 744 -- 202
	local SAY_H = 172 -- 202
	block( -- 203
		root, -- 203
		SAY_X + 7, -- 203
		SAY_Y + 7, -- 203
		SAY_W, -- 203
		SAY_H, -- 203
		C_INK, -- 203
		0.94 -- 203
	) -- 203
	block( -- 204
		root, -- 204
		SAY_X, -- 204
		SAY_Y, -- 204
		SAY_W, -- 204
		SAY_H, -- 204
		C_CARD, -- 204
		1 -- 204
	) -- 204
	block( -- 206
		root, -- 206
		SAY_X, -- 206
		SAY_Y, -- 206
		SAY_W, -- 206
		2.5, -- 206
		C_INK, -- 206
		1 -- 206
	) -- 206
	block( -- 207
		root, -- 207
		SAY_X, -- 207
		SAY_Y + SAY_H - 2.5, -- 207
		SAY_W, -- 207
		2.5, -- 207
		C_INK, -- 207
		1 -- 207
	) -- 207
	block( -- 208
		root, -- 208
		SAY_X, -- 208
		SAY_Y, -- 208
		2.5, -- 208
		SAY_H, -- 208
		C_INK, -- 208
		1 -- 208
	) -- 208
	block( -- 209
		root, -- 209
		SAY_X + SAY_W - 2.5, -- 209
		SAY_Y, -- 209
		2.5, -- 209
		SAY_H, -- 209
		C_INK, -- 209
		1 -- 209
	) -- 209
	block( -- 212
		root, -- 212
		136, -- 212
		509, -- 212
		96, -- 212
		34, -- 212
		C_VERM, -- 212
		1 -- 212
	) -- 212
	local pill = label( -- 213
		root, -- 213
		FONT_B, -- 213
		17, -- 213
		C_CARD, -- 213
		184, -- 213
		535, -- 213
		0.5, -- 213
		4.2 -- 213
	) -- 213
	pill.text = "王 梓" -- 214
	local TX_N = 32 -- 219
	local TX_SIZE = 32 -- 220
	local txChars = {} -- 221
	do -- 221
		local i = 0 -- 222
		while i < TX_N do -- 222
			local lb = label( -- 223
				root, -- 223
				FONT_R, -- 223
				TX_SIZE, -- 223
				C_INK, -- 223
				156, -- 223
				610, -- 223
				0, -- 223
				0.4 -- 223
			) -- 223
			lb.visible = false -- 224
			txChars[#txChars + 1] = lb -- 225
			i = i + 1 -- 222
		end -- 222
	end -- 222
	local seqLb = label( -- 227
		root, -- 227
		FONT_R, -- 227
		15, -- 227
		Color(76, 99, 87, 190), -- 227
		842, -- 227
		548, -- 227
		1, -- 227
		0 -- 227
	) -- 227
	local tipLb = label( -- 228
		root, -- 228
		FONT_R, -- 228
		16, -- 228
		Color(36, 73, 70, 175), -- 228
		842, -- 228
		690, -- 228
		1, -- 228
		0 -- 228
	) -- 228
	tipLb.text = "点击继续　P 跳过" -- 229
	local cap = label( -- 232
		root, -- 232
		FONT_R, -- 232
		16, -- 232
		Color(76, 99, 87, 210), -- 232
		756, -- 232
		462, -- 232
		1, -- 232
		0.6 -- 232
	) -- 232
	cap.text = "永昌堡 · 碾房（示意）" -- 233
	block( -- 236
		root, -- 236
		0, -- 236
		700, -- 236
		W, -- 236
		1.5, -- 236
		C_INK, -- 236
		0.5 -- 236
	) -- 236
	local foot = label( -- 237
		root, -- 237
		FONT_R, -- 237
		13, -- 237
		Color(36, 73, 70, 120), -- 237
		120, -- 237
		742, -- 237
		0, -- 237
		1.2 -- 237
	) -- 237
	foot.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 238
	local WZ_X = 1030 -- 241
	local WZ_Y = 404 -- 241
	local WZ_W = 250 -- 241
	local WZ_H = 344 -- 241
	local faces = {} -- 242
	for ____, n in ipairs({ -- 243
		"smile", -- 243
		"laugh", -- 243
		"dot", -- 243
		"wave", -- 243
		"curvy" -- 243
	}) do -- 243
		local sp = img( -- 244
			root, -- 244
			((S .. "face_") .. n) .. ".png", -- 244
			WZ_X, -- 244
			WZ_Y, -- 244
			WZ_W, -- 244
			WZ_H -- 244
		) -- 244
		sp.visible = false -- 245
		faces[n] = sp -- 246
	end -- 246
	local idx = -1 -- 250
	local typed = 0 -- 251
	local textLen = 0 -- 252
	local typing = false -- 253
	local done = false -- 254
	local function showLine(i) -- 256
		idx = i -- 257
		typed = 0 -- 258
		typing = true -- 259
		local L = LINES[i + 1] -- 260
		local chars = toChars(L.t) -- 262
		local cx = 156 -- 263
		do -- 263
			local n = 0 -- 264
			while n < TX_N do -- 264
				local lb = txChars[n + 1] -- 265
				if n < #chars then -- 265
					lb.text = chars[n + 1] -- 267
					lb.position = Vec2(cx, H - 610 + TX_SIZE) -- 268
					cx = cx + (TX_SIZE * 0.78 + 1) -- 269
					lb.visible = false -- 270
				else -- 270
					lb.visible = false -- 272
				end -- 272
				n = n + 1 -- 264
			end -- 264
		end -- 264
		textLen = math.min(TX_N, #chars) -- 275
		seqLb.text = (((i + 1 < 10 and "0" or "") .. tostring(i + 1 < 10 and i + 1 or i + 1)) .. " / ") .. tostring(#LINES) -- 276
		curMark = L.mark -- 277
		for k in pairs(faces) do -- 279
			faces[k].visible = k == L.face -- 279
		end -- 279
		tipLb.text = i == #LINES - 1 and "点击收尾　P 跳过" or "点击继续　P 跳过" -- 280
	end -- 256
	local function finishTyping() -- 283
		typing = false -- 284
		typed = textLen -- 285
		do -- 285
			local n = 0 -- 286
			while n < textLen do -- 286
				txChars[n + 1].visible = true -- 286
				n = n + 1 -- 286
			end -- 286
		end -- 286
	end -- 283
	local function endAll() -- 289
		if state >= 2 then -- 289
			return -- 290
		end -- 290
		state = 2 -- 291
		frame:destroy() -- 292
		onDone() -- 293
	end -- 289
	local function tap() -- 296
		if state ~= 0 then -- 296
			return -- 297
		end -- 297
		if idx < 0 then -- 297
			showLine(0) -- 299
			return -- 299
		end -- 299
		if typing then -- 299
			finishTyping() -- 300
			return -- 300
		end -- 300
		if idx + 1 < #LINES then -- 300
			nextIdx = idx + 1 -- 301
			fadeOut = 0.14 -- 301
			return -- 301
		end -- 301
		if not done then -- 301
			done = true -- 303
			endAll() -- 303
		end -- 303
	end -- 296
	state = 0 -- 306
	local time = 0 -- 307
	local born = 0 -- 308
	frame.input:onTapped(function() -- 311
		tap() -- 311
		return true -- 311
	end) -- 311
	showLine(0) -- 314
	state = 0 -- 315
	root:onKeyDown(function(key) -- 321
		if key == "P" then -- 321
			if born < 0.35 then -- 321
				return true -- 326
			end -- 326
			endAll() -- 327
			return true -- 328
		end -- 328
		if key == "Space" or key == "Return" then -- 328
			tap() -- 330
			return true -- 330
		end -- 330
		return false -- 331
	end) -- 321
	local acc = 0 -- 335
	local function update(dt) -- 336
		time = time + dt -- 337
		born = born + dt -- 338
		local bob = math.sin(time * 1.5) * 2.4 -- 340
		local sway = typing and math.sin(time * 11) * 1.1 or 0 -- 342
		for k in pairs(faces) do -- 343
			do -- 343
				local sp = faces[k] -- 344
				if not sp.visible then -- 344
					goto __continue51 -- 345
				end -- 345
				sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob) -- 346
			end -- 346
			::__continue51:: -- 346
		end -- 346
		for ____, k in ipairs(markKeys) do -- 348
			local target = k == curMark and 1 or 0 -- 349
			local step = dt / 0.38 -- 350
			if markA[k] < target then -- 350
				markA[k] = math.min(target, markA[k] + step) -- 351
			elseif markA[k] > target then -- 351
				markA[k] = math.max(target, markA[k] - step) -- 352
			end -- 352
			local a = markA[k] -- 353
			for ____, sp in ipairs(marks[k]) do -- 354
				sp.opacity = a -- 354
				sp.visible = a > 0.01 -- 354
			end -- 354
		end -- 354
		if fadeOut > 0 then -- 354
			fadeOut = fadeOut - dt -- 357
			textA = math.max(0, fadeOut / 0.14) -- 358
			do -- 358
				local n = 0 -- 359
				while n < textLen do -- 359
					txChars[n + 1].opacity = textA -- 359
					n = n + 1 -- 359
				end -- 359
			end -- 359
			if fadeOut <= 0 and nextIdx >= 0 then -- 359
				local n = nextIdx -- 361
				nextIdx = -1 -- 362
				showLine(n) -- 363
			end -- 363
			return -- 365
		end -- 365
		if textA < 1 then -- 365
			textA = math.min(1, textA + dt / 0.2) -- 368
			do -- 368
				local n = 0 -- 369
				while n < textLen do -- 369
					txChars[n + 1].opacity = textA -- 369
					n = n + 1 -- 369
				end -- 369
			end -- 369
		end -- 369
		if not typing or idx < 0 then -- 369
			return -- 372
		end -- 372
		typed = typed + dt * 31 -- 373
		if typed >= textLen then -- 373
			finishTyping() -- 374
			return -- 374
		end -- 374
		local n = math.floor(typed) -- 375
		do -- 375
			local k = 0 -- 377
			while k < n do -- 377
				txChars[k + 1].visible = true -- 377
				k = k + 1 -- 377
			end -- 377
		end -- 377
		acc = acc + dt -- 378
	end -- 336
	root:schedule(function(dt) -- 380
		update(dt) -- 380
		return false -- 380
	end) -- 380
	return { -- 382
		root = root, -- 383
		close = function() -- 384
			frame:destroy() -- 384
		end, -- 384
		isDone = function() return state == 2 end -- 385
	} -- 385
end -- 36
return ____exports -- 36