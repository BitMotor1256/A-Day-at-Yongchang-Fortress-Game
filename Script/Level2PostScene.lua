-- [ts]: Level2PostScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSubstr = ____lualib.__TS__StringSubstr -- 1
local ____exports = {} -- 1
local ____SkipKey = require("Script.SkipKey") -- 10
local bindSkipP = ____SkipKey.bindSkipP -- 10
local ____Dora = require("Dora") -- 11
local Color = ____Dora.Color -- 11
local Director = ____Dora.Director -- 11
local Label = ____Dora.Label -- 11
local Size = ____Dora.Size -- 11
local Sprite = ____Dora.Sprite -- 11
local Vec2 = ____Dora.Vec2 -- 11
local ____SceneFrame = require("Script.SceneFrame") -- 12
local H = ____SceneFrame.H -- 12
local createSceneFrame = ____SceneFrame.createSceneFrame -- 12
local ____Bgm = require("Script.Bgm") -- 13
local playBgm = ____Bgm.playBgm -- 13
local W = 1280 -- 15
local S = "Image/StartUI/" -- 16
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 17
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 18
local C_PAGE = Color(207, 196, 166, 255) -- 20
local C_CARD = Color(252, 247, 232, 255) -- 21
local C_INK = Color(36, 73, 70, 255) -- 22
local C_INK2 = Color(76, 99, 87, 255) -- 23
local C_VERM = Color(163, 59, 42, 255) -- 24
local LINES = { -- 29
	{t = "被围困的每一夜，砻就没停过。停一下，外面就听出来了。", mark = "mill", face = "dot"}, -- 30
	{t = "三台砻，三个音。左边闷，中间沉，右边尖。", mark = "three", face = "curvy"}, -- 31
	{t = "换着碾，声音才不单调。外面听着，就是一城人都在忙。", mark = "three", face = "dot"}, -- 32
	{t = "糠从磨缝里出来。比米轻，风一吹就散。", mark = "flow", face = "dot"}, -- 33
	{t = "可光靠耳朵骗不住人，城里得真有粮，才能养活城里的人。", mark = "grain", face = "curvy"}, -- 34
	{t = "走，咱们去看看他们的田。", mark = "", face = "wave"} -- 35
} -- 35
function ____exports.startLevel2Post(onDone) -- 38
	local state -- 38
	playBgm("Audio/bgm_talk.wav") -- 39
	Director.clearColor = C_PAGE -- 40
	local frame = createSceneFrame(0.18) -- 44
	local root = frame.inner -- 45
	local function place(n, x, y) -- 48
		n.position = Vec2(x, H - y) -- 49
	end -- 48
	local function block(p, x, y, w, h, c, a) -- 51
		local s = Sprite("Image/StartUI/white.png") -- 55
		s.size = Size(w, h) -- 56
		s.anchor = Vec2(0, 1) -- 57
		s.color = c -- 58
		s.opacity = a -- 59
		place(s, x, y) -- 60
		s:addTo(p) -- 61
		return s -- 62
	end -- 51
	local function img(p, f, x, y, w, h) -- 64
		local s = Sprite(f) -- 65
		s.size = Size(w, h) -- 66
		s.anchor = Vec2(0, 1) -- 67
		place(s, x, y) -- 68
		s:addTo(p) -- 69
		return s -- 70
	end -- 64
	local function toChars(str) -- 75
		local out = {} -- 76
		local i = 0 -- 77
		while i < #str do -- 77
			local c = __TS__StringCharCodeAt(str, i) -- 79
			local n = 1 -- 80
			if c >= 240 then -- 80
				n = 4 -- 81
			elseif c >= 224 then -- 81
				n = 3 -- 82
			elseif c >= 192 then -- 82
				n = 2 -- 83
			end -- 83
			out[#out + 1] = __TS__StringSubstr(str, i, n) -- 84
			i = i + n -- 85
		end -- 85
		return out -- 87
	end -- 75
	local function label(p, font, size, c, x, y, ax, ls) -- 90
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 94
		lb.color = c -- 95
		lb.anchor = Vec2(ax, 1) -- 96
		lb.scaleX = 0.5 -- 97
		lb.scaleY = 0.5 -- 98
		lb.position = Vec2(x, H - y + size) -- 99
		if ls > 0 then -- 99
			lb.spacing = math.floor(ls * 2 + 0.5) -- 100
		end -- 100
		lb:addTo(p) -- 101
		return lb -- 102
	end -- 90
	img( -- 106
		root, -- 106
		S .. "lv2_post_scene.png", -- 106
		0, -- 106
		0, -- 106
		1, -- 106
		1 -- 106
	).visible = false -- 106
	img( -- 108
		root, -- 108
		S .. "lv2_paper.png", -- 108
		0, -- 108
		0, -- 108
		W, -- 108
		H + 4 -- 108
	) -- 108
	block( -- 110
		root, -- 110
		56, -- 110
		44, -- 110
		W - 112, -- 110
		1.5, -- 110
		C_INK, -- 110
		0.55 -- 110
	) -- 110
	local hd = label( -- 111
		root, -- 111
		FONT_B, -- 111
		18, -- 111
		C_INK2, -- 111
		56, -- 111
		68, -- 111
		0, -- 111
		0.4 -- 111
	) -- 111
	hd.text = "二 · 砻糠计　关后" -- 112
	local SC_X = 120 -- 116
	local SC_Y = 104 -- 116
	local SC_W = 1040 -- 116
	local SC_H = 330 -- 116
	block( -- 117
		root, -- 117
		SC_X + 9, -- 117
		SC_Y + 9, -- 117
		SC_W, -- 117
		SC_H, -- 117
		C_INK, -- 117
		0.9 -- 117
	) -- 117
	img( -- 118
		root, -- 118
		S .. "lv2_post_scene.png", -- 118
		SC_X, -- 118
		SC_Y, -- 118
		SC_W, -- 118
		SC_H -- 118
	) -- 118
	block( -- 120
		root, -- 120
		SC_X, -- 120
		SC_Y, -- 120
		SC_W, -- 120
		3, -- 120
		C_INK, -- 120
		1 -- 120
	) -- 120
	block( -- 121
		root, -- 121
		SC_X, -- 121
		SC_Y + SC_H - 3, -- 121
		SC_W, -- 121
		3, -- 121
		C_INK, -- 121
		1 -- 121
	) -- 121
	block( -- 122
		root, -- 122
		SC_X, -- 122
		SC_Y, -- 122
		3, -- 122
		SC_H, -- 122
		C_INK, -- 122
		1 -- 122
	) -- 122
	block( -- 123
		root, -- 123
		SC_X + SC_W - 3, -- 123
		SC_Y, -- 123
		3, -- 123
		SC_H, -- 123
		C_INK, -- 123
		1 -- 123
	) -- 123
	block( -- 125
		root, -- 125
		SC_X - 3, -- 125
		SC_Y - 3, -- 125
		74, -- 125
		30, -- 125
		C_VERM, -- 125
		1 -- 125
	) -- 125
	local tag = label( -- 126
		root, -- 126
		FONT_B, -- 126
		17, -- 126
		C_CARD, -- 126
		SC_X + 14, -- 126
		SC_Y + 24, -- 126
		0, -- 126
		1.6 -- 126
	) -- 126
	tag.text = "图一" -- 127
	local marks = {mill = {}, three = {}, flow = {}, grain = {}} -- 134
	local markKeys = {"mill", "three", "flow", "grain"} -- 135
	local function mkMark(k, n) -- 136
		local ____marks_k_0 = marks[k] -- 136
		____marks_k_0[#____marks_k_0 + 1] = n -- 136
	end -- 136
	local function mBlock(k, x, y, w, h, c, al) -- 139
		local sp = block( -- 140
			root, -- 140
			SC_X + x, -- 140
			SC_Y + y, -- 140
			w, -- 140
			h, -- 140
			c, -- 140
			al -- 140
		) -- 140
		mkMark(k, sp) -- 141
		return sp -- 142
	end -- 139
	local function mFrame(k, x, y, w, h, al) -- 144
		mBlock( -- 145
			k, -- 145
			x, -- 145
			y, -- 145
			w, -- 145
			3, -- 145
			C_VERM, -- 145
			al -- 145
		) -- 145
		mBlock( -- 146
			k, -- 146
			x, -- 146
			y + h - 3, -- 146
			w, -- 146
			3, -- 146
			C_VERM, -- 146
			al -- 146
		) -- 146
		mBlock( -- 147
			k, -- 147
			x, -- 147
			y, -- 147
			3, -- 147
			h, -- 147
			C_VERM, -- 147
			al -- 147
		) -- 147
		mBlock( -- 148
			k, -- 148
			x + w - 3, -- 148
			y, -- 148
			3, -- 148
			h, -- 148
			C_VERM, -- 148
			al -- 148
		) -- 148
	end -- 144
	local function mTip(k, x, y, str) -- 150
		local w = #str * 24 + 34 -- 151
		mBlock( -- 152
			k, -- 152
			x - 4, -- 152
			y - 4, -- 152
			w + 8, -- 152
			48, -- 152
			C_INK, -- 152
			0.88 -- 152
		) -- 152
		mBlock( -- 153
			k, -- 153
			x, -- 153
			y, -- 153
			w, -- 153
			40, -- 153
			C_CARD, -- 153
			0.99 -- 153
		) -- 153
		mFrame( -- 154
			k, -- 154
			x, -- 154
			y, -- 154
			w, -- 154
			40, -- 154
			1 -- 154
		) -- 154
		local lb = label( -- 155
			root, -- 155
			FONT_B, -- 155
			22, -- 155
			Color(142, 46, 31, 255), -- 155
			SC_X + x + 18, -- 155
			SC_Y + y + 31, -- 155
			0, -- 155
			0.4 -- 155
		) -- 155
		lb.text = str -- 156
		mkMark(k, lb) -- 157
	end -- 150
	mFrame( -- 161
		"mill", -- 161
		106, -- 161
		168, -- 161
		234, -- 161
		156, -- 161
		1 -- 161
	) -- 161
	mFrame( -- 162
		"mill", -- 162
		100, -- 162
		162, -- 162
		246, -- 162
		168, -- 162
		0.4 -- 162
	) -- 162
	mTip("mill", 368, 196, "整夜没停") -- 163
	mBlock( -- 166
		"three", -- 166
		346, -- 166
		250, -- 166
		56, -- 166
		2, -- 166
		C_VERM, -- 166
		0.55 -- 166
	) -- 166
	local toneText = {"左 · 闷", "中 · 沉", "右 · 尖"} -- 167
	local toneDot = { -- 168
		C_VERM, -- 168
		Color(126, 142, 128, 255), -- 168
		Color(76, 99, 87, 255) -- 168
	} -- 168
	do -- 168
		local i = 0 -- 169
		while i < 3 do -- 169
			local ty = 194 + i * 36 -- 170
			mBlock( -- 171
				"three", -- 171
				401, -- 171
				ty - 4, -- 171
				152, -- 171
				48, -- 171
				C_INK, -- 171
				0.88 -- 171
			) -- 171
			mBlock( -- 172
				"three", -- 172
				404, -- 172
				ty, -- 172
				146, -- 172
				40, -- 172
				C_CARD, -- 172
				0.99 -- 172
			) -- 172
			mFrame( -- 173
				"three", -- 173
				404, -- 173
				ty, -- 173
				146, -- 173
				40, -- 173
				1 -- 173
			) -- 173
			mBlock( -- 174
				"three", -- 174
				416, -- 174
				ty + 15, -- 174
				10, -- 174
				10, -- 174
				toneDot[i + 1], -- 174
				1 -- 174
			) -- 174
			local tl = label( -- 175
				root, -- 175
				FONT_B, -- 175
				17, -- 175
				Color(142, 46, 31, 255), -- 175
				SC_X + 436, -- 175
				SC_Y + ty + 29, -- 175
				0, -- 175
				0.3 -- 175
			) -- 175
			tl.text = toneText[i + 1] -- 176
			mkMark("three", tl) -- 177
			i = i + 1 -- 169
		end -- 169
	end -- 169
	mFrame( -- 181
		"flow", -- 181
		106, -- 181
		168, -- 181
		234, -- 181
		156, -- 181
		0.5 -- 181
	) -- 181
	mBlock( -- 182
		"flow", -- 182
		342, -- 182
		300, -- 182
		36, -- 182
		2.5, -- 182
		C_VERM, -- 182
		0.75 -- 182
	) -- 182
	mBlock( -- 183
		"flow", -- 183
		376, -- 183
		274, -- 183
		2.5, -- 183
		28, -- 183
		C_VERM, -- 183
		0.75 -- 183
	) -- 183
	mBlock( -- 184
		"flow", -- 184
		372, -- 184
		274, -- 184
		2.5, -- 184
		13, -- 184
		C_VERM, -- 184
		0.9 -- 184
	) -- 184
	mBlock( -- 185
		"flow", -- 185
		378, -- 185
		281, -- 185
		13, -- 185
		2.5, -- 185
		C_VERM, -- 185
		0.9 -- 185
	) -- 185
	mTip("flow", 404, 128, "糠从磨缝里出来") -- 186
	mFrame( -- 189
		"grain", -- 189
		788, -- 189
		172, -- 189
		190, -- 189
		112, -- 189
		1 -- 189
	) -- 189
	mTip("grain", 752, 92, "城里得真有粮") -- 190
	local textA = 1 -- 194
	local fadeOut = 0 -- 195
	local nextIdx = -1 -- 196
	local curMark = "" -- 197
	local markA = {} -- 198
	for ____, k in ipairs(markKeys) do -- 199
		markA[k] = 0 -- 200
		for ____, sp in ipairs(marks[k]) do -- 201
			sp.visible = false -- 201
			sp.opacity = 0 -- 201
		end -- 201
	end -- 201
	local SAY_X = 120 -- 205
	local SAY_Y = 530 -- 205
	local SAY_W = 744 -- 205
	local SAY_H = 172 -- 205
	block( -- 206
		root, -- 206
		SAY_X + 7, -- 206
		SAY_Y + 7, -- 206
		SAY_W, -- 206
		SAY_H, -- 206
		C_INK, -- 206
		0.94 -- 206
	) -- 206
	block( -- 207
		root, -- 207
		SAY_X, -- 207
		SAY_Y, -- 207
		SAY_W, -- 207
		SAY_H, -- 207
		C_CARD, -- 207
		1 -- 207
	) -- 207
	block( -- 209
		root, -- 209
		SAY_X, -- 209
		SAY_Y, -- 209
		SAY_W, -- 209
		2.5, -- 209
		C_INK, -- 209
		1 -- 209
	) -- 209
	block( -- 210
		root, -- 210
		SAY_X, -- 210
		SAY_Y + SAY_H - 2.5, -- 210
		SAY_W, -- 210
		2.5, -- 210
		C_INK, -- 210
		1 -- 210
	) -- 210
	block( -- 211
		root, -- 211
		SAY_X, -- 211
		SAY_Y, -- 211
		2.5, -- 211
		SAY_H, -- 211
		C_INK, -- 211
		1 -- 211
	) -- 211
	block( -- 212
		root, -- 212
		SAY_X + SAY_W - 2.5, -- 212
		SAY_Y, -- 212
		2.5, -- 212
		SAY_H, -- 212
		C_INK, -- 212
		1 -- 212
	) -- 212
	block( -- 215
		root, -- 215
		136, -- 215
		509, -- 215
		96, -- 215
		34, -- 215
		C_VERM, -- 215
		1 -- 215
	) -- 215
	local pill = label( -- 216
		root, -- 216
		FONT_B, -- 216
		17, -- 216
		C_CARD, -- 216
		184, -- 216
		535, -- 216
		0.5, -- 216
		4.2 -- 216
	) -- 216
	pill.text = "王 梓" -- 217
	local TX_N = 32 -- 222
	local TX_SIZE = 32 -- 223
	local txChars = {} -- 224
	do -- 224
		local i = 0 -- 225
		while i < TX_N do -- 225
			local lb = label( -- 226
				root, -- 226
				FONT_R, -- 226
				TX_SIZE, -- 226
				C_INK, -- 226
				156, -- 226
				610, -- 226
				0, -- 226
				0.4 -- 226
			) -- 226
			lb.visible = false -- 227
			txChars[#txChars + 1] = lb -- 228
			i = i + 1 -- 225
		end -- 225
	end -- 225
	local seqLb = label( -- 230
		root, -- 230
		FONT_R, -- 230
		15, -- 230
		Color(76, 99, 87, 190), -- 230
		842, -- 230
		548, -- 230
		1, -- 230
		0 -- 230
	) -- 230
	local tipLb = label( -- 231
		root, -- 231
		FONT_R, -- 231
		16, -- 231
		Color(36, 73, 70, 175), -- 231
		842, -- 231
		690, -- 231
		1, -- 231
		0 -- 231
	) -- 231
	tipLb.text = "点击继续　P 跳过" -- 232
	local cap = label( -- 235
		root, -- 235
		FONT_R, -- 235
		16, -- 235
		Color(76, 99, 87, 210), -- 235
		756, -- 235
		462, -- 235
		1, -- 235
		0.6 -- 235
	) -- 235
	cap.text = "永昌堡 · 碾房（示意）" -- 236
	block( -- 239
		root, -- 239
		0, -- 239
		700, -- 239
		W, -- 239
		1.5, -- 239
		C_INK, -- 239
		0.5 -- 239
	) -- 239
	local foot = label( -- 240
		root, -- 240
		FONT_R, -- 240
		13, -- 240
		Color(36, 73, 70, 120), -- 240
		120, -- 240
		742, -- 240
		0, -- 240
		1.2 -- 240
	) -- 240
	foot.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 241
	local WZ_X = 1030 -- 244
	local WZ_Y = 404 -- 244
	local WZ_W = 250 -- 244
	local WZ_H = 344 -- 244
	local faces = {} -- 245
	for ____, n in ipairs({ -- 246
		"smile", -- 246
		"laugh", -- 246
		"dot", -- 246
		"wave", -- 246
		"curvy" -- 246
	}) do -- 246
		local sp = img( -- 247
			root, -- 247
			((S .. "face_") .. n) .. ".png", -- 247
			WZ_X, -- 247
			WZ_Y, -- 247
			WZ_W, -- 247
			WZ_H -- 247
		) -- 247
		sp.visible = false -- 248
		faces[n] = sp -- 249
	end -- 249
	local idx = -1 -- 253
	local typed = 0 -- 254
	local textLen = 0 -- 255
	local typing = false -- 256
	local done = false -- 257
	local function showLine(i) -- 259
		idx = i -- 260
		typed = 0 -- 261
		typing = true -- 262
		local L = LINES[i + 1] -- 263
		local chars = toChars(L.t) -- 265
		local cx = 156 -- 266
		do -- 266
			local n = 0 -- 267
			while n < TX_N do -- 267
				local lb = txChars[n + 1] -- 268
				if n < #chars then -- 268
					lb.text = chars[n + 1] -- 270
					lb.position = Vec2(cx, H - 610 + TX_SIZE) -- 271
					cx = cx + (TX_SIZE * 0.78 + 1) -- 272
					lb.visible = false -- 273
				else -- 273
					lb.visible = false -- 275
				end -- 275
				n = n + 1 -- 267
			end -- 267
		end -- 267
		textLen = math.min(TX_N, #chars) -- 278
		seqLb.text = (((i + 1 < 10 and "0" or "") .. tostring(i + 1 < 10 and i + 1 or i + 1)) .. " / ") .. tostring(#LINES) -- 279
		curMark = L.mark -- 280
		for k in pairs(faces) do -- 282
			faces[k].visible = k == L.face -- 282
		end -- 282
		tipLb.text = i == #LINES - 1 and "点击收尾　P 跳过" or "点击继续　P 跳过" -- 283
	end -- 259
	local function finishTyping() -- 286
		typing = false -- 287
		typed = textLen -- 288
		do -- 288
			local n = 0 -- 289
			while n < textLen do -- 289
				txChars[n + 1].visible = true -- 289
				n = n + 1 -- 289
			end -- 289
		end -- 289
	end -- 286
	local function endAll() -- 292
		if state >= 2 then -- 292
			return -- 293
		end -- 293
		state = 2 -- 294
		frame:destroy() -- 295
		onDone() -- 296
	end -- 292
	local function tap() -- 299
		if state ~= 0 then -- 299
			return -- 300
		end -- 300
		if idx < 0 then -- 300
			showLine(0) -- 302
			return -- 302
		end -- 302
		if typing then -- 302
			finishTyping() -- 303
			return -- 303
		end -- 303
		if idx + 1 < #LINES then -- 303
			nextIdx = idx + 1 -- 304
			fadeOut = 0.14 -- 304
			return -- 304
		end -- 304
		if not done then -- 304
			done = true -- 306
			endAll() -- 306
		end -- 306
	end -- 299
	state = 0 -- 309
	local time = 0 -- 310
	local born = 0 -- 311
	frame.input:onTapped(function() -- 314
		tap() -- 314
		return true -- 314
	end) -- 314
	showLine(0) -- 317
	state = 0 -- 318
	bindSkipP( -- 324
		root, -- 324
		function() return born end, -- 324
		function() -- 324
			endAll() -- 324
		end -- 324
	) -- 324
	root:onKeyDown(function(key) -- 325
		if key == "Space" or key == "Return" then -- 325
			tap() -- 326
			return true -- 326
		end -- 326
		return false -- 327
	end) -- 325
	local acc = 0 -- 331
	local function update(dt) -- 332
		time = time + dt -- 333
		born = born + dt -- 334
		local bob = math.sin(time * 1.5) * 2.4 -- 336
		local sway = typing and math.sin(time * 11) * 1.1 or 0 -- 338
		for k in pairs(faces) do -- 339
			do -- 339
				local sp = faces[k] -- 340
				if not sp.visible then -- 340
					goto __continue51 -- 341
				end -- 341
				sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob) -- 342
			end -- 342
			::__continue51:: -- 342
		end -- 342
		for ____, k in ipairs(markKeys) do -- 344
			local target = k == curMark and 1 or 0 -- 345
			local step = dt / 0.38 -- 346
			if markA[k] < target then -- 346
				markA[k] = math.min(target, markA[k] + step) -- 347
			elseif markA[k] > target then -- 347
				markA[k] = math.max(target, markA[k] - step) -- 348
			end -- 348
			local a = markA[k] -- 349
			for ____, sp in ipairs(marks[k]) do -- 350
				sp.opacity = a -- 350
				sp.visible = a > 0.01 -- 350
			end -- 350
		end -- 350
		if fadeOut > 0 then -- 350
			fadeOut = fadeOut - dt -- 353
			textA = math.max(0, fadeOut / 0.14) -- 354
			do -- 354
				local n = 0 -- 355
				while n < textLen do -- 355
					txChars[n + 1].opacity = textA -- 355
					n = n + 1 -- 355
				end -- 355
			end -- 355
			if fadeOut <= 0 and nextIdx >= 0 then -- 355
				local n = nextIdx -- 357
				nextIdx = -1 -- 358
				showLine(n) -- 359
			end -- 359
			return -- 361
		end -- 361
		if textA < 1 then -- 361
			textA = math.min(1, textA + dt / 0.2) -- 364
			do -- 364
				local n = 0 -- 365
				while n < textLen do -- 365
					txChars[n + 1].opacity = textA -- 365
					n = n + 1 -- 365
				end -- 365
			end -- 365
		end -- 365
		if not typing or idx < 0 then -- 365
			return -- 368
		end -- 368
		typed = typed + dt * 31 -- 369
		if typed >= textLen then -- 369
			finishTyping() -- 370
			return -- 370
		end -- 370
		local n = math.floor(typed) -- 371
		do -- 371
			local k = 0 -- 373
			while k < n do -- 373
				txChars[k + 1].visible = true -- 373
				k = k + 1 -- 373
			end -- 373
		end -- 373
		acc = acc + dt -- 374
	end -- 332
	root:schedule(function(dt) -- 376
		update(dt) -- 376
		return false -- 376
	end) -- 376
	return { -- 378
		root = root, -- 379
		close = function() -- 380
			frame:destroy() -- 380
		end, -- 380
		isDone = function() return state == 2 end -- 381
	} -- 381
end -- 38
return ____exports -- 38