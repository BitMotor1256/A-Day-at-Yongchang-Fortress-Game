-- [ts]: Level5Post.ts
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
	{t = "这堡刚修完那年，寇就到了。全族的人躲进来，一个都没伤着。书上是这么记的。", mark = "yard", face = "wave"}, -- 34
	{t = "在这之前，日子不好过。嘉靖三十一年起，海上一年来好几趟。族里自己凑了乡兵，我祖上王沛、王德，就是那时候没的。", mark = "", face = "dot"}, -- 35
	{t = "后来两个侄子，王叔果和王叔杲，把科举往后推了，回乡下决心修堡。王叔杲连自己的考试都推迟了。", mark = "", face = "curvy"}, -- 36
	{t = "筑城用的钱不是官府出的。族里卖田凑的，七千多两银子。还写了一份请示递上去，请朝廷点头，把巡检司和盐运司都搬进堡里。", mark = "", face = "dot"}, -- 37
	{t = "嘉靖三十七年十一月动工，第二年十一月完工，前后十一个月。你现在看到的这一圈墙，就是十一个月垒起来的。", mark = "", face = "curvy"}, -- 38
	{t = "浙江现存的民间自建抗倭城堡，只剩这一座。官修的卫所到处都有，老百姓自己卖田修的，几乎没有第二座。", mark = "yard", face = "dot"}, -- 39
	{t = "这道门传说被烧过。寇在南门外架火烧了一个多月，门烧断了，冲进去一看——里头还有一道门。就退了。", mark = "opengate", face = "curvy"}, -- 40
	{t = "瓮城咱们算是看完了，感觉怎么样？", mark = "", face = "wave"} -- 41
} -- 41
function ____exports.startLevel5Post(opts, startAt) -- 46
	local onDone = opts.onNext -- 47
	Director.clearColor = C_PAGE -- 48
	local frame = createSceneFrame(0.18) -- 49
	local root = frame.inner -- 50
	local function block(p, x, y, w, h, c, a) -- 53
		local s = Sprite("Image/StartUI/white.png") -- 57
		s.size = Size(w, h) -- 58
		s.anchor = Vec2(0, 1) -- 59
		s.color = c -- 60
		s.opacity = a -- 61
		s.position = Vec2(x, H - y) -- 62
		s:addTo(p) -- 63
		return s -- 64
	end -- 53
	local function img(p, f, x, y, w, h) -- 66
		local s = Sprite(f) -- 67
		s.size = Size(w, h) -- 68
		s.anchor = Vec2(0, 1) -- 69
		s.position = Vec2(x, H - y) -- 70
		s:addTo(p) -- 71
		return s -- 72
	end -- 66
	local function toChars(str) -- 74
		local out = {} -- 75
		local i = 0 -- 76
		while i < #str do -- 76
			local c = __TS__StringCharCodeAt(str, i) -- 78
			local n = 1 -- 79
			if c >= 240 then -- 79
				n = 4 -- 80
			elseif c >= 224 then -- 80
				n = 3 -- 81
			elseif c >= 192 then -- 81
				n = 2 -- 82
			end -- 82
			out[#out + 1] = __TS__StringSubstr(str, i, n) -- 83
			i = i + n -- 84
		end -- 84
		return out -- 86
	end -- 74
	local function label(p, font, size, c, x, y, ax, ls) -- 88
		local lb = Label(((font .. ";") .. tostring(math.floor(size * 2 + 0.5))) .. ";true") -- 92
		lb.color = c -- 93
		lb.anchor = Vec2(ax, 1) -- 94
		lb.scaleX = 0.5 -- 95
		lb.scaleY = 0.5 -- 96
		lb.position = Vec2(x, H - y + size) -- 97
		if ls > 0 then -- 97
			lb.spacing = math.floor(ls * 2 + 0.5) -- 98
		end -- 98
		lb:addTo(p) -- 99
		return lb -- 100
	end -- 88
	playBgm("Audio/bgm_talk.wav") -- 103
	img( -- 106
		root, -- 106
		S .. "lv2_paper.png", -- 106
		0, -- 106
		0, -- 106
		W, -- 106
		H + 4 -- 106
	) -- 106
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
	hd.text = "五 · 瓮城　关后" -- 109
	local SC_X = 120 -- 112
	local SC_Y = 104 -- 112
	local SC_W = 1040 -- 112
	local SC_H = 330 -- 112
	block( -- 113
		root, -- 113
		SC_X + 9, -- 113
		SC_Y + 9, -- 113
		SC_W, -- 113
		SC_H, -- 113
		C_INK, -- 113
		0.9 -- 113
	) -- 113
	img( -- 114
		root, -- 114
		S .. "lv5post_scene.png", -- 114
		SC_X, -- 114
		SC_Y, -- 114
		SC_W, -- 114
		SC_H -- 114
	) -- 114
	block( -- 115
		root, -- 115
		SC_X, -- 115
		SC_Y, -- 115
		SC_W, -- 115
		3, -- 115
		C_INK, -- 115
		1 -- 115
	) -- 115
	block( -- 116
		root, -- 116
		SC_X, -- 116
		SC_Y + SC_H - 3, -- 116
		SC_W, -- 116
		3, -- 116
		C_INK, -- 116
		1 -- 116
	) -- 116
	block( -- 117
		root, -- 117
		SC_X, -- 117
		SC_Y, -- 117
		3, -- 117
		SC_H, -- 117
		C_INK, -- 117
		1 -- 117
	) -- 117
	block( -- 118
		root, -- 118
		SC_X + SC_W - 3, -- 118
		SC_Y, -- 118
		3, -- 118
		SC_H, -- 118
		C_INK, -- 118
		1 -- 118
	) -- 118
	block( -- 119
		root, -- 119
		SC_X - 3, -- 119
		SC_Y - 3, -- 119
		74, -- 119
		30, -- 119
		C_VERM, -- 119
		1 -- 119
	) -- 119
	label( -- 120
		root, -- 120
		FONT_B, -- 120
		17, -- 120
		C_CARD, -- 120
		SC_X + 14, -- 120
		SC_Y + 24, -- 120
		0, -- 120
		1.6 -- 120
	).text = "图一" -- 120
	local markKeys = {"yard", "opengate", "three", "archers"} -- 123
	local marks = {yard = {}, opengate = {}, three = {}, archers = {}} -- 124
	local function mk(k, n) -- 125
		local ____marks_k_0 = marks[k] -- 125
		____marks_k_0[#____marks_k_0 + 1] = n -- 125
	end -- 125
	local function mBlock(k, x, y, w, h, c, al) -- 127
		local sp = block( -- 128
			root, -- 128
			SC_X + x, -- 128
			SC_Y + y, -- 128
			w, -- 128
			h, -- 128
			c, -- 128
			al -- 128
		) -- 128
		mk(k, sp) -- 129
		return sp -- 130
	end -- 127
	local function mFrame(k, x, y, w, h, al) -- 132
		mBlock( -- 133
			k, -- 133
			x, -- 133
			y, -- 133
			w, -- 133
			3, -- 133
			C_VERM, -- 133
			al -- 133
		) -- 133
		mBlock( -- 134
			k, -- 134
			x, -- 134
			y + h - 3, -- 134
			w, -- 134
			3, -- 134
			C_VERM, -- 134
			al -- 134
		) -- 134
		mBlock( -- 135
			k, -- 135
			x, -- 135
			y, -- 135
			3, -- 135
			h, -- 135
			C_VERM, -- 135
			al -- 135
		) -- 135
		mBlock( -- 136
			k, -- 136
			x + w - 3, -- 136
			y, -- 136
			3, -- 136
			h, -- 136
			C_VERM, -- 136
			al -- 136
		) -- 136
	end -- 132
	local function mTip(k, x, y, str, sub) -- 138
		local mainW = #toChars(str) * 23 -- 139
		local subW = #sub > 0 and #toChars(sub) * 16 + 12 or 0 -- 140
		local w = 18 + mainW + subW + 18 -- 141
		mBlock( -- 142
			k, -- 142
			x - 4, -- 142
			y - 4, -- 142
			w + 8, -- 142
			50, -- 142
			C_INK, -- 142
			0.88 -- 142
		) -- 142
		mBlock( -- 143
			k, -- 143
			x, -- 143
			y, -- 143
			w, -- 143
			42, -- 143
			C_CARD, -- 143
			0.99 -- 143
		) -- 143
		mFrame( -- 144
			k, -- 144
			x, -- 144
			y, -- 144
			w, -- 144
			42, -- 144
			1 -- 144
		) -- 144
		local lb = label( -- 145
			root, -- 145
			FONT_B, -- 145
			22, -- 145
			C_TXT, -- 145
			SC_X + x + 16, -- 145
			SC_Y + y + 32, -- 145
			0, -- 145
			0.4 -- 145
		) -- 145
		lb.text = str -- 146
		mk(k, lb) -- 147
		if #sub > 0 then -- 147
			local sb = label( -- 149
				root, -- 149
				FONT_R, -- 149
				15, -- 149
				Color(76, 99, 87, 230), -- 149
				SC_X + x + 16 + mainW + 12, -- 149
				SC_Y + y + 31, -- 149
				0, -- 149
				0.2 -- 149
			) -- 149
			sb.text = sub -- 150
			mk(k, sb) -- 151
		end -- 151
	end -- 138
	mFrame( -- 156
		"yard", -- 156
		424, -- 156
		158, -- 156
		192, -- 156
		152, -- 156
		1 -- 156
	) -- 156
	mTip( -- 157
		"yard", -- 157
		640, -- 157
		196, -- 157
		"瓮城", -- 157
		"主城门外围出来的小院" -- 157
	) -- 157
	mFrame( -- 160
		"opengate", -- 160
		490, -- 160
		262, -- 160
		60, -- 160
		44, -- 160
		1 -- 160
	) -- 160
	local opDn = DrawNode() -- 161
	opDn:addTo(root) -- 162
	local function dashLine(x0, y0, x1, y1) -- 163
		local dx = x1 - x0 -- 164
		local dy = y1 - y0 -- 164
		local len = math.sqrt(dx * dx + dy * dy) -- 165
		local ux = dx / len -- 166
		local uy = dy / len -- 166
		local seg = 8 -- 167
		local gap = 6 -- 167
		do -- 167
			local d = 0 -- 168
			while d + seg < len do -- 168
				opDn:drawSegment( -- 169
					Vec2(SC_X + x0 + ux * d, H - (SC_Y + y0 + uy * d)), -- 170
					Vec2(SC_X + x0 + ux * (d + seg), H - (SC_Y + y0 + uy * (d + seg))), -- 171
					1.2, -- 172
					Color(163, 59, 42, 235) -- 172
				) -- 172
				d = d + (seg + gap) -- 168
			end -- 168
		end -- 168
		local ang = math.atan(uy, ux) + math.pi -- 175
		for ____, sg in ipairs({-1, 1}) do -- 176
			local a2 = ang + sg * 0.42 -- 177
			opDn:drawSegment( -- 178
				Vec2(SC_X + x1, H - (SC_Y + y1)), -- 179
				Vec2( -- 180
					SC_X + x1 + math.cos(a2) * 11, -- 180
					H - (SC_Y + y1 + math.sin(a2) * 11) -- 180
				), -- 180
				1.2, -- 181
				Color(163, 59, 42, 235) -- 181
			) -- 181
		end -- 181
	end -- 163
	dashLine(492, 278, 372, 292) -- 185
	mk("opengate", opDn) -- 186
	mTip( -- 187
		"opengate", -- 187
		300, -- 187
		262, -- 187
		"外门不关死", -- 187
		"放他们进来" -- 187
	) -- 187
	mFrame( -- 190
		"three", -- 190
		424, -- 190
		158, -- 190
		26, -- 190
		152, -- 190
		1 -- 190
	) -- 190
	mFrame( -- 191
		"three", -- 191
		590, -- 191
		158, -- 191
		26, -- 191
		152, -- 191
		1 -- 191
	) -- 191
	mFrame( -- 192
		"three", -- 192
		424, -- 192
		276, -- 192
		192, -- 192
		30, -- 192
		1 -- 192
	) -- 192
	mFrame( -- 193
		"three", -- 193
		494, -- 193
		110, -- 193
		52, -- 193
		60, -- 193
		1 -- 193
	) -- 193
	mTip( -- 194
		"three", -- 194
		646, -- 194
		112, -- 194
		"三面是墙", -- 194
		"主城门还关着" -- 194
	) -- 194
	local arDn = DrawNode() -- 197
	arDn:addTo(root) -- 198
	local function arrowTo(x0, y0, x1, y1) -- 199
		local dx = x1 - x0 -- 200
		local dy = y1 - y0 -- 200
		local len = math.sqrt(dx * dx + dy * dy) -- 201
		local ux = dx / len -- 202
		local uy = dy / len -- 202
		local seg = 9 -- 203
		local gap = 6 -- 203
		do -- 203
			local d = 0 -- 204
			while d + seg < len do -- 204
				arDn:drawSegment( -- 205
					Vec2(SC_X + x0 + ux * d, H - (SC_Y + y0 + uy * d)), -- 206
					Vec2(SC_X + x0 + ux * (d + seg), H - (SC_Y + y0 + uy * (d + seg))), -- 207
					1.2, -- 208
					Color(163, 59, 42, 235) -- 208
				) -- 208
				d = d + (seg + gap) -- 204
			end -- 204
		end -- 204
		local ang = math.atan(uy, ux) + math.pi -- 211
		for ____, sg in ipairs({-1, 1}) do -- 212
			local a2 = ang + sg * 0.42 -- 213
			arDn:drawSegment( -- 214
				Vec2(SC_X + x1, H - (SC_Y + y1)), -- 215
				Vec2( -- 216
					SC_X + x1 + math.cos(a2) * 11, -- 216
					H - (SC_Y + y1 + math.sin(a2) * 11) -- 216
				), -- 216
				1.2, -- 217
				Color(163, 59, 42, 235) -- 217
			) -- 217
		end -- 217
	end -- 199
	arrowTo(440, 190, 512, 226) -- 221
	arrowTo(600, 214, 528, 228) -- 222
	arrowTo(520, 288, 520, 236) -- 223
	mk("archers", arDn) -- 224
	mTip( -- 225
		"archers", -- 225
		126, -- 225
		228, -- 225
		"箭从三面下来", -- 225
		"退不出去" -- 225
	) -- 225
	local textA = 1 -- 229
	local fadeOut = 0 -- 230
	local nextIdx = -1 -- 231
	local curMark = "" -- 232
	local markA = {} -- 233
	for ____, k in ipairs(markKeys) do -- 235
		markA[k] = 0 -- 236
		for ____, sp in ipairs(marks[k]) do -- 237
			sp.visible = false -- 237
			sp.opacity = 0 -- 237
		end -- 237
	end -- 237
	local SAY_X = 120 -- 241
	local SAY_Y = 530 -- 241
	local SAY_W = 744 -- 241
	local SAY_H = 172 -- 241
	block( -- 242
		root, -- 242
		SAY_X + 7, -- 242
		SAY_Y + 7, -- 242
		SAY_W, -- 242
		SAY_H, -- 242
		C_INK, -- 242
		0.94 -- 242
	) -- 242
	block( -- 243
		root, -- 243
		SAY_X, -- 243
		SAY_Y, -- 243
		SAY_W, -- 243
		SAY_H, -- 243
		C_CARD, -- 243
		1 -- 243
	) -- 243
	block( -- 244
		root, -- 244
		SAY_X, -- 244
		SAY_Y, -- 244
		SAY_W, -- 244
		2.5, -- 244
		C_INK, -- 244
		1 -- 244
	) -- 244
	block( -- 245
		root, -- 245
		SAY_X, -- 245
		SAY_Y + SAY_H - 2.5, -- 245
		SAY_W, -- 245
		2.5, -- 245
		C_INK, -- 245
		1 -- 245
	) -- 245
	block( -- 246
		root, -- 246
		SAY_X, -- 246
		SAY_Y, -- 246
		2.5, -- 246
		SAY_H, -- 246
		C_INK, -- 246
		1 -- 246
	) -- 246
	block( -- 247
		root, -- 247
		SAY_X + SAY_W - 2.5, -- 247
		SAY_Y, -- 247
		2.5, -- 247
		SAY_H, -- 247
		C_INK, -- 247
		1 -- 247
	) -- 247
	block( -- 249
		root, -- 249
		136, -- 249
		509, -- 249
		96, -- 249
		34, -- 249
		C_VERM, -- 249
		1 -- 249
	) -- 249
	label( -- 250
		root, -- 250
		FONT_B, -- 250
		17, -- 250
		C_CARD, -- 250
		184, -- 250
		535, -- 250
		0.5, -- 250
		4.2 -- 250
	).text = "王 梓" -- 250
	local TX_SIZE = 32 -- 252
	local TX_STEP = TX_SIZE * 0.78 + 1 -- 252
	local TX_LINE = TX_SIZE + 14 -- 252
	local TX_COLS = math.floor((SAY_W - 68) / TX_STEP) -- 253
	local TX_N = TX_COLS * 3 -- 254
	local txChars = {} -- 255
	do -- 255
		local i = 0 -- 256
		while i < TX_N do -- 256
			local lb = label( -- 257
				root, -- 257
				FONT_R, -- 257
				TX_SIZE, -- 257
				C_INK, -- 257
				156, -- 257
				610, -- 257
				0, -- 257
				0.4 -- 257
			) -- 257
			lb.visible = false -- 258
			txChars[#txChars + 1] = lb -- 259
			i = i + 1 -- 256
		end -- 256
	end -- 256
	local seqLb = label( -- 261
		root, -- 261
		FONT_R, -- 261
		15, -- 261
		Color(76, 99, 87, 190), -- 261
		842, -- 261
		548, -- 261
		1, -- 261
		0 -- 261
	) -- 261
	local tipLb = label( -- 262
		root, -- 262
		FONT_R, -- 262
		16, -- 262
		Color(36, 73, 70, 175), -- 262
		842, -- 262
		690, -- 262
		1, -- 262
		0 -- 262
	) -- 262
	tipLb.text = "点击继续　P 跳过" -- 263
	local cap = label( -- 265
		root, -- 265
		FONT_R, -- 265
		16, -- 265
		Color(76, 99, 87, 210), -- 265
		756, -- 265
		462, -- 265
		1, -- 265
		0.6 -- 265
	) -- 265
	cap.text = "永昌堡 · 东门（俯视示意，上为城内）" -- 266
	block( -- 268
		root, -- 268
		0, -- 268
		700, -- 268
		W, -- 268
		1.5, -- 268
		C_INK, -- 268
		0.5 -- 268
	) -- 268
	local foot = label( -- 269
		root, -- 269
		FONT_R, -- 269
		13, -- 269
		Color(36, 73, 70, 120), -- 269
		120, -- 269
		742, -- 269
		0, -- 269
		1.2 -- 269
	) -- 269
	foot.text = "永昌堡 · 嘉靖四十年 · 五月 · 夜尽" -- 270
	local WZ_X = 1030 -- 273
	local WZ_Y = 404 -- 273
	local WZ_W = 250 -- 273
	local WZ_H = 344 -- 273
	local faces = {} -- 274
	for ____, n in ipairs({ -- 275
		"smile", -- 275
		"laugh", -- 275
		"dot", -- 275
		"wave", -- 275
		"curvy" -- 275
	}) do -- 275
		local sp = img( -- 276
			root, -- 276
			((S .. "face_") .. n) .. ".png", -- 276
			WZ_X, -- 276
			WZ_Y, -- 276
			WZ_W, -- 276
			WZ_H -- 276
		) -- 276
		sp.visible = false -- 277
		faces[n] = sp -- 278
	end -- 278
	local idx = -1 -- 282
	local typed = 0 -- 283
	local textLen = 0 -- 284
	local typing = false -- 285
	local done = false -- 286
	local state = 0 -- 287
	local time = 0 -- 288
	local born = 0 -- 289
	local function showLine(i) -- 291
		idx = i -- 292
		typed = 0 -- 293
		typing = true -- 294
		local L = LINES[i + 1] -- 295
		local chars = toChars(L.t) -- 296
		textLen = math.min(TX_N, #chars) -- 297
		do -- 297
			local n = 0 -- 298
			while n < TX_N do -- 298
				local lb = txChars[n + 1] -- 299
				if n < textLen then -- 299
					local col = n % TX_COLS -- 301
					local row = math.floor(n / TX_COLS) -- 302
					lb.text = chars[n + 1] -- 303
					lb.position = Vec2(156 + col * TX_STEP, H - (610 + row * TX_LINE) + TX_SIZE) -- 304
					lb.visible = false -- 305
				else -- 305
					lb.visible = false -- 307
				end -- 307
				n = n + 1 -- 298
			end -- 298
		end -- 298
		textA = 0 -- 310
		do -- 310
			local n = 0 -- 311
			while n < textLen do -- 311
				txChars[n + 1].opacity = 0 -- 311
				n = n + 1 -- 311
			end -- 311
		end -- 311
		local a = i + 1 -- 312
		seqLb.text = (((a < 10 and "0" or "") .. tostring(a)) .. " / ") .. tostring(#LINES) -- 313
		curMark = L.mark -- 314
		for k in pairs(faces) do -- 315
			faces[k].visible = k == L.face -- 315
		end -- 315
		tipLb.text = i == #LINES - 1 and "点击结束　P 跳过" or "点击继续　P 跳过" -- 316
	end -- 291
	local function finishTyping() -- 319
		typing = false -- 320
		typed = textLen -- 321
		do -- 321
			local n = 0 -- 322
			while n < textLen do -- 322
				txChars[n + 1].visible = true -- 322
				n = n + 1 -- 322
			end -- 322
		end -- 322
	end -- 319
	local function endAll() -- 326
		if state >= 2 then -- 326
			return -- 327
		end -- 327
		state = 2 -- 328
		frame:destroy() -- 329
		onDone() -- 330
	end -- 326
	local function tap() -- 333
		if state ~= 0 then -- 333
			return -- 334
		end -- 334
		if idx < 0 then -- 334
			showLine(0) -- 335
			return -- 335
		end -- 335
		if typing then -- 335
			finishTyping() -- 336
			return -- 336
		end -- 336
		if idx + 1 < #LINES then -- 336
			nextIdx = idx + 1 -- 337
			fadeOut = 0.14 -- 337
			return -- 337
		end -- 337
		if not done then -- 337
			done = true -- 338
			endAll() -- 338
		end -- 338
	end -- 333
	frame.input:onTapped(function() -- 341
		tap() -- 341
		return true -- 341
	end) -- 341
	showLine(startAt ~= nil and startAt or 0) -- 343
	state = 0 -- 344
	bindSkipP( -- 346
		root, -- 346
		function() return born end, -- 346
		function() -- 346
			endAll() -- 346
		end -- 346
	) -- 346
	root:onKeyDown(function(key) -- 347
		if key == "Space" or key == "Return" then -- 347
			tap() -- 348
			return true -- 348
		end -- 348
		return false -- 349
	end) -- 347
	local function update(dt) -- 352
		time = time + dt -- 353
		born = born + dt -- 354
		local bob = math.sin(time * 1.5) * 2.4 -- 355
		local sway = typing and math.sin(time * 11) * 1.1 or 0 -- 356
		for k in pairs(faces) do -- 357
			do -- 357
				local sp = faces[k] -- 358
				if not sp.visible then -- 358
					goto __continue61 -- 359
				end -- 359
				sp.position = Vec2(WZ_X + sway, H - WZ_Y + bob) -- 360
			end -- 360
			::__continue61:: -- 360
		end -- 360
		for ____, k in ipairs(markKeys) do -- 363
			local target = k == curMark and 1 or 0 -- 364
			local step = dt / 0.38 -- 365
			if markA[k] < target then -- 365
				markA[k] = math.min(target, markA[k] + step) -- 366
			elseif markA[k] > target then -- 366
				markA[k] = math.max(target, markA[k] - step) -- 367
			end -- 367
			local a = markA[k] -- 368
			for ____, sp in ipairs(marks[k]) do -- 369
				sp.opacity = a -- 370
				sp.visible = a > 0.01 -- 371
			end -- 371
		end -- 371
		if fadeOut > 0 then -- 371
			fadeOut = fadeOut - dt -- 377
			textA = math.max(0, fadeOut / 0.14) -- 378
			do -- 378
				local n = 0 -- 379
				while n < textLen do -- 379
					txChars[n + 1].opacity = textA -- 379
					n = n + 1 -- 379
				end -- 379
			end -- 379
			if fadeOut <= 0 and nextIdx >= 0 then -- 379
				local n = nextIdx -- 381
				nextIdx = -1 -- 382
				showLine(n) -- 383
			end -- 383
			return -- 385
		end -- 385
		if textA < 1 then -- 385
			textA = math.min(1, textA + dt / 0.2) -- 389
			do -- 389
				local n = 0 -- 390
				while n < textLen do -- 390
					txChars[n + 1].opacity = textA -- 390
					n = n + 1 -- 390
				end -- 390
			end -- 390
		end -- 390
		if not typing or idx < 0 then -- 390
			return -- 393
		end -- 393
		typed = typed + dt * 31 -- 394
		if typed >= textLen then -- 394
			finishTyping() -- 395
			return -- 395
		end -- 395
		local n = math.floor(typed) -- 396
		do -- 396
			local k = 0 -- 397
			while k < n do -- 397
				txChars[k + 1].visible = true -- 397
				k = k + 1 -- 397
			end -- 397
		end -- 397
	end -- 352
	root:schedule(function(dt) -- 399
		update(dt) -- 399
		return false -- 399
	end) -- 399
	return { -- 401
		root = root, -- 402
		close = function() -- 403
			frame:destroy() -- 403
		end, -- 403
		isDone = function() return state == 2 end -- 404
	} -- 404
end -- 46
return ____exports -- 46