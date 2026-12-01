-- [ts]: Level5PreScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSubstr = ____lualib.__TS__StringSubstr -- 1
local ____exports = {} -- 1
local ____SkipKey = require("Script.SkipKey") -- 12
local bindSkipP = ____SkipKey.bindSkipP -- 12
local ____Bgm = require("Script.Bgm") -- 13
local playBgm = ____Bgm.playBgm -- 13
local ____Dora = require("Dora") -- 14
local Color = ____Dora.Color -- 14
local Director = ____Dora.Director -- 14
local DrawNode = ____Dora.DrawNode -- 14
local Label = ____Dora.Label -- 14
local Size = ____Dora.Size -- 14
local Sprite = ____Dora.Sprite -- 14
local Vec2 = ____Dora.Vec2 -- 14
local ____SceneFrame = require("Script.SceneFrame") -- 15
local H = ____SceneFrame.H -- 15
local createSceneFrame = ____SceneFrame.createSceneFrame -- 15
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
local C_MUTE = Color(126, 142, 128, 255) -- 28
local LINES = { -- 33
	{t = "我爷十二岁那年，住在东门边上。夜里躺下，能听见城墙上敲梆子——咚，咚，一夜敲到亮。", mark = "yard", face = "wave"}, -- 34
	{t = "那几年海上来人。倭寇一年来好几趟，抢完就上船，船都藏在外头那些小岛上。", mark = "", face = "dot"}, -- 35
	{t = "东门叫环海门，四个门里它最大。光是门楼就占了七百平方米，门里还藏着暗道和炮窗，东南北三个方向都架着炮。", mark = "yard", face = "curvy"}, -- 36
	{t = "城墙一圈两千六百八十八米，走完快半小时。墙高八米，底座宽将近四米，块石垒的，中间夯土。", mark = "", face = "dot"}, -- 37
	{t = "那天半夜，梆子不敲了。守军没把门关死，只开了半扇，人贴着墙根往两边撤。", mark = "opengate", face = "dot"}, -- 38
	{t = "几十个人挤进来，灯笼火把把小院照得通亮。等最后一个也进来了，背后那扇门「咣」一声合上。", mark = "opengate", face = "curvy"}, -- 39
	{t = "抬头才发现不对——围着的不是街，是墙。三面都是墙，墙上一圈垛口，墙头上全是人。", mark = "three", face = "dot"}, -- 40
	{t = "箭从三面下来。里面的人想走走不掉，想打打不过，只能任人宰割。", mark = "archers", face = "curvy"}, -- 41
	{t = "这地方就叫瓮城。瓮中捉鳖的故事就是这么来的。来，我带你体验一下瓮中捉鳖的感觉。", mark = "yard", face = "laugh"} -- 42
} -- 42
function ____exports.startLevel5Pre(onDone, startAt) -- 46
	Director.clearColor = C_PAGE -- 47
	local frame = createSceneFrame(0.18) -- 48
	local root = frame.inner -- 49
	local function block(p, x, y, w, h, c, a) -- 52
		local s = Sprite("Image/StartUI/white.png") -- 56
		s.size = Size(w, h) -- 57
		s.anchor = Vec2(0, 1) -- 58
		s.color = c -- 59
		s.opacity = a -- 60
		s.position = Vec2(x, H - y) -- 61
		s:addTo(p) -- 62
		return s -- 63
	end -- 52
	local function img(p, f, x, y, w, h) -- 65
		local s = Sprite(f) -- 66
		s.size = Size(w, h) -- 67
		s.anchor = Vec2(0, 1) -- 68
		s.position = Vec2(x, H - y) -- 69
		s:addTo(p) -- 70
		return s -- 71
	end -- 65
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
	playBgm("Audio/bgm_talk.wav") -- 102
	img( -- 105
		root, -- 105
		S .. "lv2_paper.png", -- 105
		0, -- 105
		0, -- 105
		W, -- 105
		H + 4 -- 105
	) -- 105
	block( -- 106
		root, -- 106
		56, -- 106
		44, -- 106
		W - 112, -- 106
		1.5, -- 106
		C_INK, -- 106
		0.55 -- 106
	) -- 106
	local hd = label( -- 107
		root, -- 107
		FONT_B, -- 107
		18, -- 107
		C_INK2, -- 107
		56, -- 107
		68, -- 107
		0, -- 107
		0.4 -- 107
	) -- 107
	hd.text = "五 · 瓮城　关前" -- 108
	local SC_X = 120 -- 111
	local SC_Y = 104 -- 111
	local SC_W = 1040 -- 111
	local SC_H = 330 -- 111
	block( -- 112
		root, -- 112
		SC_X + 9, -- 112
		SC_Y + 9, -- 112
		SC_W, -- 112
		SC_H, -- 112
		C_INK, -- 112
		0.9 -- 112
	) -- 112
	img( -- 113
		root, -- 113
		S .. "lv5_pre_scene.png", -- 113
		SC_X, -- 113
		SC_Y, -- 113
		SC_W, -- 113
		SC_H -- 113
	) -- 113
	block( -- 114
		root, -- 114
		SC_X, -- 114
		SC_Y, -- 114
		SC_W, -- 114
		3, -- 114
		C_INK, -- 114
		1 -- 114
	) -- 114
	block( -- 115
		root, -- 115
		SC_X, -- 115
		SC_Y + SC_H - 3, -- 115
		SC_W, -- 115
		3, -- 115
		C_INK, -- 115
		1 -- 115
	) -- 115
	block( -- 116
		root, -- 116
		SC_X, -- 116
		SC_Y, -- 116
		3, -- 116
		SC_H, -- 116
		C_INK, -- 116
		1 -- 116
	) -- 116
	block( -- 117
		root, -- 117
		SC_X + SC_W - 3, -- 117
		SC_Y, -- 117
		3, -- 117
		SC_H, -- 117
		C_INK, -- 117
		1 -- 117
	) -- 117
	block( -- 118
		root, -- 118
		SC_X - 3, -- 118
		SC_Y - 3, -- 118
		74, -- 118
		30, -- 118
		C_VERM, -- 118
		1 -- 118
	) -- 118
	label( -- 119
		root, -- 119
		FONT_B, -- 119
		17, -- 119
		C_CARD, -- 119
		SC_X + 14, -- 119
		SC_Y + 24, -- 119
		0, -- 119
		1.6 -- 119
	).text = "图一" -- 119
	local markKeys = {"yard", "opengate", "three", "archers"} -- 122
	local marks = {yard = {}, opengate = {}, three = {}, archers = {}} -- 123
	local function mk(k, n) -- 124
		local ____marks_k_0 = marks[k] -- 124
		____marks_k_0[#____marks_k_0 + 1] = n -- 124
	end -- 124
	local function mBlock(k, x, y, w, h, c, al) -- 126
		local sp = block( -- 127
			root, -- 127
			SC_X + x, -- 127
			SC_Y + y, -- 127
			w, -- 127
			h, -- 127
			c, -- 127
			al -- 127
		) -- 127
		mk(k, sp) -- 128
		return sp -- 129
	end -- 126
	local function mFrame(k, x, y, w, h, al) -- 131
		mBlock( -- 132
			k, -- 132
			x, -- 132
			y, -- 132
			w, -- 132
			3, -- 132
			C_VERM, -- 132
			al -- 132
		) -- 132
		mBlock( -- 133
			k, -- 133
			x, -- 133
			y + h - 3, -- 133
			w, -- 133
			3, -- 133
			C_VERM, -- 133
			al -- 133
		) -- 133
		mBlock( -- 134
			k, -- 134
			x, -- 134
			y, -- 134
			3, -- 134
			h, -- 134
			C_VERM, -- 134
			al -- 134
		) -- 134
		mBlock( -- 135
			k, -- 135
			x + w - 3, -- 135
			y, -- 135
			3, -- 135
			h, -- 135
			C_VERM, -- 135
			al -- 135
		) -- 135
	end -- 131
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
		"yard", -- 155
		424, -- 155
		158, -- 155
		192, -- 155
		152, -- 155
		1 -- 155
	) -- 155
	mTip( -- 156
		"yard", -- 156
		640, -- 156
		196, -- 156
		"瓮城", -- 156
		"主城门外围出来的小院" -- 156
	) -- 156
	mFrame( -- 159
		"opengate", -- 159
		490, -- 159
		262, -- 159
		60, -- 159
		44, -- 159
		1 -- 159
	) -- 159
	local opDn = DrawNode() -- 160
	opDn:addTo(root) -- 161
	local function dashLine(x0, y0, x1, y1) -- 162
		local dx = x1 - x0 -- 163
		local dy = y1 - y0 -- 163
		local len = math.sqrt(dx * dx + dy * dy) -- 164
		local ux = dx / len -- 165
		local uy = dy / len -- 165
		local seg = 8 -- 166
		local gap = 6 -- 166
		do -- 166
			local d = 0 -- 167
			while d + seg < len do -- 167
				opDn:drawSegment( -- 168
					Vec2(SC_X + x0 + ux * d, H - (SC_Y + y0 + uy * d)), -- 169
					Vec2(SC_X + x0 + ux * (d + seg), H - (SC_Y + y0 + uy * (d + seg))), -- 170
					1.2, -- 171
					Color(163, 59, 42, 235) -- 171
				) -- 171
				d = d + (seg + gap) -- 167
			end -- 167
		end -- 167
		local ang = math.atan(uy, ux) + math.pi -- 174
		for ____, sg in ipairs({-1, 1}) do -- 175
			local a2 = ang + sg * 0.42 -- 176
			opDn:drawSegment( -- 177
				Vec2(SC_X + x1, H - (SC_Y + y1)), -- 178
				Vec2( -- 179
					SC_X + x1 + math.cos(a2) * 11, -- 179
					H - (SC_Y + y1 + math.sin(a2) * 11) -- 179
				), -- 179
				1.2, -- 180
				Color(163, 59, 42, 235) -- 180
			) -- 180
		end -- 180
	end -- 162
	dashLine(492, 278, 372, 292) -- 184
	mk("opengate", opDn) -- 185
	mTip( -- 186
		"opengate", -- 186
		300, -- 186
		262, -- 186
		"外门不关死", -- 186
		"放他们进来" -- 186
	) -- 186
	mFrame( -- 189
		"three", -- 189
		424, -- 189
		158, -- 189
		26, -- 189
		152, -- 189
		1 -- 189
	) -- 189
	mFrame( -- 190
		"three", -- 190
		590, -- 190
		158, -- 190
		26, -- 190
		152, -- 190
		1 -- 190
	) -- 190
	mFrame( -- 191
		"three", -- 191
		424, -- 191
		276, -- 191
		192, -- 191
		30, -- 191
		1 -- 191
	) -- 191
	mFrame( -- 192
		"three", -- 192
		494, -- 192
		110, -- 192
		52, -- 192
		60, -- 192
		1 -- 192
	) -- 192
	mTip( -- 193
		"three", -- 193
		646, -- 193
		112, -- 193
		"三面是墙", -- 193
		"主城门还关着" -- 193
	) -- 193
	local arDn = DrawNode() -- 196
	arDn:addTo(root) -- 197
	local function arrowTo(x0, y0, x1, y1) -- 198
		local dx = x1 - x0 -- 199
		local dy = y1 - y0 -- 199
		local len = math.sqrt(dx * dx + dy * dy) -- 200
		local ux = dx / len -- 201
		local uy = dy / len -- 201
		local seg = 9 -- 202
		local gap = 6 -- 202
		do -- 202
			local d = 0 -- 203
			while d + seg < len do -- 203
				arDn:drawSegment( -- 204
					Vec2(SC_X + x0 + ux * d, H - (SC_Y + y0 + uy * d)), -- 205
					Vec2(SC_X + x0 + ux * (d + seg), H - (SC_Y + y0 + uy * (d + seg))), -- 206
					1.2, -- 207
					Color(163, 59, 42, 235) -- 207
				) -- 207
				d = d + (seg + gap) -- 203
			end -- 203
		end -- 203
		local ang = math.atan(uy, ux) + math.pi -- 210
		for ____, sg in ipairs({-1, 1}) do -- 211
			local a2 = ang + sg * 0.42 -- 212
			arDn:drawSegment( -- 213
				Vec2(SC_X + x1, H - (SC_Y + y1)), -- 214
				Vec2( -- 215
					SC_X + x1 + math.cos(a2) * 11, -- 215
					H - (SC_Y + y1 + math.sin(a2) * 11) -- 215
				), -- 215
				1.2, -- 216
				Color(163, 59, 42, 235) -- 216
			) -- 216
		end -- 216
	end -- 198
	arrowTo(440, 190, 512, 226) -- 220
	arrowTo(600, 214, 528, 228) -- 221
	arrowTo(520, 288, 520, 236) -- 222
	mk("archers", arDn) -- 223
	mTip( -- 224
		"archers", -- 224
		126, -- 224
		228, -- 224
		"箭从三面下来", -- 224
		"退不出去" -- 224
	) -- 224
	local textA = 1 -- 228
	local fadeOut = 0 -- 229
	local nextIdx = -1 -- 230
	local curMark = "" -- 231
	local markA = {} -- 232
	for ____, k in ipairs(markKeys) do -- 234
		markA[k] = 0 -- 235
		for ____, sp in ipairs(marks[k]) do -- 236
			sp.visible = false -- 236
			sp.opacity = 0 -- 236
		end -- 236
	end -- 236
	local SAY_X = 120 -- 240
	local SAY_Y = 530 -- 240
	local SAY_W = 744 -- 240
	local SAY_H = 172 -- 240
	block( -- 241
		root, -- 241
		SAY_X + 7, -- 241
		SAY_Y + 7, -- 241
		SAY_W, -- 241
		SAY_H, -- 241
		C_INK, -- 241
		0.94 -- 241
	) -- 241
	block( -- 242
		root, -- 242
		SAY_X, -- 242
		SAY_Y, -- 242
		SAY_W, -- 242
		SAY_H, -- 242
		C_CARD, -- 242
		1 -- 242
	) -- 242
	block( -- 243
		root, -- 243
		SAY_X, -- 243
		SAY_Y, -- 243
		SAY_W, -- 243
		2.5, -- 243
		C_INK, -- 243
		1 -- 243
	) -- 243
	block( -- 244
		root, -- 244
		SAY_X, -- 244
		SAY_Y + SAY_H - 2.5, -- 244
		SAY_W, -- 244
		2.5, -- 244
		C_INK, -- 244
		1 -- 244
	) -- 244
	block( -- 245
		root, -- 245
		SAY_X, -- 245
		SAY_Y, -- 245
		2.5, -- 245
		SAY_H, -- 245
		C_INK, -- 245
		1 -- 245
	) -- 245
	block( -- 246
		root, -- 246
		SAY_X + SAY_W - 2.5, -- 246
		SAY_Y, -- 246
		2.5, -- 246
		SAY_H, -- 246
		C_INK, -- 246
		1 -- 246
	) -- 246
	block( -- 248
		root, -- 248
		136, -- 248
		509, -- 248
		96, -- 248
		34, -- 248
		C_VERM, -- 248
		1 -- 248
	) -- 248
	label( -- 249
		root, -- 249
		FONT_B, -- 249
		17, -- 249
		C_CARD, -- 249
		184, -- 249
		535, -- 249
		0.5, -- 249
		4.2 -- 249
	).text = "王 梓" -- 249
	local TX_SIZE = 32 -- 251
	local TX_STEP = TX_SIZE * 0.78 + 1 -- 251
	local TX_LINE = TX_SIZE + 14 -- 251
	local TX_COLS = math.floor((SAY_W - 68) / TX_STEP) -- 252
	local TX_N = TX_COLS * 3 -- 253
	local txChars = {} -- 254
	do -- 254
		local i = 0 -- 255
		while i < TX_N do -- 255
			local lb = label( -- 256
				root, -- 256
				FONT_R, -- 256
				TX_SIZE, -- 256
				C_INK, -- 256
				156, -- 256
				610, -- 256
				0, -- 256
				0.4 -- 256
			) -- 256
			lb.visible = false -- 257
			txChars[#txChars + 1] = lb -- 258
			i = i + 1 -- 255
		end -- 255
	end -- 255
	local seqLb = label( -- 260
		root, -- 260
		FONT_R, -- 260
		15, -- 260
		Color(76, 99, 87, 190), -- 260
		842, -- 260
		548, -- 260
		1, -- 260
		0 -- 260
	) -- 260
	local tipLb = label( -- 261
		root, -- 261
		FONT_R, -- 261
		16, -- 261
		Color(36, 73, 70, 175), -- 261
		842, -- 261
		690, -- 261
		1, -- 261
		0 -- 261
	) -- 261
	tipLb.text = "点击继续　P 跳过" -- 262
	local cap = label( -- 264
		root, -- 264
		FONT_R, -- 264
		16, -- 264
		Color(76, 99, 87, 210), -- 264
		756, -- 264
		462, -- 264
		1, -- 264
		0.6 -- 264
	) -- 264
	cap.text = "永昌堡 · 东门环海门（平面示意）（示意）" -- 265
	block( -- 267
		root, -- 267
		0, -- 267
		700, -- 267
		W, -- 267
		1.5, -- 267
		C_INK, -- 267
		0.5 -- 267
	) -- 267
	local foot = label( -- 268
		root, -- 268
		FONT_R, -- 268
		13, -- 268
		Color(36, 73, 70, 120), -- 268
		120, -- 268
		742, -- 268
		0, -- 268
		1.2 -- 268
	) -- 268
	foot.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 269
	local WZ_X = 1030 -- 272
	local WZ_Y = 404 -- 272
	local WZ_W = 250 -- 272
	local WZ_H = 344 -- 272
	local faces = {} -- 273
	for ____, n in ipairs({ -- 274
		"smile", -- 274
		"laugh", -- 274
		"dot", -- 274
		"wave", -- 274
		"curvy" -- 274
	}) do -- 274
		local sp = img( -- 275
			root, -- 275
			((S .. "face_") .. n) .. ".png", -- 275
			WZ_X, -- 275
			WZ_Y, -- 275
			WZ_W, -- 275
			WZ_H -- 275
		) -- 275
		sp.visible = false -- 276
		faces[n] = sp -- 277
	end -- 277
	local idx = -1 -- 281
	local typed = 0 -- 282
	local textLen = 0 -- 283
	local typing = false -- 284
	local done = false -- 285
	local state = 0 -- 286
	local time = 0 -- 287
	local born = 0 -- 288
	local function showLine(i) -- 290
		idx = i -- 291
		typed = 0 -- 292
		typing = true -- 293
		local L = LINES[i + 1] -- 294
		local chars = toChars(L.t) -- 295
		textLen = math.min(TX_N, #chars) -- 296
		do -- 296
			local n = 0 -- 297
			while n < TX_N do -- 297
				local lb = txChars[n + 1] -- 298
				if n < textLen then -- 298
					local col = n % TX_COLS -- 300
					local row = math.floor(n / TX_COLS) -- 301
					lb.text = chars[n + 1] -- 302
					lb.position = Vec2(156 + col * TX_STEP, H - (610 + row * TX_LINE) + TX_SIZE) -- 303
					lb.visible = false -- 304
				else -- 304
					lb.visible = false -- 306
				end -- 306
				n = n + 1 -- 297
			end -- 297
		end -- 297
		textA = 0 -- 309
		do -- 309
			local n = 0 -- 310
			while n < textLen do -- 310
				txChars[n + 1].opacity = 0 -- 310
				n = n + 1 -- 310
			end -- 310
		end -- 310
		local a = i + 1 -- 311
		seqLb.text = (((a < 10 and "0" or "") .. tostring(a)) .. " / ") .. tostring(#LINES) -- 312
		curMark = L.mark -- 313
		for k in pairs(faces) do -- 314
			faces[k].visible = k == L.face -- 314
		end -- 314
		tipLb.text = i == #LINES - 1 and "点击开始　P 跳过" or "点击继续　P 跳过" -- 315
	end -- 290
	local function finishTyping() -- 318
		typing = false -- 319
		typed = textLen -- 320
		do -- 320
			local n = 0 -- 321
			while n < textLen do -- 321
				txChars[n + 1].visible = true -- 321
				n = n + 1 -- 321
			end -- 321
		end -- 321
	end -- 318
	local function endAll() -- 325
		if state >= 2 then -- 325
			return -- 326
		end -- 326
		state = 2 -- 327
		frame:destroy() -- 328
		onDone() -- 329
	end -- 325
	local function tap() -- 332
		if state ~= 0 then -- 332
			return -- 333
		end -- 333
		if idx < 0 then -- 333
			showLine(0) -- 334
			return -- 334
		end -- 334
		if typing then -- 334
			finishTyping() -- 335
			return -- 335
		end -- 335
		if idx + 1 < #LINES then -- 335
			nextIdx = idx + 1 -- 336
			fadeOut = 0.14 -- 336
			return -- 336
		end -- 336
		if not done then -- 336
			done = true -- 337
			endAll() -- 337
		end -- 337
	end -- 332
	frame.input:onTapped(function() -- 340
		tap() -- 340
		return true -- 340
	end) -- 340
	showLine(startAt ~= nil and startAt or 0) -- 342
	state = 0 -- 343
	bindSkipP( -- 345
		root, -- 345
		function() return born end, -- 345
		function() -- 345
			endAll() -- 345
		end -- 345
	) -- 345
	root:onKeyDown(function(key) -- 346
		if key == "Space" or key == "Return" then -- 346
			tap() -- 347
			return true -- 347
		end -- 347
		return false -- 348
	end) -- 346
	local function update(dt) -- 351
		time = time + dt -- 352
		born = born + dt -- 353
		local bob = math.sin(time * 1.5) * 2.4 -- 354
		local sway = typing and math.sin(time * 11) * 1.1 or 0 -- 355
		for k in pairs(faces) do -- 356
			do -- 356
				local sp = faces[k] -- 357
				if not sp.visible then -- 357
					goto __continue61 -- 358
				end -- 358
				sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob) -- 359
			end -- 359
			::__continue61:: -- 359
		end -- 359
		for ____, k in ipairs(markKeys) do -- 362
			local target = k == curMark and 1 or 0 -- 363
			local step = dt / 0.38 -- 364
			if markA[k] < target then -- 364
				markA[k] = math.min(target, markA[k] + step) -- 365
			elseif markA[k] > target then -- 365
				markA[k] = math.max(target, markA[k] - step) -- 366
			end -- 366
			local a = markA[k] -- 367
			for ____, sp in ipairs(marks[k]) do -- 368
				sp.opacity = a -- 369
				sp.visible = a > 0.01 -- 370
			end -- 370
		end -- 370
		if fadeOut > 0 then -- 370
			fadeOut = fadeOut - dt -- 376
			textA = math.max(0, fadeOut / 0.14) -- 377
			do -- 377
				local n = 0 -- 378
				while n < textLen do -- 378
					txChars[n + 1].opacity = textA -- 378
					n = n + 1 -- 378
				end -- 378
			end -- 378
			if fadeOut <= 0 and nextIdx >= 0 then -- 378
				local n = nextIdx -- 380
				nextIdx = -1 -- 381
				showLine(n) -- 382
			end -- 382
			return -- 384
		end -- 384
		if textA < 1 then -- 384
			textA = math.min(1, textA + dt / 0.2) -- 388
			do -- 388
				local n = 0 -- 389
				while n < textLen do -- 389
					txChars[n + 1].opacity = textA -- 389
					n = n + 1 -- 389
				end -- 389
			end -- 389
		end -- 389
		if not typing or idx < 0 then -- 389
			return -- 392
		end -- 392
		typed = typed + dt * 31 -- 393
		if typed >= textLen then -- 393
			finishTyping() -- 394
			return -- 394
		end -- 394
		local n = math.floor(typed) -- 395
		do -- 395
			local k = 0 -- 396
			while k < n do -- 396
				txChars[k + 1].visible = true -- 396
				k = k + 1 -- 396
			end -- 396
		end -- 396
	end -- 351
	root:schedule(function(dt) -- 398
		update(dt) -- 398
		return false -- 398
	end) -- 398
	return { -- 400
		root = root, -- 401
		close = function() -- 402
			frame:destroy() -- 402
		end, -- 402
		isDone = function() return state == 2 end -- 403
	} -- 403
end -- 46
return ____exports -- 46