-- [ts]: Level3PostScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSubstr = ____lualib.__TS__StringSubstr -- 1
local ____exports = {} -- 1
local ____SkipKey = require("Script.SkipKey") -- 11
local bindSkipP = ____SkipKey.bindSkipP -- 11
local ____Dora = require("Dora") -- 12
local Color = ____Dora.Color -- 12
local Director = ____Dora.Director -- 12
local Label = ____Dora.Label -- 12
local Size = ____Dora.Size -- 12
local Sprite = ____Dora.Sprite -- 12
local Vec2 = ____Dora.Vec2 -- 12
local ____SceneFrame = require("Script.SceneFrame") -- 13
local H = ____SceneFrame.H -- 13
local createSceneFrame = ____SceneFrame.createSceneFrame -- 13
local ____Bgm = require("Script.Bgm") -- 14
local playBgm = ____Bgm.playBgm -- 14
local W = 1280 -- 16
local S = "Image/StartUI/" -- 17
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 18
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 19
local C_PAGE = Color(207, 196, 166, 255) -- 21
local C_CARD = Color(252, 247, 232, 255) -- 22
local C_INK = Color(36, 73, 70, 255) -- 23
local C_INK2 = Color(76, 99, 87, 255) -- 24
local C_VERM = Color(163, 59, 42, 255) -- 25
local C_TXT = Color(142, 46, 31, 255) -- 26
local LINES = { -- 31
	{t = "这座城是嘉靖三十八年修完的。修了十一个月，花了七千多两，钱是王家自己卖田凑的。", mark = "", face = "dot"}, -- 32
	{t = "刚才那道闸，上头是桥，人从桥上过。闸板藏在桥底下，平时看不见。", mark = "gate", face = "wave"}, -- 33
	{t = "水从城外进来，过水门，落进中间这条渠。", mark = "main", face = "dot"}, -- 34
	{t = "这条渠再往两边分，一条小渠管几块田，水就这么一路送到田口。", mark = "", face = "curvy"}, -- 35
	{t = "围城能撑住，靠的不是墙高，是有粮。", mark = "field", face = "dot"}, -- 36
	{t = "堡里留了一百多亩水田。真被围起来，外头的粮一粒也进不来，就靠这些田自己种、自己收。", mark = "field", face = "dot"}, -- 37
	{t = "最怕的不是敌人打进来，是还没打，自己先撑不住。", mark = "cut", face = "dot"}, -- 38
	{t = "倭寇也来过。有一回站在城外看了半晌，看见田是绿的、人还在忙，就退了。", mark = "wall", face = "curvy"}, -- 39
	{t = "田看完了，我接下来带你看看敌台。", mark = "", face = "wave"} -- 40
} -- 40
function ____exports.startLevel3Post(onDone, startAt) -- 43
	playBgm("Audio/bgm_talk.wav") -- 44
	Director.clearColor = C_PAGE -- 45
	local frame = createSceneFrame(0.18) -- 46
	local root = frame.inner -- 47
	local function block(p, x, y, w, h, c, a) -- 50
		local s = Sprite("Image/StartUI/white.png") -- 54
		s.size = Size(w, h) -- 55
		s.anchor = Vec2(0, 1) -- 56
		s.color = c -- 57
		s.opacity = a -- 58
		s.position = Vec2(x, H - y) -- 59
		s:addTo(p) -- 60
		return s -- 61
	end -- 50
	local function img(p, f, x, y, w, h) -- 63
		local s = Sprite(f) -- 64
		s.size = Size(w, h) -- 65
		s.anchor = Vec2(0, 1) -- 66
		s.position = Vec2(x, H - y) -- 67
		s:addTo(p) -- 68
		return s -- 69
	end -- 63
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
	local function label(p, font, size, c, x, y, ax, ls) -- 86
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 90
		lb.color = c -- 91
		lb.anchor = Vec2(ax, 1) -- 92
		lb.scaleX = 0.5 -- 93
		lb.scaleY = 0.5 -- 94
		lb.position = Vec2(x, H - y + size) -- 95
		if ls > 0 then -- 95
			lb.spacing = math.floor(ls * 2 + 0.5) -- 96
		end -- 96
		lb:addTo(p) -- 97
		return lb -- 98
	end -- 86
	img( -- 102
		root, -- 102
		S .. "lv2_paper.png", -- 102
		0, -- 102
		0, -- 102
		W, -- 102
		H + 4 -- 102
	) -- 102
	block( -- 103
		root, -- 103
		56, -- 103
		44, -- 103
		W - 112, -- 103
		1.5, -- 103
		C_INK, -- 103
		0.55 -- 103
	) -- 103
	local hd = label( -- 104
		root, -- 104
		FONT_B, -- 104
		18, -- 104
		C_INK2, -- 104
		56, -- 104
		68, -- 104
		0, -- 104
		0.4 -- 104
	) -- 104
	hd.text = "三 · 引流　关后" -- 105
	local SC_X = 120 -- 108
	local SC_Y = 104 -- 108
	local SC_W = 1040 -- 108
	local SC_H = 330 -- 108
	block( -- 109
		root, -- 109
		SC_X + 9, -- 109
		SC_Y + 9, -- 109
		SC_W, -- 109
		SC_H, -- 109
		C_INK, -- 109
		0.9 -- 109
	) -- 109
	img( -- 110
		root, -- 110
		S .. "lv3_post_scene.png", -- 110
		SC_X, -- 110
		SC_Y, -- 110
		SC_W, -- 110
		SC_H -- 110
	) -- 110
	block( -- 111
		root, -- 111
		SC_X, -- 111
		SC_Y, -- 111
		SC_W, -- 111
		3, -- 111
		C_INK, -- 111
		1 -- 111
	) -- 111
	block( -- 112
		root, -- 112
		SC_X, -- 112
		SC_Y + SC_H - 3, -- 112
		SC_W, -- 112
		3, -- 112
		C_INK, -- 112
		1 -- 112
	) -- 112
	block( -- 113
		root, -- 113
		SC_X, -- 113
		SC_Y, -- 113
		3, -- 113
		SC_H, -- 113
		C_INK, -- 113
		1 -- 113
	) -- 113
	block( -- 114
		root, -- 114
		SC_X + SC_W - 3, -- 114
		SC_Y, -- 114
		3, -- 114
		SC_H, -- 114
		C_INK, -- 114
		1 -- 114
	) -- 114
	block( -- 115
		root, -- 115
		SC_X - 3, -- 115
		SC_Y - 3, -- 115
		74, -- 115
		30, -- 115
		C_VERM, -- 115
		1 -- 115
	) -- 115
	label( -- 116
		root, -- 116
		FONT_B, -- 116
		17, -- 116
		C_CARD, -- 116
		SC_X + 14, -- 116
		SC_Y + 24, -- 116
		0, -- 116
		1.6 -- 116
	).text = "图一" -- 116
	local markKeys = { -- 121
		"gate", -- 121
		"main", -- 121
		"field", -- 121
		"cut", -- 121
		"wall" -- 121
	} -- 121
	local marks = { -- 122
		gate = {}, -- 122
		main = {}, -- 122
		field = {}, -- 122
		cut = {}, -- 122
		wall = {} -- 122
	} -- 122
	local function mk(k, n) -- 123
		local ____marks_k_0 = marks[k] -- 123
		____marks_k_0[#____marks_k_0 + 1] = n -- 123
	end -- 123
	local function mBlock(k, x, y, w, h, c, al) -- 125
		local sp = block( -- 126
			root, -- 126
			SC_X + x, -- 126
			SC_Y + y, -- 126
			w, -- 126
			h, -- 126
			c, -- 126
			al -- 126
		) -- 126
		mk(k, sp) -- 127
		return sp -- 128
	end -- 125
	local function mFrame(k, x, y, w, h, al) -- 130
		mBlock( -- 131
			k, -- 131
			x, -- 131
			y, -- 131
			w, -- 131
			3, -- 131
			C_VERM, -- 131
			al -- 131
		) -- 131
		mBlock( -- 132
			k, -- 132
			x, -- 132
			y + h - 3, -- 132
			w, -- 132
			3, -- 132
			C_VERM, -- 132
			al -- 132
		) -- 132
		mBlock( -- 133
			k, -- 133
			x, -- 133
			y, -- 133
			3, -- 133
			h, -- 133
			C_VERM, -- 133
			al -- 133
		) -- 133
		mBlock( -- 134
			k, -- 134
			x + w - 3, -- 134
			y, -- 134
			3, -- 134
			h, -- 134
			C_VERM, -- 134
			al -- 134
		) -- 134
	end -- 130
	local function mTip(k, x, y, str, sub) -- 137
		local mainW = #toChars(str) * 23 -- 138
		local subW = #sub > 0 and #toChars(sub) * 16 + 12 or 0 -- 139
		local w = 18 + mainW + subW + 18 -- 140
		mBlock( -- 141
			k, -- 141
			x - 4, -- 141
			y - 4, -- 141
			w + 8, -- 141
			50, -- 141
			C_INK, -- 141
			0.88 -- 141
		) -- 141
		mBlock( -- 142
			k, -- 142
			x, -- 142
			y, -- 142
			w, -- 142
			42, -- 142
			C_CARD, -- 142
			0.99 -- 142
		) -- 142
		mFrame( -- 143
			k, -- 143
			x, -- 143
			y, -- 143
			w, -- 143
			42, -- 143
			1 -- 143
		) -- 143
		local lb = label( -- 144
			root, -- 144
			FONT_B, -- 144
			22, -- 144
			C_TXT, -- 144
			SC_X + x + 16, -- 144
			SC_Y + y + 32, -- 144
			0, -- 144
			0.4 -- 144
		) -- 144
		lb.text = str -- 145
		mk(k, lb) -- 146
		if #sub > 0 then -- 146
			local sb = label( -- 148
				root, -- 148
				FONT_R, -- 148
				15, -- 148
				Color(76, 99, 87, 230), -- 148
				SC_X + x + 16 + mainW + 12, -- 148
				SC_Y + y + 31, -- 148
				0, -- 148
				0.2 -- 148
			) -- 148
			sb.text = sub -- 149
			mk(k, sb) -- 150
		end -- 150
	end -- 137
	mFrame( -- 155
		"gate", -- 155
		544, -- 155
		36, -- 155
		160, -- 155
		100, -- 155
		1 -- 155
	) -- 155
	mBlock( -- 156
		"gate", -- 156
		566, -- 156
		96, -- 156
		112, -- 156
		7, -- 156
		C_VERM, -- 156
		1 -- 156
	) -- 156
	mTip( -- 157
		"gate", -- 157
		336, -- 157
		56, -- 157
		"桥在上，闸在下", -- 157
		"同一个门洞" -- 157
	) -- 157
	mFrame( -- 160
		"main", -- 160
		594, -- 160
		104, -- 160
		64, -- 160
		120, -- 160
		1 -- 160
	) -- 160
	mTip( -- 161
		"main", -- 161
		668, -- 161
		116, -- 161
		"水就落在这条渠里", -- 161
		"从水门直贯到底" -- 161
	) -- 161
	mFrame( -- 164
		"field", -- 164
		114, -- 164
		144, -- 164
		390, -- 164
		170, -- 164
		1 -- 164
	) -- 164
	mFrame( -- 165
		"field", -- 165
		514, -- 165
		144, -- 165
		398, -- 165
		170, -- 165
		1 -- 165
	) -- 165
	mTip( -- 166
		"field", -- 166
		138, -- 166
		112, -- 166
		"八块田，一百多亩", -- 166
		"一年两季" -- 166
	) -- 166
	mFrame( -- 169
		"cut", -- 169
		594, -- 169
		104, -- 169
		64, -- 169
		150, -- 169
		1 -- 169
	) -- 169
	mTip( -- 170
		"cut", -- 170
		676, -- 170
		190, -- 170
		"就这一条渠", -- 170
		"闸一落，水也断" -- 170
	) -- 170
	mFrame( -- 173
		"wall", -- 173
		96, -- 173
		70, -- 173
		300, -- 173
		44, -- 173
		1 -- 173
	) -- 173
	mTip( -- 174
		"wall", -- 174
		96, -- 174
		18, -- 174
		"站这儿往下看", -- 174
		"田是绿的，人还在忙" -- 174
	) -- 174
	local textA = 1 -- 178
	local fadeOut = 0 -- 179
	local nextIdx = -1 -- 180
	local curMark = "" -- 181
	local markA = {} -- 182
	for ____, k in ipairs(markKeys) do -- 184
		markA[k] = 0 -- 185
		for ____, sp in ipairs(marks[k]) do -- 186
			sp.visible = false -- 186
			sp.opacity = 0 -- 186
		end -- 186
	end -- 186
	local SAY_X = 120 -- 190
	local SAY_Y = 530 -- 190
	local SAY_W = 744 -- 190
	local SAY_H = 172 -- 190
	block( -- 191
		root, -- 191
		SAY_X + 7, -- 191
		SAY_Y + 7, -- 191
		SAY_W, -- 191
		SAY_H, -- 191
		C_INK, -- 191
		0.94 -- 191
	) -- 191
	block( -- 192
		root, -- 192
		SAY_X, -- 192
		SAY_Y, -- 192
		SAY_W, -- 192
		SAY_H, -- 192
		C_CARD, -- 192
		1 -- 192
	) -- 192
	block( -- 193
		root, -- 193
		SAY_X, -- 193
		SAY_Y, -- 193
		SAY_W, -- 193
		2.5, -- 193
		C_INK, -- 193
		1 -- 193
	) -- 193
	block( -- 194
		root, -- 194
		SAY_X, -- 194
		SAY_Y + SAY_H - 2.5, -- 194
		SAY_W, -- 194
		2.5, -- 194
		C_INK, -- 194
		1 -- 194
	) -- 194
	block( -- 195
		root, -- 195
		SAY_X, -- 195
		SAY_Y, -- 195
		2.5, -- 195
		SAY_H, -- 195
		C_INK, -- 195
		1 -- 195
	) -- 195
	block( -- 196
		root, -- 196
		SAY_X + SAY_W - 2.5, -- 196
		SAY_Y, -- 196
		2.5, -- 196
		SAY_H, -- 196
		C_INK, -- 196
		1 -- 196
	) -- 196
	block( -- 198
		root, -- 198
		136, -- 198
		509, -- 198
		96, -- 198
		34, -- 198
		C_VERM, -- 198
		1 -- 198
	) -- 198
	label( -- 199
		root, -- 199
		FONT_B, -- 199
		17, -- 199
		C_CARD, -- 199
		184, -- 199
		535, -- 199
		0.5, -- 199
		4.2 -- 199
	).text = "王 梓" -- 199
	local TX_SIZE = 32 -- 204
	local TX_STEP = TX_SIZE * 0.78 + 1 -- 204
	local TX_LINE = TX_SIZE + 14 -- 204
	local TX_COLS = math.floor((SAY_W - 68) / TX_STEP) -- 205
	local TX_N = TX_COLS * 3 -- 206
	local txChars = {} -- 207
	do -- 207
		local i = 0 -- 208
		while i < TX_N do -- 208
			local lb = label( -- 209
				root, -- 209
				FONT_R, -- 209
				TX_SIZE, -- 209
				C_INK, -- 209
				156, -- 209
				610, -- 209
				0, -- 209
				0.4 -- 209
			) -- 209
			lb.visible = false -- 210
			txChars[#txChars + 1] = lb -- 211
			i = i + 1 -- 208
		end -- 208
	end -- 208
	local seqLb = label( -- 213
		root, -- 213
		FONT_R, -- 213
		15, -- 213
		Color(76, 99, 87, 190), -- 213
		842, -- 213
		548, -- 213
		1, -- 213
		0 -- 213
	) -- 213
	local tipLb = label( -- 214
		root, -- 214
		FONT_R, -- 214
		16, -- 214
		Color(36, 73, 70, 175), -- 214
		842, -- 214
		690, -- 214
		1, -- 214
		0 -- 214
	) -- 214
	tipLb.text = "点击继续　P 跳过" -- 215
	local cap = label( -- 217
		root, -- 217
		FONT_R, -- 217
		16, -- 217
		Color(76, 99, 87, 210), -- 217
		756, -- 217
		462, -- 217
		1, -- 217
		0.6 -- 217
	) -- 217
	cap.text = "永昌堡 · 城北水田（示意）" -- 218
	block( -- 220
		root, -- 220
		0, -- 220
		700, -- 220
		W, -- 220
		1.5, -- 220
		C_INK, -- 220
		0.5 -- 220
	) -- 220
	local foot = label( -- 221
		root, -- 221
		FONT_R, -- 221
		13, -- 221
		Color(36, 73, 70, 120), -- 221
		120, -- 221
		742, -- 221
		0, -- 221
		1.2 -- 221
	) -- 221
	foot.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 222
	local WZ_X = 1030 -- 225
	local WZ_Y = 404 -- 225
	local WZ_W = 250 -- 225
	local WZ_H = 344 -- 225
	local faces = {} -- 226
	for ____, n in ipairs({ -- 227
		"smile", -- 227
		"laugh", -- 227
		"dot", -- 227
		"wave", -- 227
		"curvy" -- 227
	}) do -- 227
		local sp = img( -- 228
			root, -- 228
			((S .. "face_") .. n) .. ".png", -- 228
			WZ_X, -- 228
			WZ_Y, -- 228
			WZ_W, -- 228
			WZ_H -- 228
		) -- 228
		sp.visible = false -- 229
		faces[n] = sp -- 230
	end -- 230
	local idx = -1 -- 234
	local typed = 0 -- 235
	local textLen = 0 -- 236
	local typing = false -- 237
	local done = false -- 238
	local state = 0 -- 239
	local time = 0 -- 240
	local born = 0 -- 241
	local function showLine(i) -- 243
		idx = i -- 244
		typed = 0 -- 245
		typing = true -- 246
		local L = LINES[i + 1] -- 247
		local chars = toChars(L.t) -- 248
		textLen = math.min(TX_N, #chars) -- 249
		do -- 249
			local n = 0 -- 250
			while n < TX_N do -- 250
				local lb = txChars[n + 1] -- 251
				if n < textLen then -- 251
					local col = n % TX_COLS -- 253
					local row = math.floor(n / TX_COLS) -- 254
					lb.text = chars[n + 1] -- 255
					lb.position = Vec2(156 + col * TX_STEP, H - (610 + row * TX_LINE) + TX_SIZE) -- 256
					lb.visible = false -- 257
				else -- 257
					lb.visible = false -- 259
				end -- 259
				n = n + 1 -- 250
			end -- 250
		end -- 250
		textA = 0 -- 262
		do -- 262
			local n = 0 -- 263
			while n < textLen do -- 263
				txChars[n + 1].opacity = 0 -- 263
				n = n + 1 -- 263
			end -- 263
		end -- 263
		local a = i + 1 -- 264
		seqLb.text = (((a < 10 and "0" or "") .. tostring(a)) .. " / ") .. tostring(#LINES) -- 265
		curMark = L.mark -- 266
		for k in pairs(faces) do -- 267
			faces[k].visible = k == L.face -- 267
		end -- 267
		tipLb.text = i == #LINES - 1 and "点击收尾　P 跳过" or "点击继续　P 跳过" -- 268
	end -- 243
	local function finishTyping() -- 271
		typing = false -- 272
		typed = textLen -- 273
		do -- 273
			local n = 0 -- 274
			while n < textLen do -- 274
				txChars[n + 1].visible = true -- 274
				n = n + 1 -- 274
			end -- 274
		end -- 274
	end -- 271
	local function endAll() -- 277
		if state >= 2 then -- 277
			return -- 278
		end -- 278
		state = 2 -- 279
		frame:destroy() -- 280
		onDone() -- 281
	end -- 277
	local function tap() -- 284
		if state ~= 0 then -- 284
			return -- 285
		end -- 285
		if idx < 0 then -- 285
			showLine(0) -- 286
			return -- 286
		end -- 286
		if typing then -- 286
			finishTyping() -- 287
			return -- 287
		end -- 287
		if idx + 1 < #LINES then -- 287
			nextIdx = idx + 1 -- 288
			fadeOut = 0.14 -- 288
			return -- 288
		end -- 288
		if not done then -- 288
			done = true -- 289
			endAll() -- 289
		end -- 289
	end -- 284
	frame.input:onTapped(function() -- 292
		tap() -- 292
		return true -- 292
	end) -- 292
	showLine(startAt ~= nil and startAt or 0) -- 294
	state = 0 -- 295
	bindSkipP( -- 297
		root, -- 297
		function() return born end, -- 297
		function() -- 297
			endAll() -- 297
		end -- 297
	) -- 297
	root:onKeyDown(function(key) -- 298
		if key == "Space" or key == "Return" then -- 298
			tap() -- 299
			return true -- 299
		end -- 299
		return false -- 300
	end) -- 298
	local function update(dt) -- 304
		time = time + dt -- 305
		born = born + dt -- 306
		local bob = math.sin(time * 1.5) * 2.4 -- 307
		local sway = typing and math.sin(time * 11) * 1.1 or 0 -- 308
		for k in pairs(faces) do -- 309
			do -- 309
				local sp = faces[k] -- 310
				if not sp.visible then -- 310
					goto __continue51 -- 311
				end -- 311
				sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob) -- 312
			end -- 312
			::__continue51:: -- 312
		end -- 312
		for ____, k in ipairs(markKeys) do -- 315
			local target = k == curMark and 1 or 0 -- 316
			local step = dt / 0.38 -- 317
			if markA[k] < target then -- 317
				markA[k] = math.min(target, markA[k] + step) -- 318
			elseif markA[k] > target then -- 318
				markA[k] = math.max(target, markA[k] - step) -- 319
			end -- 319
			local a = markA[k] -- 320
			for ____, sp in ipairs(marks[k]) do -- 321
				sp.opacity = a -- 322
				sp.visible = a > 0.01 -- 323
			end -- 323
		end -- 323
		if fadeOut > 0 then -- 323
			fadeOut = fadeOut - dt -- 329
			textA = math.max(0, fadeOut / 0.14) -- 330
			do -- 330
				local n = 0 -- 331
				while n < textLen do -- 331
					txChars[n + 1].opacity = textA -- 331
					n = n + 1 -- 331
				end -- 331
			end -- 331
			if fadeOut <= 0 and nextIdx >= 0 then -- 331
				local n = nextIdx -- 333
				nextIdx = -1 -- 334
				showLine(n) -- 335
			end -- 335
			return -- 337
		end -- 337
		if textA < 1 then -- 337
			textA = math.min(1, textA + dt / 0.2) -- 341
			do -- 341
				local n = 0 -- 342
				while n < textLen do -- 342
					txChars[n + 1].opacity = textA -- 342
					n = n + 1 -- 342
				end -- 342
			end -- 342
		end -- 342
		if not typing or idx < 0 then -- 342
			return -- 345
		end -- 345
		typed = typed + dt * 31 -- 346
		if typed >= textLen then -- 346
			finishTyping() -- 347
			return -- 347
		end -- 347
		local n = math.floor(typed) -- 348
		do -- 348
			local k = 0 -- 349
			while k < n do -- 349
				txChars[k + 1].visible = true -- 349
				k = k + 1 -- 349
			end -- 349
		end -- 349
	end -- 304
	root:schedule(function(dt) -- 351
		update(dt) -- 351
		return false -- 351
	end) -- 351
	return { -- 353
		root = root, -- 354
		close = function() -- 355
			frame:destroy() -- 355
		end, -- 355
		isDone = function() return state == 2 end -- 356
	} -- 356
end -- 43
return ____exports -- 43