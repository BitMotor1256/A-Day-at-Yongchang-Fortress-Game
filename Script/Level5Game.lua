-- [ts]: Level5Game.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayEvery = ____lualib.__TS__ArrayEvery -- 1
local __TS__ArraySplice = ____lualib.__TS__ArraySplice -- 1
local __TS__ArrayFind = ____lualib.__TS__ArrayFind -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local ____exports = {} -- 1
local endRun -- 1
local ____Dora = require("Dora") -- 1
local Audio = ____Dora.Audio -- 1
local ____Level5Canvas = require("Script.Level5Canvas") -- 5
local CELL = ____Level5Canvas.CELL -- 5
local COLS = ____Level5Canvas.COLS -- 5
local ROWS = ____Level5Canvas.ROWS -- 5
local FX = ____Level5Canvas.FX -- 5
local FY = ____Level5Canvas.FY -- 5
local FW = ____Level5Canvas.FW -- 5
local WALL_Y = ____Level5Canvas.WALL_Y -- 5
local BWALK = ____Level5Canvas.BWALK -- 5
local BW = ____Level5Canvas.BW -- 5
function endRun(S, won) -- 357
	if S.done then -- 357
		return -- 358
	end -- 358
	S.done = true -- 359
	S.won = won -- 359
end -- 359
local function clamp(v, a, b) -- 7
	return v < a and a or (v > b and b or v) -- 7
end -- 7
local DROP_CHANCE = 0.12 -- 10
local DROP_PITY = 6 -- 11
local SAPPERS = {every = 9, spd = 2.4, max = 2} -- 12
local BULLET_SPD = 250 -- 13
local SHOOT_LO = 2.6 -- 14
local SHOOT_HI = 5.2 -- 14
local FIRE_CD = 0.26 -- 15
local ARROW_SPD = 620 -- 16
local WAVES = {{ -- 17
	n = 30, -- 18
	spd = 108, -- 18
	rocks = 20, -- 18
	ref = 4, -- 18
	batch = 6, -- 18
	walls = 4 -- 18
}, { -- 18
	n = 45, -- 19
	spd = 120, -- 19
	rocks = 26, -- 19
	ref = 3.4, -- 19
	batch = 8, -- 19
	walls = 7 -- 19
}, { -- 19
	n = 270, -- 20
	spd = 132, -- 20
	rocks = 32, -- 20
	ref = 2.5, -- 20
	batch = 24, -- 20
	walls = 10 -- 20
}} -- 20
local FIRST_BATCH = 26 -- 22
local DOWN_ROWS = 2 -- 23
function ____exports.newGame() -- 54
	return { -- 55
		wave = 0, -- 56
		hp = 24, -- 56
		hearts = 5, -- 56
		kills = 0, -- 56
		shots = 0, -- 56
		t = 0, -- 56
		worms = {}, -- 57
		rocks = {}, -- 57
		arrows = {}, -- 57
		bullets = {}, -- 57
		sappers = {}, -- 57
		items = {}, -- 57
		fx = {}, -- 57
		siege = {}, -- 57
		arch = 1, -- 58
		cool = {0}, -- 58
		drag = -1, -- 58
		dragT = 0, -- 58
		archerT = FX + FW * 0.3, -- 59
		dropGap = 0, -- 60
		rockGap = 0, -- 60
		lastKind = "", -- 60
		sapT = SAPPERS.every, -- 61
		refT = WAVES[1].ref, -- 61
		left = 0, -- 61
		hurtT = 0, -- 61
		buff = {atk = 0, spd = 0, range = 0, shield = 0}, -- 62
		buffT = {atk = 0, spd = 0, range = 0, shield = 0}, -- 63
		trans = nil, -- 64
		done = false, -- 64
		won = false, -- 64
		failKind = "", -- 64
		gateCool = 0, -- 64
		siegeT = 0, -- 64
		gateHit = 0 -- 64
	} -- 64
end -- 54
function ____exports.archPos(S) -- 69
	return {x = S.archerT, y = WALL_Y + BWALK / 2} -- 70
end -- 69
function ____exports.projectToWall(S, px) -- 72
	S.archerT = clamp(px, FX + 14, FX + FW - 14) -- 73
