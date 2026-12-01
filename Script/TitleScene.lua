-- [ts]: TitleScene.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayForEach = ____lualib.__TS__ArrayForEach -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 7
local App = ____Dora.App -- 8
local Color = ____Dora.Color -- 9
local Director = ____Dora.Director -- 10
local Node = ____Dora.Node -- 12
local Size = ____Dora.Size -- 13
local Sprite = ____Dora.Sprite -- 14
local Vec2 = ____Dora.Vec2 -- 15
local View = ____Dora.View -- 16
local ____Bgm = require("Script.Bgm") -- 19
local playBgm = ____Bgm.playBgm -- 19
local ____Level1Scene = require("Script.Level1Scene") -- 20
local startLevel1 = ____Level1Scene.startLevel1 -- 20
local ____Nav = require("Script.Nav") -- 21
local registerTitle = ____Nav.registerTitle -- 21
local ____Level5PreScene = require("Script.Level5PreScene") -- 22
local startLevel5Pre = ____Level5PreScene.startLevel5Pre -- 22
local ____Level5Play = require("Script.Level5Play") -- 23
local startLevel5Play = ____Level5Play.startLevel5Play -- 23
local ____Level5Result = require("Script.Level5Result") -- 24
local startLevel5Result = ____Level5Result.startLevel5Result -- 24
local ____Level5Post = require("Script.Level5Post") -- 25
local startLevel5Post = ____Level5Post.startLevel5Post -- 25
local W = 1280 -- 27
local H = 804 -- 28
local SHEET = "Image/StartUI/" -- 29
local SHADOW = 6 -- 30
local C_WHITE = Color(255, 255, 255, 255) -- 34
local C_DIM = Color(206, 206, 206, 255) -- 35
local C_INK_SHADOW = Color(34, 53, 47, 235) -- 36
local function toRoot(p) -- 39
	return Vec2(p.x + p.w / 2, H - (p.y + p.h / 2)) -- 40
end -- 39
local function approach(v, target, step) -- 43
	if v < target then -- 43
		return math.min(target, v + step) -- 44
	end -- 44
	if v > target then -- 44
		return math.max(target, v - step) -- 45
	end -- 45
	return v -- 46
end -- 43
local function mixColor(a, b, t) -- 49
	return Color( -- 50
		math.floor(a.r + (b.r - a.r) * t + 0.5), -- 51
		math.floor(a.g + (b.g - a.g) * t + 0.5), -- 52
		math.floor(a.b + (b.b - a.b) * t + 0.5), -- 53
		math.floor(a.a + (b.a - a.a) * t + 0.5) -- 54
	) -- 54
