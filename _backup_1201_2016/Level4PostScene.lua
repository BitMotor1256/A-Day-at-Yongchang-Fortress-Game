-- [ts]: Level4PostScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSubstr = ____lualib.__TS__StringSubstr -- 1
local ____exports = {} -- 1
local ____SkipKey = require("Script.SkipKey") -- 12
local bindSkipP = ____SkipKey.bindSkipP -- 12
local ____Dora = require("Dora") -- 13
local Color = ____Dora.Color -- 13
local Director = ____Dora.Director -- 13
local Label = ____Dora.Label -- 13
local Size = ____Dora.Size -- 13
local Sprite = ____Dora.Sprite -- 13
local Vec2 = ____Dora.Vec2 -- 13
local ____SceneFrame = require("Script.SceneFrame") -- 14
local H = ____SceneFrame.H -- 14
local createSceneFrame = ____SceneFrame.createSceneFrame -- 14
local ____Bgm = require("Script.Bgm") -- 15
local playBgm = ____Bgm.playBgm -- 15
local W = 1280 -- 17
local S = "Image/StartUI/" -- 18
local FONT_R = "Font/SourceHanSerifSC-Regular.ttf" -- 19
local FONT_B = "Font/SourceHanSerifSC-SemiBold.ttf" -- 20
local C_PAGE = Color(207, 196, 166, 255) -- 22
local C_CARD = Color(252, 247, 232, 255) -- 23
local C_INK = Color(36, 73, 70, 255) -- 24
local C_INK2 = Color(76, 99, 87, 255) -- 25
local C_VERM = Color(163, 59, 42, 255) -- 26
local C_TXT = Color(142, 46, 31, 255) -- 27
local LINES = { -- 32
	{t = "跑得挺快啊你。十二个，一个没落下。", mark = "all", face = "laugh"}, -- 33
	{t = "我爷说他小时候碰上一回。就这个架势，满墙都是火。城底下看的人，腿肚子直转筋。", mark = "count", face = "curvy"}, -- 34
	{t = "其实那火不是给城里看的。给对面那座看的——它瞅见这边冒烟，才跟着冒。", mark = "chain", face = "dot"}, -- 35
	{t = "所以断一座就完了。后面那座等着看呢，看不见，它就不冒——一串全停了。", mark = "chain", face = "dot"}, -- 36
	{t = "这城是嘉靖三十七年修的，修了三年呢。修好以后，倭寇真来过，但没进来。", mark = "dawn", face = "wave"}, -- 37
	{t = "烟传得再快，也快不过两条腿。等它传到城里，咱俩早进去了。接下来，我们去看看瓮城。", mark = "dawn", face = "smile"} -- 38
} -- 38
function ____exports.startLevel4Post(opts) -- 44
	playBgm("Audio/bgm_talk.wav") -- 45
	Director.clearColor = C_PAGE -- 46
	local frame = createSceneFrame(0.18) -- 47
	local root = frame.inner -- 48
	local function block(p, x, y, w, h, c, a) -- 51
		local s = Sprite(S .. "white.png") -- 55
		s.size = Size(w, h) -- 56
		s.anchor = Vec2(0, 1) -- 57
		s.color = c -- 58
		s.opacity = a -- 59
		s.position = Vec2(x, H - y) -- 60
		s:addTo(p) -- 61
		return s -- 62
	end -- 51
	local function img(p, f, x, y, w, h) -- 64
		local s = Sprite(f) -- 65
		s.size = Size(w, h) -- 66
		s.anchor = Vec2(0, 1) -- 67
		s.position = Vec2(x, H - y) -- 68
		s:addTo(p) -- 69
		return s -- 70
	end -- 64
	local function toChars(str) -- 73
		local out = {} -- 74
		local i = 0 -- 75
		while i < #str do -- 75
			local c = __TS__StringCharCodeAt(str, i) -- 77
			local n = 1 -- 78
			if c >= 240 then -- 78
				n = 4 -- 79
			elseif c >= 224 then -- 79
				n = 3 -- 80
			elseif c >= 192 then -- 80
				n = 2 -- 81
			end -- 81
			out[#out + 1] = __TS__StringSubstr(str, i, n) -- 82
			i = i + n -- 83
		end -- 83
		return out -- 85
	end -- 73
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
		S .. "lv2_paper.png", -- 103
		0, -- 103
		0, -- 103
		W, -- 103
		H + 4 -- 103
	) -- 103
	block( -- 104
		root, -- 104
		56, -- 104
		44, -- 104
		W - 112, -- 104
		1.5, -- 104
		C_INK, -- 104
		0.55 -- 104
	) -- 104
	local hd = label( -- 105
		root, -- 105
		FONT_B, -- 105
		18, -- 105
		C_INK2, -- 105
		56, -- 105
		68, -- 105
		0, -- 105
		0.4 -- 105
	) -- 105
	hd.text = "四 · 敌台　关后" -- 106
	local SC_X = 120 -- 109
	local SC_Y = 104 -- 109
	local SC_W = 1040 -- 109
	local SC_H = 330 -- 109
	block( -- 110
		root, -- 110
		SC_X + 9, -- 110
		SC_Y + 9, -- 110
		SC_W, -- 110
		SC_H, -- 110
		C_INK, -- 110
		0.9 -- 110
	) -- 110
	img( -- 111
		root, -- 111
		S .. "lv4_night.png", -- 111
		SC_X, -- 111
		SC_Y, -- 111
		SC_W, -- 111
		SC_H -- 111
	) -- 111
	block( -- 112
		root, -- 112
		SC_X, -- 112
		SC_Y, -- 112
		SC_W, -- 112
		3, -- 112
		C_INK, -- 112
		1 -- 112
	) -- 112
	block( -- 113
		root, -- 113
		SC_X, -- 113
		SC_Y + SC_H - 3, -- 113
		SC_W, -- 113
		3, -- 113
		C_INK, -- 113
		1 -- 113
	) -- 113
	block( -- 114
		root, -- 114
		SC_X, -- 114
		SC_Y, -- 114
		3, -- 114
		SC_H, -- 114
		C_INK, -- 114
		1 -- 114
	) -- 114
	block( -- 115
		root, -- 115
		SC_X + SC_W - 3, -- 115
		SC_Y, -- 115
		3, -- 115
		SC_H, -- 115
		C_INK, -- 115
		1 -- 115
	) -- 115
	block( -- 116
		root, -- 116
		SC_X - 3, -- 116
		SC_Y - 3, -- 116
		74, -- 116
		30, -- 116
		C_VERM, -- 116
		1 -- 116
	) -- 116
	label( -- 117
		root, -- 117
		FONT_B, -- 117
		17, -- 117
		C_CARD, -- 117
		SC_X + 14, -- 117
		SC_Y + 24, -- 117
		0, -- 117
		1.6 -- 117
	).text = "图一" -- 117
	local markKeys = {"all", "count", "chain", "dawn"} -- 121
	local marks = {all = {}, count = {}, chain = {}, dawn = {}} -- 122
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
		"all", -- 155
		424, -- 155
		36, -- 155
		200, -- 155
		118, -- 155
		1 -- 155
	) -- 155
	mTip( -- 156
		"all", -- 156
		640, -- 156
		54, -- 156
		"十二座，全点着了", -- 156
		"一座没断" -- 156
	) -- 156
	mBlock( -- 159
		"count", -- 159
		682, -- 159
		22, -- 159
		250, -- 159
		96, -- 159
		C_INK, -- 159
		0.88 -- 159
	) -- 159
	mBlock( -- 160
		"count", -- 160
		686, -- 160
		26, -- 160
		242, -- 160
		88, -- 160
		C_CARD, -- 160
		0.99 -- 160
	) -- 160
	mFrame( -- 161
		"count", -- 161
		686, -- 161
		26, -- 161
		242, -- 161
		88, -- 161
		1 -- 161
	) -- 161
	local ck = label( -- 162
		root, -- 162
		FONT_B, -- 162
		14, -- 162
		C_VERM, -- 162
		SC_X + 702, -- 162
		SC_Y + 48, -- 162
		0, -- 162
		1.6 -- 162
	) -- 162
	ck.text = "你点着的" -- 163
	mk("count", ck) -- 164
	local cb = label( -- 165
		root, -- 165
		FONT_R, -- 165
		16, -- 165
		C_INK, -- 165
		SC_X + 702, -- 165
		SC_Y + 78, -- 165
		0, -- 165
		0.4 -- 165
	) -- 165
	cb.text = "十二股烟，就是十二句「来了」" -- 166
	mk("count", cb) -- 167
	local cn = label( -- 168
		root, -- 168
		FONT_R, -- 168
		13, -- 168
		Color(126, 142, 128, 255), -- 168
		SC_X + 702, -- 168
		SC_Y + 102, -- 168
		0, -- 168
		0.2 -- 168
	) -- 168
	cn.text = "烧几股，就是来了多少人" -- 169
	mk("count", cn) -- 170
	local function arrow(k, x0, y0, x1, y1) -- 173
		local N = 11 -- 174
		do -- 174
			local i = 0 -- 175
			while i < N do -- 175
				local t0 = i / N -- 176
				local t1 = (i + 0.55) / N -- 176
				local ax = x0 + (x1 - x0) * t0 -- 177
				local ay = y0 + (y1 - y0) * t0 -- 177
				local bx = x0 + (x1 - x0) * t1 -- 178
				local by = y0 + (y1 - y0) * t1 -- 178
				local len = math.sqrt((bx - ax) * (bx - ax) + (by - ay) * (by - ay)) -- 179
				local ang = math.atan(by - ay, bx - ax) -- 180
				mBlock( -- 181
					k, -- 181
					ax, -- 181
					ay, -- 181
					len, -- 181
					3, -- 181
					C_VERM, -- 181
					0.85 -- 181
				) -- 181
				marks[k][#marks[k]].angle = ang * 180 / math.pi -- 182
				i = i + 1 -- 175
			end -- 175
		end -- 175
	end -- 173
	arrow( -- 185
		"chain", -- 185
		150, -- 185
		132, -- 185
		512, -- 185
		96 -- 185
	) -- 185
	arrow( -- 186
		"chain", -- 186
		528, -- 186
		96, -- 186
		896, -- 186
		132 -- 186
	) -- 186
	mTip( -- 187
		"chain", -- 187
		302, -- 187
		250, -- 187
		"一句接一句", -- 187
		"传到城里，援兵才出得动" -- 187
	) -- 187
	mFrame( -- 190
		"dawn", -- 190
		24, -- 190
		16, -- 190
		190, -- 190
		64, -- 190
		1 -- 190
	) -- 190
	mTip( -- 191
		"dawn", -- 191
		118, -- 191
		34, -- 191
		"这一夜守住了", -- 191
		"天快亮了" -- 191
	) -- 191
	local textA = 1 -- 194
	local fadeOut = 0 -- 195
	local nextIdx = -1 -- 196
	local curMark = "" -- 197
	local markA = {} -- 198
	for ____, k in ipairs(markKeys) do -- 200
		markA[k] = 0 -- 201
		for ____, sp in ipairs(marks[k]) do -- 202
			sp.visible = false -- 202
			sp.opacity = 0 -- 202
		end -- 202
	end -- 202
	local SAY_X = 120 -- 206
	local SAY_Y = 530 -- 206
	local SAY_W = 744 -- 206
	local SAY_H = 172 -- 206
	block( -- 207
		root, -- 207
		SAY_X + 7, -- 207
		SAY_Y + 7, -- 207
		SAY_W, -- 207
		SAY_H, -- 207
		C_INK, -- 207
		0.94 -- 207
	) -- 207
	block( -- 208
		root, -- 208
		SAY_X, -- 208
		SAY_Y, -- 208
		SAY_W, -- 208
		SAY_H, -- 208
		C_CARD, -- 208
		1 -- 208
	) -- 208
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
	block( -- 214
		root, -- 214
		136, -- 214
		509, -- 214
		96, -- 214
		34, -- 214
		C_VERM, -- 214
		1 -- 214
	) -- 214
	label( -- 215
		root, -- 215
		FONT_B, -- 215
		17, -- 215
		C_CARD, -- 215
		184, -- 215
		535, -- 215
		0.5, -- 215
		4.2 -- 215
	).text = "王 梓" -- 215
	local TX_SIZE = 32 -- 220
	local TX_STEP = TX_SIZE * 0.78 + 1 -- 220
	local TX_LINE = TX_SIZE + 14 -- 220
	local TX_COLS = math.floor((SAY_W - 68) / TX_STEP) -- 221
	local TX_N = TX_COLS * 3 -- 222
	local txChars = {} -- 223
	do -- 223
		local i = 0 -- 224
		while i < TX_N do -- 224
			local lb = label( -- 225
				root, -- 225
				FONT_R, -- 225
				TX_SIZE, -- 225
				C_INK, -- 225
				156, -- 225
				618, -- 225
				0, -- 225
				0.4 -- 225
			) -- 225
			lb.visible = false -- 226
			txChars[#txChars + 1] = lb -- 227
			i = i + 1 -- 224
		end -- 224
	end -- 224
	local seqLb = label( -- 229
		root, -- 229
		FONT_R, -- 229
		15, -- 229
		Color(76, 99, 87, 190), -- 229
		842, -- 229
		548, -- 229
		1, -- 229
		0 -- 229
	) -- 229
	local tipLb = label( -- 230
		root, -- 230
		FONT_R, -- 230
		16, -- 230
		Color(36, 73, 70, 175), -- 230
		842, -- 230
		690, -- 230
		1, -- 230
		0 -- 230
	) -- 230
	tipLb.text = "点击继续　P 跳过" -- 231
	local cap = label( -- 233
		root, -- 233
		FONT_R, -- 233
		16, -- 233
		Color(76, 99, 87, 210), -- 233
		756, -- 233
		462, -- 233
		1, -- 233
		0.6 -- 233
	) -- 233
	cap.text = "永昌堡 · 城墙上的一夜（示意）" -- 234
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
	foot.text = "永昌堡 · 嘉靖四十年 · 城墙 · 夜" -- 238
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
	local state = 0 -- 255
	local time = 0 -- 256
	local born = 0 -- 257
	local function showLine(i) -- 259
		idx = i -- 260
		typed = 0 -- 261
		typing = true -- 262
		local L = LINES[i + 1] -- 263
		local chars = toChars(L.t) -- 264
		textLen = math.min(TX_N, #chars) -- 265
		do -- 265
			local n = 0 -- 266
			while n < TX_N do -- 266
				local lb = txChars[n + 1] -- 267
				if n < textLen then -- 267
					local col = n % TX_COLS -- 269
					local row = math.floor(n / TX_COLS) -- 270
					lb.text = chars[n + 1] -- 271
					lb.position = Vec2(156 + col * TX_STEP, H - (618 + row * TX_LINE) + TX_SIZE) -- 272
					lb.visible = false -- 273
				else -- 273
					lb.visible = false -- 275
				end -- 275
				n = n + 1 -- 266
			end -- 266
		end -- 266
		textA = 0 -- 278
		do -- 278
			local n = 0 -- 279
			while n < textLen do -- 279
				txChars[n + 1].opacity = 0 -- 279
				n = n + 1 -- 279
			end -- 279
		end -- 279
		local a = i + 1 -- 280
		seqLb.text = (((a < 10 and "0" or "") .. tostring(a)) .. " / 0") .. tostring(#LINES) -- 281
		curMark = L.mark -- 282
		faces.laugh.visible = L.face == "laugh" -- 283
		faces.curvy.visible = L.face == "curvy" -- 284
		faces.dot.visible = L.face == "dot" -- 285
		faces.wave.visible = L.face == "wave" -- 286
		faces.smile.visible = L.face == "smile" -- 287
		tipLb.text = i == #LINES - 1 and "点击收尾　P 跳过" or "点击继续　P 跳过" -- 288
	end -- 259
	local function finishTyping() -- 291
		typing = false -- 292
		typed = textLen -- 293
		do -- 293
			local n = 0 -- 294
			while n < textLen do -- 294
				txChars[n + 1].visible = true -- 294
				n = n + 1 -- 294
			end -- 294
		end -- 294
	end -- 291
	local function endAll() -- 297
		if state >= 2 then -- 297
			return -- 298
		end -- 298
		state = 2 -- 299
		frame:destroy() -- 300
		opts.onDone() -- 301
	end -- 297
	local function tap() -- 304
		if state ~= 0 then -- 304
			return -- 305
		end -- 305
		if idx < 0 then -- 305
			showLine(0) -- 306
			return -- 306
		end -- 306
		if typing then -- 306
			finishTyping() -- 307
			return -- 307
		end -- 307
		if idx + 1 < #LINES then -- 307
			nextIdx = idx + 1 -- 308
			fadeOut = 0.14 -- 308
			return -- 308
		end -- 308
		if not done then -- 308
			done = true -- 309
			endAll() -- 309
		end -- 309
	end -- 304
	frame.input:onTapped(function() -- 312
		tap() -- 312
		return true -- 312
	end) -- 312
	showLine(0) -- 314
	state = 0 -- 315
	bindSkipP( -- 317
		root, -- 317
		function() return born end, -- 317
		function() -- 317
			endAll() -- 317
		end -- 317
	) -- 317
	root:onKeyDown(function(key) -- 318
		if key == "Space" or key == "Return" then -- 318
			tap() -- 319
			return true -- 319
		end -- 319
		return false -- 320
	end) -- 318
	local function update(dt) -- 324
		time = time + dt -- 325
		born = born + dt -- 326
		local bob = math.sin(time * 1.5) * 2.4 -- 327
		local sway = typing and math.sin(time * 11) * 1.1 or 0 -- 328
		for ____, k in ipairs({ -- 329
			"smile", -- 329
			"laugh", -- 329
			"dot", -- 329
			"wave", -- 329
			"curvy" -- 329
		}) do -- 329
			do -- 329
				local sp = faces[k] -- 330
				if not sp.visible then -- 330
					goto __continue52 -- 331
				end -- 331
				sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob) -- 332
			end -- 332
			::__continue52:: -- 332
		end -- 332
		for ____, k in ipairs(markKeys) do -- 334
			local target = k == curMark and 1 or 0 -- 335
			local step = dt / 0.38 -- 336
			if markA[k] < target then -- 336
				markA[k] = math.min(target, markA[k] + step) -- 337
			elseif markA[k] > target then -- 337
				markA[k] = math.max(target, markA[k] - step) -- 338
			end -- 338
			local a = markA[k] -- 339
			for ____, sp in ipairs(marks[k]) do -- 340
				sp.opacity = a -- 341
				sp.visible = a > 0.01 -- 342
			end -- 342
		end -- 342
		if fadeOut > 0 then -- 342
			fadeOut = fadeOut - dt -- 346
			textA = math.max(0, fadeOut / 0.14) -- 347
			do -- 347
				local n = 0 -- 348
				while n < textLen do -- 348
					txChars[n + 1].opacity = textA -- 348
					n = n + 1 -- 348
				end -- 348
			end -- 348
			if fadeOut <= 0 and nextIdx >= 0 then -- 348
				local n2 = nextIdx -- 350
				nextIdx = -1 -- 351
				showLine(n2) -- 352
			end -- 352
			return -- 354
		end -- 354
		if textA < 1 then -- 354
			textA = math.min(1, textA + dt / 0.2) -- 357
			do -- 357
				local n = 0 -- 358
				while n < textLen do -- 358
					txChars[n + 1].opacity = textA -- 358
					n = n + 1 -- 358
				end -- 358
			end -- 358
		end -- 358
		if not typing or idx < 0 then -- 358
			return -- 360
		end -- 360
		typed = typed + dt * 31 -- 361
		if typed >= textLen then -- 361
			finishTyping() -- 362
			return -- 362
		end -- 362
		local n = math.floor(typed) -- 363
		do -- 363
			local k = 0 -- 364
			while k < n do -- 364
				txChars[k + 1].visible = true -- 364
				k = k + 1 -- 364
			end -- 364
		end -- 364
	end -- 324
	root:schedule(function(dt) -- 366
		update(dt) -- 366
		return false -- 366
	end) -- 366
	print("[Level4Post] 关后页（贴图版）") -- 368
	return {destroy = function() -- 369
		frame:destroy() -- 370
	end} -- 370
end -- 44
return ____exports -- 44