end -- 72
function ____exports.wormSpeed(S, w) -- 77
	local base = WAVES[S.wave + 1].spd -- 78
	local k = clamp(1 - #w.cells / 24, 0, 1) -- 79
	return base * (1 + k * 0.5) -- 80
end -- 77
local function makeWormCells(n, dir, row) -- 82
	n = math.min(n, COLS - 2) -- 83
	local cells = {} -- 84
	do -- 84
		local i = 0 -- 85
		while i < n do -- 85
			local cx = dir > 0 and n - 1 - i or COLS - n + i -- 86
			cells[#cells + 1] = {cx = cx, cy = row, ox = cx, oy = row} -- 87
			i = i + 1 -- 85
		end -- 85
	end -- 85
	return cells -- 89
end -- 82
local function makeWorm(n, dir, row) -- 91
	return { -- 92
		cells = makeWormCells(n, dir, row), -- 93
		dir = dir, -- 93
		timer = 0, -- 93
		k = 1, -- 93
		step = CELL / 40, -- 93
		shootT = SHOOT_LO + math.random() * (SHOOT_HI - SHOOT_LO) -- 94
	} -- 94
end -- 91
local function rockAtCell(S, c, r) -- 97
	for ____, k in ipairs(S.rocks) do -- 98
		if k.c == c and k.r == r then -- 98
			return k -- 98
		end -- 98
	end -- 98
	return nil -- 99
end -- 97
local function rockAt(S, c, r) -- 101
	for ____, k in ipairs(S.rocks) do -- 102
		if k.c == c and k.r == r then -- 102
			return true -- 102
		end -- 102
	end -- 102
	return false -- 103
end -- 101
local function takenByOther(S, worm, cx, cy) -- 105
	for ____, w in ipairs(S.worms) do -- 106
		do -- 106
			if w == worm then -- 106
				goto __continue20 -- 107
			end -- 107
			for ____, c in ipairs(w.cells) do -- 108
				if c.cx == cx and c.cy == cy then -- 108
					return true -- 108
				end -- 108
			end -- 108
		end -- 108
		::__continue20:: -- 108
	end -- 108
	return false -- 110
end -- 105
function ____exports.cellXY(S, w, c) -- 112
	local k = w.k == nil and 1 or w.k -- 113
	return {x = FX + (c.ox + (c.cx - c.ox) * k) * CELL + CELL / 2, y = FY + (c.oy + (c.cy - c.oy) * k) * CELL + CELL / 2} -- 114
end -- 112
local function stepWorm(S, worm) -- 120
	local cells = worm.cells -- 121
	if #cells == 0 then -- 121
		return -- 122
	end -- 122
	local h = cells[1] -- 123
	if worm.lastRow == h.cy then -- 123
		worm.stuck = (worm.stuck or 0) + 1 -- 125
	else -- 125
		worm.lastRow = h.cy -- 126
		worm.stuck = 0 -- 126
	end -- 126
	if (worm.stuck or 0) >= 8 and h.cy < ROWS - 1 then -- 126
		worm.stuck = 0 -- 128
		local v = rockAtCell(S, h.cx, h.cy + 1) -- 129
		if v == nil then -- 129
			v = rockAtCell(S, h.cx, h.cy + 2) -- 130
		end -- 130
		if v == nil then -- 130
			v = rockAtCell(S, h.cx + worm.dir, h.cy) -- 131
		end -- 131
		if v ~= nil then -- 131
			S.rocks = __TS__ArrayFilter( -- 133
				S.rocks, -- 133
				function(____, k) return k ~= v end -- 133
			) -- 133
			local ____S_fx_0 = S.fx -- 133
			____S_fx_0[#____S_fx_0 + 1] = { -- 134
				t = "撞", -- 134
				x = FX + v.c * CELL + CELL / 2, -- 134
				y = FY + v.r * CELL, -- 134
				age = 0, -- 134
				life = 0.5, -- 134
				s = 26 -- 134
			} -- 134
		else -- 134
			for ____, c in ipairs(cells) do -- 136
				c.cy = math.min(ROWS - 1, c.cy + 1) -- 136
			end -- 136
			worm.lastRow = h.cy -- 137
		end -- 137
	end -- 137
	local nx = h.cx + worm.dir -- 141
	local inField = nx >= 0 and nx < COLS -- 142
	local rk = rockAtCell(S, nx, h.cy) -- 143
	local blocked = not inField or rk ~= nil or takenByOther(S, worm, nx, h.cy) -- 144
	if rk ~= nil and rk.poison then -- 144
		for ____, c in ipairs(cells) do -- 147
			c.ox = c.cx -- 147
			c.oy = c.cy -- 147
		end -- 147
		do -- 147
			local i = #cells - 1 -- 148
			while i > 0 do -- 148
				cells[i + 1].cx = cells[i].ox -- 148
				cells[i + 1].cy = cells[i].oy -- 148
				i = i - 1 -- 148
			end -- 148
		end -- 148
		h.cy = h.cy + 1 -- 149
		local ____S_fx_1 = S.fx -- 149
		____S_fx_1[#____S_fx_1 + 1] = { -- 150
			t = "焦", -- 150
			x = FX + h.cx * CELL + CELL / 2, -- 150
			y = FY + h.cy * CELL, -- 150
			age = 0, -- 150
			life = 0.5, -- 150
			s = 24 -- 150
		} -- 150
		if h.cy >= ROWS - 1 then -- 150
			local ____S_siege_2 = S.siege -- 150
			____S_siege_2[#____S_siege_2 + 1] = {c = h.cx, hit = 0} -- 153
			local ____S_fx_3 = S.fx -- 153
			____S_fx_3[#____S_fx_3 + 1] = { -- 154
				t = "落", -- 154
				x = FX + h.cx * CELL + CELL / 2, -- 154
				y = WALL_Y - 8, -- 154
				age = 0, -- 154
				life = 0.5, -- 154
				s = 24 -- 154
			} -- 154
			table.remove(worm.cells, 1) -- 155
		end -- 155
		return -- 157
	end -- 157
	if not blocked then -- 157
		for ____, c in ipairs(cells) do -- 161
			c.ox = c.cx -- 161
			c.oy = c.cy -- 161
		end -- 161
		do -- 161
			local i = #cells - 1 -- 162
			while i > 0 do -- 162
				cells[i + 1].cx = cells[i].ox -- 162
				cells[i + 1].cy = cells[i].oy -- 162
				i = i - 1 -- 162
			end -- 162
		end -- 162
		h.cx = nx -- 163
		return -- 164
	end -- 164
	for ____, c in ipairs(cells) do -- 167
		c.ox = c.cx -- 167
		c.oy = c.cy -- 167
	end -- 167
	local function rowBusy(dd) -- 168
		local target = h.cy + dd -- 169
		if target >= ROWS then -- 169
			return true -- 170
		end -- 170
		for ____, o in ipairs(S.worms) do -- 171
			do -- 171
				if o == worm then -- 171
					goto __continue54 -- 172
				end -- 172
				for ____, c in ipairs(o.cells) do -- 173
					if c.cy == target then -- 173
						return true -- 173
					end -- 173
				end -- 173
			end -- 173
			::__continue54:: -- 173
		end -- 173
		return false -- 175
	end -- 168
	local function shiftOk(dd) -- 177
		local ny = h.cy + dd -- 178
		if ny >= ROWS or rowBusy(dd) then -- 178
			return false -- 179
		end -- 179
		return not rockAt(S, h.cx, ny) and not takenByOther(S, worm, h.cx, ny) -- 180
	end -- 177
	local d = 0 -- 182
	if shiftOk(DOWN_ROWS) then -- 182
		d = DOWN_ROWS -- 183
	elseif shiftOk(1) then -- 183
		d = 1 -- 184
	end -- 184
	if d == 0 then -- 184
		if h.cy + 1 >= ROWS - 1 then -- 184
			local ____S_siege_4 = S.siege -- 184
			____S_siege_4[#____S_siege_4 + 1] = {c = h.cx, hit = 0} -- 187
			local ____S_fx_5 = S.fx -- 187
			____S_fx_5[#____S_fx_5 + 1] = { -- 188
				t = "落", -- 188
				x = FX + h.cx * CELL + CELL / 2, -- 188
				y = WALL_Y - 8, -- 188
				age = 0, -- 188
				life = 0.5, -- 188
				s = 24 -- 188
			} -- 188
			table.remove(worm.cells, 1) -- 189
			return -- 190
		end -- 190
		worm.dir = -worm.dir -- 192
		return -- 193
	end -- 193
	for ____, c in ipairs(cells) do -- 195
		c.cy = c.cy + d -- 195
	end -- 195
	worm.dir = -worm.dir -- 196
end -- 120
local function hitGate(S) -- 199
	if S.buff.shield > 0 then -- 199
		local ____S_buff_6, ____shield_7 = S.buff, "shield" -- 199
		____S_buff_6[____shield_7] = ____S_buff_6[____shield_7] - 1 -- 201
		local ____S_fx_8 = S.fx -- 201
		____S_fx_8[#____S_fx_8 + 1] = { -- 202
			t = "盾", -- 202
			x = FX + FW / 2, -- 202
			y = WALL_Y - 10, -- 202
			age = 0, -- 202
			life = 0.6, -- 202
			s = 30 -- 202
		} -- 202
	else -- 202
		S.hp = S.hp - 1 -- 204
		S.failKind = "gate" -- 205
		if S.hp <= 0 then -- 205
			endRun(S, false) -- 206
		end -- 206
	end -- 206
	local ____S_fx_9 = S.fx -- 206
	____S_fx_9[#____S_fx_9 + 1] = { -- 208
		t = "破", -- 208
		x = FX + FW / 2, -- 208
		y = WALL_Y - 10, -- 208
		age = 0, -- 208
		life = 0.7, -- 208
		s = 30 -- 208
	} -- 208
end -- 199
local function hitCell(S, w, ci, vertical) -- 211
	if w.cells[ci + 1] == nil then -- 211
		return -- 212
	end -- 212
	local c = w.cells[ci + 1] -- 213
	local p = ____exports.cellXY(S, w, c) -- 214
	S.kills = S.kills + 1 -- 215
	S.dropGap = S.dropGap + 1 -- 216
	if math.random() < DROP_CHANCE or S.dropGap >= DROP_PITY then -- 216
		S.dropGap = 0 -- 218
		local pool = __TS__ArrayFilter( -- 219
			{"atk", "spd", "range", "shield"}, -- 219
			function(____, k) return k ~= S.lastKind end -- 219
		) -- 219
		local kind = pool[math.floor(math.random() * #pool) + 1] -- 220
		S.lastKind = kind -- 221
		local ____S_items_10 = S.items -- 221
		____S_items_10[#____S_items_10 + 1] = { -- 222
			x = p.x, -- 222
			y = p.y, -- 222
			vy = 170, -- 222
			kind = kind, -- 222
			life = 10 -- 222
		} -- 222
	end -- 222
	if #S.rocks < 44 and not __TS__ArraySome( -- 222
		S.rocks, -- 224
		function(____, k) return k.c == c.cx and k.r == c.cy end -- 224
	) then -- 224
		local ____S_rocks_11 = S.rocks -- 224
		____S_rocks_11[#____S_rocks_11 + 1] = { -- 225
			c = c.cx, -- 225
			r = c.cy, -- 225
			hp = 4, -- 225
			max = 4, -- 225
			poison = false -- 225
		} -- 225
	end -- 225
	local tail = __TS__ArraySlice(w.cells, ci + 1) -- 227
	w.cells = __TS__ArraySlice(w.cells, 0, ci) -- 228
	if vertical and #w.cells > 0 then -- 228
		local canUp = __TS__ArrayEvery( -- 230
			w.cells, -- 230
			function(____, g) return g.cy >= 1 end -- 230
		) and not __TS__ArraySome( -- 230
			w.cells, -- 231
			function(____, g) return rockAt(S, g.cx, g.cy - 1) or takenByOther(S, w, g.cx, g.cy - 1) end -- 231
		) -- 231
		if canUp then -- 231
			for ____, g in ipairs(w.cells) do -- 233
				g.cy = g.cy - 1 -- 233
				g.oy = g.cy -- 233
				g.ox = g.cx -- 233
			end -- 233
			local ____S_fx_12 = S.fx -- 233
			____S_fx_12[#____S_fx_12 + 1] = { -- 234
				t = "退", -- 234
				x = p.x, -- 234
				y = p.y - 22, -- 234
				age = 0, -- 234
				life = 0.45, -- 234
				s = 20 -- 234
			} -- 234
		end -- 234
	end -- 234
	if #tail > 0 then -- 234
		local ____S_worms_13 = S.worms -- 234
		____S_worms_13[#____S_worms_13 + 1] = { -- 238
			cells = tail, -- 238
			dir = -w.dir, -- 238
			timer = 0, -- 238
			k = 0, -- 238
			step = w.step -- 238
		} -- 238
		local ____S_fx_14 = S.fx -- 238
		____S_fx_14[#____S_fx_14 + 1] = { -- 239
			t = "断", -- 239
			x = p.x, -- 239
			y = p.y - 10, -- 239
			age = 0, -- 239
			life = 0.5, -- 239
			s = 26 -- 239
		} -- 239
	end -- 239
	local ____S_fx_15 = S.fx -- 239
	____S_fx_15[#____S_fx_15 + 1] = { -- 241
		t = "啪", -- 241
		x = p.x, -- 241
		y = p.y - 6, -- 241
		age = 0, -- 241
		life = 0.36, -- 241
		s = 22 -- 241
	} -- 241
end -- 211
local function fire(S) -- 244
	if S.cool[1] > 0 then -- 244
		return -- 245
	end -- 245
	S.cool[1] = math.max(0.06, FIRE_CD / (1 + 0.55 * S.buff.spd)) -- 246
	local a = ____exports.archPos(S) -- 247
	local n = math.min(6, 1 + S.buff.range) -- 248
	local pierce = 1 + S.buff.atk * 2 -- 249
	do -- 249
		local i = 0 -- 250
		while i < n do -- 250
			local off = (i - (n - 1) / 2) * 0.42 -- 251
			local ____S_arrows_16 = S.arrows -- 251
			____S_arrows_16[#____S_arrows_16 + 1] = { -- 252
				x = a.x, -- 252
				y = a.y, -- 252
				dir = 0, -- 252
				vx = math.sin(off) * 300, -- 252
				vy = 0, -- 252
				life = 2.4, -- 252
				pierce = pierce, -- 252
				hits = 0 -- 252
			} -- 252
			i = i + 1 -- 250
		end -- 250
	end -- 250
	S.shots = S.shots + n -- 254
	Audio:play("Audio/sfx5_arrow.wav") -- 255
	local ____S_fx_17 = S.fx -- 255
	____S_fx_17[#____S_fx_17 + 1] = { -- 256
		t = "嗖", -- 256
		x = a.x, -- 256
		y = a.y - 12, -- 256
		age = 0, -- 256
		life = 0.3, -- 256
		s = 16 -- 256
	} -- 256
end -- 244
local function resolveArrow(S, a) -- 259
	do -- 259
		local i = #S.bullets - 1 -- 261
		while i >= 0 do -- 261
			local b = S.bullets[i + 1] -- 262
			if math.abs(a.x - b.x) < 10 and math.abs(a.y - b.y) < 10 then -- 262
				__TS__ArraySplice(S.bullets, i, 1) -- 264
				local ____S_fx_18 = S.fx -- 264
				____S_fx_18[#____S_fx_18 + 1] = { -- 265
					t = "挡", -- 265
					x = b.x, -- 265
					y = b.y, -- 265
					age = 0, -- 265
					life = 0.35, -- 265
					s = 18 -- 265
				} -- 265
				return true -- 266
			end -- 266
			i = i - 1 -- 261
		end -- 261
	end -- 261
	do -- 261
		local i = #S.sappers - 1 -- 270
		while i >= 0 do -- 270
			local sp = S.sappers[i + 1] -- 271
			if math.abs(a.x - (FX + sp.c * CELL + CELL / 2)) < CELL * 0.6 and math.abs(a.y - sp.y) < CELL * 0.6 then -- 271
				__TS__ArraySplice(S.sappers, i, 1) -- 273
				local ____S_fx_19 = S.fx -- 273
				____S_fx_19[#____S_fx_19 + 1] = { -- 274
					t = "啪", -- 274
					x = a.x, -- 274
					y = a.y - 8, -- 274
					age = 0, -- 274
					life = 0.4, -- 274
					s = 24 -- 274
				} -- 274
				return true -- 275
			end -- 275
			i = i - 1 -- 270
		end -- 270
	end -- 270
	local ac = math.floor((a.x - FX) / CELL) -- 279
	local ar2 = math.floor((a.y - FY) / CELL) -- 279
	local rk = __TS__ArrayFind( -- 280
		S.rocks, -- 280
		function(____, k) return k.c == ac and k.r == ar2 end -- 280
	) -- 280
	if rk ~= nil then -- 280
		local rockDmg = (a.pierce == nil and 1 or a.pierce) + 1 -- 283
		rk.hp = (rk.hp == nil and 3 or rk.hp) - rockDmg -- 284
		local ____S_fx_20 = S.fx -- 284
		____S_fx_20[#____S_fx_20 + 1] = { -- 285
			t = "咚", -- 285
			x = a.x, -- 285
			y = a.y - 6, -- 285
			age = 0, -- 285
			life = 0.34, -- 285
			s = 18 -- 285
		} -- 285
		if rk.hp <= 0 then -- 285
			local bx = FX + rk.c * CELL + CELL / 2 -- 287
			local by = FY + rk.r * CELL + CELL / 2 -- 287
			S.rocks = __TS__ArrayFilter( -- 288
				S.rocks, -- 288
				function(____, k) return k ~= rk end -- 288
			) -- 288
			local ____S_fx_21 = S.fx -- 288
			____S_fx_21[#____S_fx_21 + 1] = { -- 289
				t = "碎", -- 289
				x = bx, -- 289
				y = by, -- 289
				age = 0, -- 289
				life = 0.4, -- 289
				s = 16 -- 289
			} -- 289
			S.rockGap = S.rockGap + 1 -- 290
			if math.random() < DROP_CHANCE * 0.5 or S.rockGap >= DROP_PITY * 2 then -- 290
				S.rockGap = 0 -- 292
				local pool = __TS__ArrayFilter( -- 293
					{"atk", "spd", "range", "shield"}, -- 293
					function(____, k) return k ~= S.lastKind end -- 293
				) -- 293
				local k2 = pool[math.floor(math.random() * #pool) + 1] -- 294
				S.lastKind = k2 -- 295
				local ____S_items_22 = S.items -- 295
				____S_items_22[#____S_items_22 + 1] = { -- 296
					x = bx, -- 296
					y = by, -- 296
					vy = 170, -- 296
					kind = k2, -- 296
					life = 10 -- 296
				} -- 296
			end -- 296
		end -- 296
		return true -- 299
	end -- 299
	do -- 299
		local gi = #S.siege - 1 -- 302
		while gi >= 0 do -- 302
			local g = S.siege[gi + 1] -- 303
			local gx = FX + g.c * CELL + CELL / 2 -- 304
			local gy = WALL_Y - 10 -- 304
			if math.abs(a.x - gx) < CELL * 0.6 and math.abs(a.y - gy) < CELL * 0.8 then -- 304
				__TS__ArraySplice(S.siege, gi, 1) -- 306
				local ____S_fx_23 = S.fx -- 306
				____S_fx_23[#____S_fx_23 + 1] = { -- 307
					t = "啪", -- 307
					x = gx, -- 307
					y = gy - 8, -- 307
					age = 0, -- 307
					life = 0.4, -- 307
					s = 24 -- 307
				} -- 307
				return true -- 308
			end -- 308
			gi = gi - 1 -- 302
		end -- 302
	end -- 302
	do -- 302
		local wi = 0 -- 313
		while wi < #S.worms do -- 313
			local w = S.worms[wi + 1] -- 314
			do -- 314
				local ci = 0 -- 315
				while ci < #w.cells do -- 315
					do -- 315
						local p = ____exports.cellXY(S, w, w.cells[ci + 1]) -- 316
						if math.abs(a.x - p.x) > CELL * 0.55 or math.abs(a.y - p.y) > CELL * 0.55 then -- 316
							goto __continue108 -- 317
						end -- 317
						hitCell(S, w, ci, a.dir == 0) -- 318
						return "hit" -- 319
					end -- 319
					::__continue108:: -- 319
					ci = ci + 1 -- 315
				end -- 315
			end -- 315
			wi = wi + 1 -- 313
		end -- 313
	end -- 313
	return false -- 322
end -- 259
local function spawnWave(S) -- 325
	local w = WAVES[S.wave + 1] -- 326
	S.worms = {} -- 327
	S.rocks = {} -- 328
	local guard = 0 -- 329
	while true do -- 329
		local ____temp_26 = #S.rocks < w.rocks -- 330
		if ____temp_26 then -- 330
			local ____guard_25 = guard -- 330
			guard = ____guard_25 + 1 -- 330
			____temp_26 = ____guard_25 < 400 -- 330
		end -- 330
		if not ____temp_26 then -- 330
			break -- 330
		end -- 330
		do -- 330
			local c = 1 + math.floor(math.random() * (COLS - 2)) -- 331
			local r = 4 + math.floor(math.random() * (ROWS - 6)) -- 332
			if __TS__ArraySome( -- 332
				S.rocks, -- 333
				function(____, k) return k.c == c and k.r == r end -- 333
			) then -- 333
				goto __continue111 -- 333
			end -- 333
			local ____S_rocks_24 = S.rocks -- 333
			____S_rocks_24[#____S_rocks_24 + 1] = { -- 334
				c = c, -- 334
				r = r, -- 334
				hp = 4, -- 334
				max = 4, -- 334
				poison = false -- 334
			} -- 334
		end -- 334
		::__continue111:: -- 334
	end -- 334
	local first = math.min(FIRST_BATCH, w.n) -- 336
	S.left = w.n - first -- 337
	local n1 = math.ceil(first / 2) -- 338
	local n2 = first - n1 -- 338
	local ____S_worms_27 = S.worms -- 338
	____S_worms_27[#____S_worms_27 + 1] = makeWorm(n1, 1, 1) -- 339
	if n2 > 0 then -- 339
		local ____S_worms_28 = S.worms -- 339
		____S_worms_28[#____S_worms_28 + 1] = makeWorm(n2, 1, 2) -- 340
	end -- 340
end -- 325
function ____exports.startWave0(S) -- 343
	spawnWave(S) -- 344
	S.refT = WAVES[1].ref -- 345
end -- 343
local function resetWaveState(S) -- 348
	S.rocks = {} -- 349
	S.sappers = {} -- 349
	S.bullets = {} -- 349
	S.items = {} -- 349
	S.siege = {} -- 349
	S.siegeT = 0 -- 349
	S.gateHit = 0 -- 349
	S.buff = {atk = 0, spd = 0, range = 0, shield = 0} -- 350
	S.buffT = {atk = 0, spd = 0, range = 0, shield = 0} -- 351
	S.dropGap = 0 -- 352
	S.rockGap = 0 -- 352
	S.lastKind = "" -- 352
	S.sapT = SAPPERS.every -- 353
	S.refT = WAVES[S.wave + 1].ref -- 353
	S.left = WAVES[S.wave + 1].n -- 354
	S.hurtT = 0 -- 354
end -- 348
function ____exports.step(S, dt) -- 363
	if S.done then -- 363
		return -- 364
	end -- 364
	S.t = S.t + dt -- 365
	if S.trans ~= nil then -- 365
		local ____S_trans_29, ____t_30 = S.trans, "t" -- 365
		____S_trans_29[____t_30] = ____S_trans_29[____t_30] + dt -- 368
		if S.trans.t >= 1.8 then -- 368
			S.wave = S.trans.next -- 370
			S.trans = nil -- 371
			resetWaveState(S) -- 372
			spawnWave(S) -- 373
		end -- 373
		return -- 375
	end -- 375
	if S.cool[1] > 0 then -- 375
		S.cool[1] = S.cool[1] - dt -- 378
	end -- 378
	if S.drag >= 0 then -- 378
		fire(S) -- 379
	end -- 379
	for ____, g in ipairs(S.siege) do -- 382
		if g.hit > 0 then -- 382
			g.hit = g.hit - dt -- 382
		end -- 382
	end -- 382
	if S.gateHit > 0 then -- 382
		S.gateHit = S.gateHit - dt -- 383
	end -- 383
	if #S.siege > 0 then -- 383
		S.siegeT = S.siegeT + dt -- 385
		if S.siegeT >= 1 then -- 385
			S.siegeT = S.siegeT - 1 -- 387
			hitGate(S) -- 388
			S.gateHit = 0.32 -- 389
			for ____, g in ipairs(S.siege) do -- 390
				g.hit = 0.28 -- 390
			end -- 390
		end -- 390
	else -- 390
		S.siegeT = 0 -- 393
	end -- 393
	local axn = ____exports.archPos(S) -- 397
	for ____, w in ipairs(S.worms) do -- 398
		do -- 398
			if #w.cells == 0 then -- 398
				goto __continue134 -- 399
			end -- 399
			if w.cells[1].cy >= ROWS - 1 then -- 399
				goto __continue134 -- 400
			end -- 400
			if w.shootT == nil then -- 400
				w.shootT = SHOOT_LO + math.random() * (SHOOT_HI - SHOOT_LO) -- 401
			end -- 401
			w.shootT = w.shootT - dt -- 402
			if w.shootT <= 0 then -- 402
				w.shootT = SHOOT_LO + math.random() * (SHOOT_HI - SHOOT_LO) -- 404
				local hx = FX + w.cells[1].cx * CELL + CELL / 2 -- 405
				local hy = FY + w.cells[1].cy * CELL + CELL / 2 -- 406
				local dx = axn.x - hx -- 407
				local dy = WALL_Y + BWALK / 2 - hy -- 407
				local len = math.max( -- 408
					1, -- 408
					math.sqrt(dx * dx + dy * dy) -- 408
				) -- 408
				local ____S_bullets_31 = S.bullets -- 408
				____S_bullets_31[#____S_bullets_31 + 1] = { -- 409
					x = hx, -- 409
					y = hy, -- 409
					vx = dx / len * BULLET_SPD, -- 409
					vy = dy / len * BULLET_SPD, -- 409
					life = 6 -- 409
				} -- 409
			end -- 409
		end -- 409
		::__continue134:: -- 409
	end -- 409
	do -- 409
		local i = #S.bullets - 1 -- 412
		while i >= 0 do -- 412
			do -- 412
				local b = S.bullets[i + 1] -- 413
				b.x = b.x + b.vx * dt -- 414
				b.y = b.y + b.vy * dt -- 414
				b.life = b.life - dt -- 414
				if math.abs(b.x - axn.x) < 16 and math.abs(b.y - (WALL_Y + BWALK / 2)) < 16 then -- 414
					__TS__ArraySplice(S.bullets, i, 1) -- 416
					if S.buff.shield > 0 then -- 416
						local ____S_buff_32, ____shield_33 = S.buff, "shield" -- 416
						____S_buff_32[____shield_33] = ____S_buff_32[____shield_33] - 1 -- 419
						local ____S_fx_34 = S.fx -- 419
						____S_fx_34[#____S_fx_34 + 1] = { -- 420
							t = "盾", -- 420
							x = axn.x, -- 420
							y = WALL_Y - 6, -- 420
							age = 0, -- 420
							life = 0.5, -- 420
							s = 26 -- 420
						} -- 420
						goto __continue141 -- 421
					end -- 421
					if S.hurtT <= 0 then -- 421
						S.hearts = S.hearts - 1 -- 424
						S.hurtT = 0.8 -- 425
						S.failKind = "shoot" -- 426
						local ____S_fx_35 = S.fx -- 426
						____S_fx_35[#____S_fx_35 + 1] = { -- 427
							t = "中", -- 427
							x = axn.x, -- 427
							y = WALL_Y - 10, -- 427
							age = 0, -- 427
							life = 0.7, -- 427
							s = 30 -- 427
						} -- 427
						if S.hearts <= 0 then -- 427
							endRun(S, false) -- 428
						end -- 428
					end -- 428
					goto __continue141 -- 430
				end -- 430
				if b.life <= 0 or b.y > WALL_Y + BW + 10 or b.x < FX - 40 or b.x > FX + FW + 40 then -- 430
					__TS__ArraySplice(S.bullets, i, 1) -- 433
				end -- 433
			end -- 433
			::__continue141:: -- 433
			i = i - 1 -- 412
		end -- 412
	end -- 412
	if S.hurtT > 0 then -- 412
		S.hurtT = S.hurtT - dt -- 436
	end -- 436
	S.sapT = S.sapT - dt -- 439
	if S.sapT <= 0 and #S.sappers < SAPPERS.max then -- 439
		S.sapT = SAPPERS.every -- 441
		local ____S_sappers_36 = S.sappers -- 441
		____S_sappers_36[#____S_sappers_36 + 1] = { -- 442
			c = 2 + math.floor(math.random() * (COLS - 4)), -- 442
			y = FY + 6, -- 442
			vy = CELL * SAPPERS.spd, -- 442
			lastDrop = 0 -- 442
		} -- 442
	end -- 442
	do -- 442
		local i = #S.sappers - 1 -- 444
		while i >= 0 do -- 444
			local sp = S.sappers[i + 1] -- 445
			sp.y = sp.y + sp.vy * dt -- 446
			local row = math.floor((sp.y - FY) / CELL) -- 447
			if row >= 0 and row < ROWS and row ~= sp.lastDrop then -- 447
				sp.lastDrop = row -- 449
				if not __TS__ArraySome( -- 449
					S.rocks, -- 450
					function(____, k) return k.c == sp.c and k.r == row end -- 450
				) then -- 450
					local ____S_rocks_37 = S.rocks -- 450
					____S_rocks_37[#____S_rocks_37 + 1] = { -- 451
						c = sp.c, -- 451
						r = row, -- 451
						hp = 5, -- 451
						max = 5, -- 451
						poison = true -- 451
					} -- 451
				end -- 451
			end -- 451
			if sp.y > WALL_Y then -- 451
				__TS__ArraySplice(S.sappers, i, 1) -- 454
			end -- 454
			i = i - 1 -- 444
		end -- 444
	end -- 444
	local onField = 0 -- 458
	for ____, w in ipairs(S.worms) do -- 459
		onField = onField + #w.cells -- 459
	end -- 459
	if onField < 5 and S.left > 0 then -- 459
		S.refT = 0 -- 460
	end -- 460
	S.refT = S.refT - dt -- 461
	if S.refT <= 0 and S.left > 0 then -- 461
		local W = WAVES[S.wave + 1] -- 463
		S.refT = W.ref -- 464
		if #S.worms < 5 then -- 464
			local n = math.min(S.left, W.batch) -- 466
			S.left = S.left - n -- 467
			local row = 1 + #S.worms % 3 -- 468
			local ____S_worms_38 = S.worms -- 468
			____S_worms_38[#____S_worms_38 + 1] = makeWorm(n, #S.worms % 2 == 1 and -1 or 1, row) -- 469
			local ____S_fx_39 = S.fx -- 469
			____S_fx_39[#____S_fx_39 + 1] = { -- 470
				t = "又来", -- 470
				x = FX + FW / 2, -- 470
				y = FY + 46, -- 470
				age = 0, -- 470
				life = 1, -- 470
				s = 30 -- 470
			} -- 470
			local placed = 0 -- 471
			local guard2 = 0 -- 471
			while true do -- 471
				local ____temp_42 = placed < (W.walls == nil and 4 or W.walls) -- 472
				if ____temp_42 then -- 472
					local ____guard2_41 = guard2 -- 472
					guard2 = ____guard2_41 + 1 -- 472
					____temp_42 = ____guard2_41 < 60 -- 472
				end -- 472
				if not ____temp_42 then -- 472
					break -- 472
				end -- 472
				do -- 472
					local rc = 1 + math.floor(math.random() * (COLS - 2)) -- 473
					local rr = ROWS - 1 - math.floor(math.random() * 6) -- 474
					if __TS__ArraySome( -- 474
						S.rocks, -- 475
						function(____, k) return k.c == rc and k.r == rr end -- 475
					) then -- 475
						goto __continue160 -- 475
					end -- 475
					if __TS__ArraySome( -- 475
						S.worms, -- 476
						function(____, w2) return __TS__ArraySome( -- 476
							w2.cells, -- 476
							function(____, c2) return c2.cx == rc and c2.cy == rr end -- 476
						) end -- 476
					) then -- 476
						goto __continue160 -- 476
					end -- 476
					local ____S_rocks_40 = S.rocks -- 476
					____S_rocks_40[#____S_rocks_40 + 1] = { -- 477
						c = rc, -- 477
						r = rr, -- 477
						hp = 4, -- 477
						max = 4, -- 477
						poison = false -- 477
					} -- 477
					placed = placed + 1 -- 478
				end -- 478
				::__continue160:: -- 478
			end -- 478
		end -- 478
	end -- 478
	for ____, w in ipairs(__TS__ArraySlice(S.worms)) do -- 484
		w.step = CELL / ____exports.wormSpeed(S, w) -- 485
		w.timer = w.timer + dt -- 486
		local guard = 0 -- 487
		while true do -- 487
			local ____temp_44 = w.timer >= w.step -- 488
			if ____temp_44 then -- 488
				local ____guard_43 = guard -- 488
				guard = ____guard_43 + 1 -- 488
				____temp_44 = ____guard_43 < 8 -- 488
			end -- 488
			if not ____temp_44 then -- 488
				break -- 488
			end -- 488
			w.timer = w.timer - w.step -- 489
			stepWorm(S, w) -- 490
			if S.done then -- 490
				return -- 491
			end -- 491
			if __TS__ArrayIndexOf(S.worms, w) < 0 then -- 491
				break -- 492
			end -- 492
		end -- 492
		if __TS__ArrayIndexOf(S.worms, w) >= 0 then -- 492
			w.k = clamp(w.timer / w.step, 0, 1) -- 494
		end -- 494
	end -- 494
	do -- 494
		local i = #S.arrows - 1 -- 499
		while i >= 0 do -- 499
			local a = S.arrows[i + 1] -- 500
			local sub = math.max( -- 501
				1, -- 501
				math.ceil(ARROW_SPD * dt / (CELL * 0.5)) -- 501
			) -- 501
			local ddt = dt / sub -- 502
			local used = false -- 503
			do -- 503
				local st = 0 -- 504
				while st < sub and not used do -- 504
					a.x = a.x + (a.dir * ARROW_SPD * ddt + (a.vx == nil and 0 or a.vx) * ddt) -- 505
					if a.dir == 0 then -- 505
						a.y = a.y - ARROW_SPD * ddt -- 506
					else -- 506
						a.y = a.y + (a.vy == nil and 0 or a.vy) * ddt -- 506
					end -- 506
					local r = resolveArrow(S, a) -- 507
					if r == "hit" then -- 507
						a.hits = (a.hits == nil and 0 or a.hits) + 1 -- 509
						if a.hits >= (a.pierce == nil and 1 or a.pierce) then -- 509
							used = true -- 510
						end -- 510
					elseif r == true then -- 510
						used = true -- 511
					end -- 511
					st = st + 1 -- 504
				end -- 504
			end -- 504
			a.life = a.life - dt -- 513
			local out = a.x < FX - 46 or a.x > FX + FW + 46 or a.y < FY - 30 or a.y > WALL_Y + BW + 12 or a.life <= 0 -- 514
			if used or out then -- 514
				__TS__ArraySplice(S.arrows, i, 1) -- 515
			end -- 515
			i = i - 1 -- 499
		end -- 499
	end -- 499
	do -- 499
		local i = #S.items - 1 -- 519
		while i >= 0 do -- 519
			do -- 519
				local it = S.items[i + 1] -- 520
				it.life = it.life - dt -- 521
				if it.y < WALL_Y + BWALK / 2 then -- 521
					it.y = math.min(WALL_Y + BWALK / 2, it.y + it.vy * dt) -- 522
				end -- 522
				local near = math.abs(it.x - axn.x) < 30 and it.y > WALL_Y - 6 -- 523
				if near then -- 523
					local key = it.kind -- 525
					S.buff[key] = math.min(5, S.buff[key] + 1) -- 526
					if it.kind ~= "shield" then -- 526
						S.buffT[key] = 5 -- 527
					end -- 527
					local ____S_fx_45 = S.fx -- 527
					____S_fx_45[#____S_fx_45 + 1] = { -- 528
						t = "得", -- 528
						x = it.x, -- 528
						y = it.y - 20, -- 528
						age = 0, -- 528
						life = 0.6, -- 528
						s = 26 -- 528
					} -- 528
					Audio:play("Audio/sfx5_pickup.wav") -- 529
					__TS__ArraySplice(S.items, i, 1) -- 530
					goto __continue183 -- 531
				end -- 531
				if it.life <= 0 then -- 531
					__TS__ArraySplice(S.items, i, 1) -- 533
				end -- 533
			end -- 533
			::__continue183:: -- 533
			i = i - 1 -- 519
		end -- 519
	end -- 519
	for ____, k in ipairs({"atk", "spd", "range"}) do -- 537
		if S.buffT[k] > 0 then -- 537
			local ____S_buffT_46, ____k_47 = S.buffT, k -- 537
			____S_buffT_46[____k_47] = ____S_buffT_46[____k_47] - dt -- 539
			if S.buffT[k] <= 0 then -- 539
				S.buff[k] = 0 -- 540
			end -- 540
		end -- 540
	end -- 540
	do -- 540
		local i = #S.fx - 1 -- 545
		while i >= 0 do -- 545
			local f = S.fx[i + 1] -- 546
			f.age = f.age + dt -- 547
			f.y = f.y - dt * 16 -- 548
			if f.age >= f.life then -- 548
				__TS__ArraySplice(S.fx, i, 1) -- 549
			end -- 549
			i = i - 1 -- 545
		end -- 545
	end -- 545
	S.worms = __TS__ArrayFilter( -- 553
		S.worms, -- 553
		function(____, w) return #w.cells > 0 end -- 553
	) -- 553
	if #S.worms == 0 and #S.siege == 0 and S.left <= 0 and not S.trans and not S.done then -- 553
		if S.wave >= #WAVES - 1 then -- 553
			endRun(S, true) -- 555
		else -- 555
			S.trans = {t = 0, next = S.wave + 1} -- 556
			S.bullets = {} -- 556
			S.sappers = {} -- 556
		end -- 556
	end -- 556
end -- 363
function ____exports.remainCount(S) -- 560
	local n = S.left -- 561
	for ____, w in ipairs(S.worms) do -- 562
		n = n + #w.cells -- 562
	end -- 562
	return n -- 563
end -- 560
function ____exports.waveTotal(S) -- 565
	return WAVES[S.wave + 1].n -- 565
end -- 565
function ____exports.waveCount() -- 566
	return #WAVES -- 566
end -- 566
return ____exports -- 566