end -- 49
local ENTER_RECT = {x = 104, y = 492, w = 214, h = 68} -- 59
local SELECT_RECT = {x = 104, y = 572, w = 77, h = 44} -- 60
local QUIT_RECT = {x = 172, y = 572, w = 78, h = 44} -- 61
function ____exports.startTitleScene() -- 75
	Director.clearColor = Color(233, 223, 196, 255) -- 76
	local root = Node() -- 78
	root.anchor = Vec2(0.5, 0.5) -- 79
	root.size = Size(W, H) -- 80
	root.position = Vec2(0, 0) -- 81
	root:addTo(Director.ui) -- 82
	local function sprite(file, p) -- 85
		local s = Sprite(SHEET .. file) -- 86
		s.anchor = Vec2(0.5, 0.5) -- 87
		s.size = Size(p.w, p.h) -- 88
		s.position = toRoot(p) -- 89
		s:addTo(root) -- 90
		return s -- 91
	end -- 85
	sprite("bg.png", {x = 0, y = 0, w = 1280, h = 804}) -- 95
	local clouds = sprite("clouds.png", {x = 150, y = 105, w = 806, h = 188}) -- 97
	local birds = sprite("birds.png", {x = 279, y = 200, w = 53, h = 17}) -- 98
	local glow = sprite("glow.png", {x = 627, y = 565, w = 26, h = 135}) -- 99
	local flagFrames = { -- 101
		sprite("flag_0.png", {x = 267, y = 303, w = 656, h = 102}), -- 102
		sprite("flag_1.png", {x = 267, y = 303, w = 656, h = 102}), -- 103
		sprite("flag_2.png", {x = 267, y = 303, w = 656, h = 102}) -- 104
	} -- 104
	__TS__ArrayForEach( -- 106
		flagFrames, -- 106
		function(____, f, i) -- 106
			f.visible = i == 0 -- 106
		end -- 106
	) -- 106
	sprite("side.png", {x = 104, y = 29, w = 14, h = 255}) -- 109
	playBgm("Audio/bgm_talk.wav") -- 111
	local titleChars = { -- 113
		sprite("title_0.png", {x = 141, y = 20, w = 58, h = 56}), -- 114
		sprite("title_1.png", {x = 147, y = 89, w = 49, h = 55}), -- 115
		sprite("title_2.png", {x = 142, y = 156, w = 57, h = 57}), -- 116
		sprite("title_3.png", {x = 141, y = 225, w = 58, h = 55}), -- 117
		sprite("title_4.png", {x = 141, y = 292, w = 58, h = 54}) -- 118
	} -- 118
	local function mkButton(file, p) -- 122
		local sh = Sprite(SHEET .. "white.png") -- 123
		sh.anchor = Vec2(0.5, 0.5) -- 124
		sh.size = Size(p.w, p.h) -- 125
		sh.color = C_INK_SHADOW -- 126
		sh.position = Vec2(p.x + SHADOW + p.w / 2, H - (p.y + SHADOW + p.h / 2)) -- 128
		sh:addTo(root) -- 129
		local panel = sprite(file, p) -- 131
		local base = Vec2(p.x + p.w / 2, H - (p.y + p.h / 2)) -- 132
		return {panel = panel, base = base} -- 133
	end -- 122
	for ____, t in ipairs(titleChars) do -- 137
		t.visible = false -- 137
	end -- 137
	local nameImg = Sprite(SHEET .. "title_name.png") -- 138
	nameImg.anchor = Vec2(0, 1) -- 139
	nameImg.size = Size(174, 236) -- 140
	nameImg.position = Vec2(128, H - 30) -- 141
	nameImg:addTo(root) -- 142
	local bEnter = mkButton("btn_enter.png", ENTER_RECT) -- 144
	local bSelect = { -- 146
		panel = Sprite(SHEET .. "white.png"), -- 146
		base = Vec2(0, 0) -- 146
	} -- 146
	local bQuit = mkButton("btn_quit.png", QUIT_RECT) -- 147
	local panels = {bEnter.panel, bSelect.panel, bQuit.panel} -- 150
	local bases = {bEnter.base, bSelect.base, bQuit.base} -- 151
	local hov = {0, 0, 0} -- 152
	local prs = {0, 0, 0} -- 153
	sprite("hint.png", {x = 104, y = 633, w = 167, h = 12}) -- 155
	sprite("wangzi.png", {x = 869, y = 420, w = 377, h = 384}) -- 156
	local modal = sprite("modal_select.png", {x = 393, y = 174, w = 504, h = 467}) -- 159
	modal.visible = false -- 160
	local input = Node() -- 163
	input.size = Size(W, H) -- 164
	input.anchor = Vec2(0, 0) -- 165
	input.position = Vec2(0, 0) -- 166
	input:addTo(root) -- 167
	input.touchEnabled = true -- 168
	local curScale = 1 -- 170
	local time = 0 -- 171
	local sel = -1 -- 172
	local pressIdx = -1 -- 173
	local pendingIdx = -1 -- 174
	local pendingT = 0 -- 175
	local state = 0 -- 176
	local fade = 0 -- 177
	local exitTimer = 0 -- 178
	local entered = false -- 179
	local enterWait = 0 -- 180
	local cloudY = clouds.position.y -- 183
	local birdY = birds.position.y -- 184
	local cloudHome = clouds.position.x -- 185
	local birdHome = birds.position.x -- 186
	local cloudX = cloudHome -- 187
	local birdX = birdHome -- 188
	local function hitTest(cx, cy) -- 190
		if state ~= 0 then -- 190
			return -1 -- 191
		end -- 191
		local function inRect(r) -- 192
			return cx >= r.x and cx <= r.x + r.w and cy >= r.y and cy <= r.y + r.h -- 193
		end -- 192
		if inRect(ENTER_RECT) then -- 192
			return 0 -- 194
		end -- 194
		if inRect(QUIT_RECT) then -- 194
			return 2 -- 195
		end -- 195
		return -1 -- 196
	end -- 190
	local function toCanvas(lx, ly) -- 199
		return Vec2(lx, H - ly) -- 199
	end -- 199
	local function activate() -- 201
		if state ~= 0 then -- 201
			return -- 202
		end -- 202
		local idx = sel < 0 and 0 or sel -- 203
		if idx == 0 then -- 203
			state = 1 -- 206
			fade = 0 -- 207
		elseif idx == 1 then -- 207
			state = 2 -- 209
			modal.visible = true -- 210
		else -- 210
			state = 3 -- 212
			exitTimer = 0 -- 213
		end -- 213
	end -- 201
	local function trigger() -- 217
		if pendingIdx >= 0 or state ~= 0 then -- 217
			return -- 218
		end -- 218
		local idx = sel < 0 and 0 or sel -- 219
		pressIdx = idx -- 220
		pendingIdx = idx -- 221
		pendingT = 0.1 -- 222
	end -- 217
	local function openLevel5() -- 226
		local openPlay -- 228
		openPlay = function() -- 228
			local p5 -- 229
			p5 = startLevel5Play({ -- 230
				onExit = function() -- 231
					if p5 ~= nil then -- 231
						p5:destroy() -- 232
						p5 = nil -- 232
					end -- 232
				end, -- 231
				onFinish = function(r) -- 234
					if p5 ~= nil then -- 234
						p5:destroy() -- 235
						p5 = nil -- 235
					end -- 235
					startLevel5Result( -- 236
						r, -- 236
						{ -- 236
							onRetry = function() -- 237
								openPlay() -- 237
							end, -- 237
							onNext = function() -- 238
								if not r.won then -- 238
									return -- 240
								end -- 240
								startLevel5Post({onNext = function() -- 241
								end}) -- 242
							end -- 238
						} -- 238
					) -- 238
				end -- 234
			}) -- 234
		end -- 228
		startLevel5Pre(function() -- 249
			openPlay() -- 249
		end) -- 249
	end -- 226
	local function onKey(key) -- 253
		if state == 2 then -- 253
			if key == "Escape" or key == "Return" then -- 253
				state = 0 -- 256
				modal.visible = false -- 257
			end -- 257
			return -- 259
		end -- 259
		if state ~= 0 then -- 259
			if key == "Escape" and state == 1 then -- 259
				state = 0 -- 263
				fade = 0 -- 264
				root.opacity = 1 -- 265
			end -- 265
			return -- 267
		end -- 267
		if key == "Up" or key == "Left" then -- 267
			sel = sel <= 0 and 0 or sel - 1 -- 270
		elseif key == "Down" or key == "Right" then -- 270
			sel = sel < 0 and 0 or (sel + 1) % 3 -- 272
		elseif key == "Return" then -- 272
			trigger() -- 274
		end -- 274
	end -- 253
	root:onKeyDown(onKey) -- 278
	input:onMouseMove(function(touch) -- 280
		if state ~= 0 then -- 280
			return -- 281
		end -- 281
		local c = toCanvas(touch.location.x, touch.location.y) -- 282
		sel = hitTest(c.x, c.y) -- 283
	end) -- 280
	input:onTapped(function(touch) -- 286
		local c = toCanvas(touch.location.x, touch.location.y) -- 287
		if state ~= 0 then -- 287
			return -- 288
		end -- 288
		local hit = hitTest(c.x, c.y) -- 289
		if hit >= 0 then -- 289
			sel = hit -- 291
			trigger() -- 292
		end -- 292
	end) -- 286
	input:onTapBegan(function(touch) -- 296
		if state ~= 0 then -- 296
			return -- 297
		end -- 297
		local c = toCanvas(touch.location.x, touch.location.y) -- 298
		local hit = hitTest(c.x, c.y) -- 299
		if hit >= 0 then -- 299
			sel = hit -- 301
			pressIdx = hit -- 302
		end -- 302
	end) -- 296
	input:onTapEnded(function() -- 306
		pressIdx = -1 -- 306
	end) -- 306
	local flagIdx = 0 -- 309
	local flagAcc = 0 -- 310
	root:schedule(function(dt) -- 312
		time = time + dt -- 313
		local vs = View.size -- 317
		local sContain = math.min(vs.width / W, vs.height / H) -- 318
		local sCover = math.max(vs.width / W, vs.height / H) -- 319
		local s = sContain -- 320
		local offY = 0 -- 321
		if vs.width / vs.height > W / H then -- 321
			local cut = H * sCover - vs.height -- 323
			if cut / vs.height <= 0.15 then -- 323
				s = sCover -- 325
				offY = -cut / 2 -- 326
			end -- 326
		end -- 326
		curScale = s -- 329
		root.scaleX = s -- 330
		root.scaleY = s -- 331
		root.position = Vec2(0, offY) -- 332
		flagAcc = flagAcc + dt -- 335
		if flagAcc >= 0.13 then -- 335
			flagAcc = 0 -- 337
			flagFrames[flagIdx + 1].visible = false -- 338
			flagIdx = (flagIdx + 1) % 3 -- 339
			flagFrames[flagIdx + 1].visible = true -- 340
		end -- 340
		glow.opacity = 0.74 + 0.26 * math.sin(time * 0.9) -- 344
		cloudX = cloudX + dt * 10 -- 347
		if cloudX > cloudHome + W + 420 then -- 347
			cloudX = cloudHome - 900 -- 348
		end -- 348
		clouds.position = Vec2(cloudX, cloudY) -- 349
		birdX = birdX + dt * 16 -- 351
		if birdX > birdHome + W + 60 then -- 351
			birdX = birdHome - 700 -- 352
		end -- 352
		birds.position = Vec2(birdX, birdY) -- 353
		if time < 1.3 then -- 353
			do -- 353
				local i = 0 -- 357
				while i < #titleChars do -- 357
					local k = math.min( -- 358
						1, -- 358
						math.max(0, (time - 0.05 - i * 0.1) / 0.24) -- 358
					) -- 358
					titleChars[i + 1].opacity = k -- 359
					i = i + 1 -- 357
				end -- 357
			end -- 357
		end -- 357
		local hvStep = dt / 0.14 -- 364
		local prStep = dt / 0.08 -- 365
		do -- 365
			local i = 0 -- 366
			while i < #panels do -- 366
				hov[i + 1] = approach(hov[i + 1], state == 0 and sel == i and 1 or 0, hvStep) -- 367
				prs[i + 1] = approach(prs[i + 1], state == 0 and pressIdx == i and 1 or 0, prStep) -- 368
				local h = hov[i + 1] -- 369
				local e = h * h * (3 - 2 * h) -- 370
				local p = prs[i + 1] -- 371
				local off = 3 * e + 2 * p -- 373
				panels[i + 1].position = Vec2(bases[i + 1].x + off, bases[i + 1].y - off) -- 374
				panels[i + 1].color = mixColor(C_WHITE, C_DIM, e * 0.55 + p * 0.35) -- 375
				i = i + 1 -- 366
			end -- 366
		end -- 366
		if pendingIdx >= 0 then -- 366
			pendingT = pendingT - dt -- 380
			if pendingT <= 0 then -- 380
				pendingIdx = -1 -- 382
				pressIdx = -1 -- 383
				activate() -- 384
			end -- 384
		end -- 384
		if state == 1 then -- 384
			fade = math.min(1, fade + dt * 1.2) -- 390
			root.opacity = 1 - fade -- 391
			if fade >= 1 and not entered then -- 391
				enterWait = enterWait + dt -- 394
				if enterWait < 0.32 then -- 394
					return false -- 395
				end -- 395
				entered = true -- 396
				root.visible = false -- 397
				startLevel1() -- 398
				return true -- 399
			end -- 399
		end -- 399
		if state == 3 then -- 399
			exitTimer = exitTimer + dt -- 404
			if exitTimer > 0.4 then -- 404
				App:shutdown() -- 405
			end -- 405
		end -- 405
		return false -- 408
	end) -- 312
	local handle = { -- 411
		select = function(____, index) -- 412
			sel = index -- 412
		end, -- 412
		activate = function() -- 413
			activate() -- 413
		end, -- 413
		keyDown = function(____, key) -- 414
			onKey(key) -- 414
		end, -- 414
		setSelectionFromPoint = function(____, cx, cy) -- 415
			sel = hitTest(cx, cy) -- 416
		end, -- 415
		getState = function() return state end, -- 418
		getSelection = function() return sel end, -- 419
		getFade = function() return fade end, -- 420
		getPortraitHeight = function() return 384 end, -- 421
		isPortraitSized = function() return View.size.height > View.size.width end -- 422
	} -- 422
	registerTitle( -- 426
		root, -- 426
		function() -- 426
			____exports.startTitleScene() -- 426
		end -- 426
	) -- 426
	print("[TitleScene] 切图版启动") -- 428
	return handle -- 429
end -- 75
return ____exports -- 75