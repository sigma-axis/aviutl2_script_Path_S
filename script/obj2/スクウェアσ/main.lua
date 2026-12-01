--information:スクウェアσ@Path_S ${PACKAGE_VERSION} by ${AUTHOR}
---$script_tips:角丸四角形を描画するオブジェクトです．
--label:Path_S\図形
--require:${LEAST_AVIUTL_VERSION}
---$track:幅, min = 0, max = 4000, step = 0.01, scale = 0.25
local width = 100

---$track:高さ, min = 0, max = 4000, step = 0.01, scale = 0.25
local height = 100

---$track:ライン幅, min = 0, max = 1000, step = 0.01, scale = 0.2
local line = 5

---$color:ライン色
local color_line = 0x808080

---$color:塗り色
local color_fill = 0xffffff

---$track:角半径, min = 0, max = 2000, step = 0.01, scale = 0.25
local radius = 40

--group:整列,false
---$tips:-100: 右揃え / 0: 中央揃え / +100: 左揃え
---$track:水平揃え, min = -100, max = 100, step = 0.001
local align_x = 0

---$tips:-100: 下揃え / 0: 中央揃え / +100: 上揃え
---$track:垂直揃え, min = -100, max = 100, step = 0.001
local align_y = 0

--group:丸角設定,false
---$checksection:半径均一
local uniform = true

---$track:右上半径, min = 0, max = 2000, step = 0.01, scale = 0.25
local r_RT = 40

--hide@r_RT:uniform==1
---$track:右下半径, min = 0, max = 2000, step = 0.01, scale = 0.25
local r_RB = 40

--hide@r_RB:uniform==1
---$track:左下半径, min = 0, max = 2000, step = 0.01, scale = 0.25
local r_LB = 40

--hide@r_LB:uniform==1
---$tips:正で縦長 / 負で横長
---$track:丸角縦横比, min = -100, max = 100, step = 0.001
local aspect = 0

---$tips:角半径に対してサイズが小さいときの自動調整で，丸角の縦横比を固定します．
---$checksection:丸角縦横比固定
local fixed_aspect = true

--group:ライン設定,false
---$track:ライン透明度, min = 0, max = 100, step = 0.01
local alpha_line = 0

---$tips:ライン描画範囲の始点，パス全体長からの % 単位
---$track:開始位置, min = -400, max = 400, step = 0.001, scale = 0.25
local start_pos = 0

---$tips:ライン描画範囲の終点，パス全体長からの % 単位
---$track:終了位置, min = -400, max = 400, step = 0.001, scale = 0.25
local end_pos = 100

---$select:端の形状
---円 = 0
---四角 = 1
---平坦 = 2
---三角 = 3
---リボン = 4
local end_shape = 0

---$select:線結合の形状
---ラウンド = 0
---ベベル = 1
---マイター = 2
---ブランク = 3
---ブランク+ラウンド = 4
---ブランク+ベベル = 5
local join_shape = 0

---$tips:実線部分の長さと空白部分の長さを交互に記述，ピクセル単位
---$value:破線パターン
local dash_pat = {100,0}

---$track:破線位置, min = -4000, max = 4000, step = 0.01, scale = 0.25
local dash_pos = 0

---$select:dash::端の形状
---円 = 0
---四角 = 1
---平坦 = 2
---三角 = 3
---リボン = 4
local dash_end_shape = 0

--group:ライン境界設定,false
---$track:ぼかし幅, min = 0, max = 1000, step = 0.01, scale = 0.2
local antialias = 1

---$nolang: option:Checker, option:Bayer 2x2, option:Bayer 4x4, option:Bayer 256x256, option:IGN, option:White Noise, option:Perlin Noise, option:Halftone, option:Halftone Honeycomb, option:Halftone Square, option:Halftone Triangle, option:Stripe, option:Mesh, option:Mesh Triangle, option:Mesh Hexagon
---$tips:ぼかし幅の範囲にディザリングを適用します．
---$select:ディザリング
---なし = 0
---Checker = 1
---Bayer 2x2 = 2
---Bayer 4x4 = 3
---Bayer 256x256 = 4
---IGN = 5
---White Noise = 6
---Perlin Noise = 7
---Halftone = 8
---Halftone Honeycomb = 9
---Halftone Square = 10
---Halftone Triangle = 11
---Stripe = 12
---Mesh = 13
---Mesh Triangle = 14
---Mesh Hexagon = 15
local dither_pattern = 0

---$track:ディザ強さ, min = 0, max = 100, step = 0.01
local dither_rate = 100

--hide@dither_rate:dither_pattern==0
---$track:dither::ドットサイズ, min = 100, max = 6400, step = 0.01, scale = 0.0625
local dither_size = 100

--hide@dither_size:dither_pattern==0
---$track:dither::移動X, min = -4000, max = 4000, step = 0.01, scale = 0.25
local dither_X = 0

--hide@dither_X:dither_pattern==0
---$track:dither::移動Y, min = -4000, max = 4000, step = 0.01, scale = 0.25
local dither_Y = 0

--hide@dither_Y:dither_pattern==0
--trackgroup@dither_X,dither_Y:DitherPos
---$track:dither::回転, min = -3600, max = 3600, step = 0.01, scale = 0.1
local dither_angle = 0

--hide@dither_angle:dither_pattern==0
---$tips:0 以上だと同じシードでも別オブジェクトだと別の乱数．
---     :負だと同じシードなら別オブジェクトでも同じ乱数．
---$track:dither::ノイズシード, min = -65536, max = 65535, step = 1
local dither_seed = 10000

--hide@dither_seed:dither_pattern==0
--hide@dither_seed:dither_pattern==1
--hide@dither_seed:dither_pattern==2
--hide@dither_seed:dither_pattern==3
--hide@dither_seed:dither_pattern==4
--hide@dither_seed:dither_pattern==8
--hide@dither_seed:dither_pattern==9
--hide@dither_seed:dither_pattern==10
--hide@dither_seed:dither_pattern==11
--hide@dither_seed:dither_pattern==12
--hide@dither_seed:dither_pattern==13
--hide@dither_seed:dither_pattern==14
--hide@dither_seed:dither_pattern==15
---$checksection:dither::反転
local dither_invert = false

--hide@dither_invert:dither_pattern==0
--group:塗り設定,false
---$track:塗り追加幅, min = 0, max = 1000, step = 0.01, scale = 0.2
local inflation = 0

---$track:塗り透明度, min = 0, max = 100, step = 0.01
local alpha_fill = 0

--group:塗り境界設定,false
---$track:fill::ぼかし幅, min = 0, max = 1000, step = 0.01, scale = 0.2
local fill_antialias = 1

---$nolang: option:Checker, option:Bayer 2x2, option:Bayer 4x4, option:Bayer 256x256, option:IGN, option:White Noise, option:Perlin Noise, option:Halftone, option:Halftone Honeycomb, option:Halftone Square, option:Halftone Triangle, option:Stripe, option:Mesh, option:Mesh Triangle, option:Mesh Hexagon
---$tips:ぼかし幅の範囲にディザリングを適用します．
---$select:fill::ディザリング
---なし = 0
---Checker = 1
---Bayer 2x2 = 2
---Bayer 4x4 = 3
---Bayer 256x256 = 4
---IGN = 5
---White Noise = 6
---Perlin Noise = 7
---Halftone = 8
---Halftone Honeycomb = 9
---Halftone Square = 10
---Halftone Triangle = 11
---Stripe = 12
---Mesh = 13
---Mesh Triangle = 14
---Mesh Hexagon = 15
local fill_dither_pattern = 0

---$track:fill::ディザ強さ, min = 0, max = 100, step = 0.01
local fill_dither_rate = 100

--hide@fill_dither_rate:fill_dither_pattern==0
---$track:fill::dither::ドットサイズ, min = 100, max = 6400, step = 0.01, scale = 0.0625
local fill_dither_size = 100

--hide@fill_dither_size:fill_dither_pattern==0
---$track:fill::dither::移動X, min = -4000, max = 4000, step = 0.01, scale = 0.25
local fill_dither_X = 0

--hide@fill_dither_X:fill_dither_pattern==0
---$track:fill::dither::移動Y, min = -4000, max = 4000, step = 0.01, scale = 0.25
local fill_dither_Y = 0

--hide@fill_dither_Y:fill_dither_pattern==0
--trackgroup@fill_dither_X,fill_dither_Y:FillDitherPos
---$track:fill::dither::回転, min = -3600, max = 3600, step = 0.01, scale = 0.1
local fill_dither_angle = 0

--hide@fill_dither_angle:fill_dither_pattern==0
---$tips:0 以上だと同じシードでも別オブジェクトだと別の乱数．
---     :負だと同じシードなら別オブジェクトでも同じ乱数．
---$track:fill::dither::ノイズシード, min = -65536, max = 65535, step = 1
local fill_dither_seed = 20000

--hide@fill_dither_seed:fill_dither_pattern==0
--hide@fill_dither_seed:fill_dither_pattern==1
--hide@fill_dither_seed:fill_dither_pattern==2
--hide@fill_dither_seed:fill_dither_pattern==3
--hide@fill_dither_seed:fill_dither_pattern==4
--hide@fill_dither_seed:fill_dither_pattern==8
--hide@fill_dither_seed:fill_dither_pattern==9
--hide@fill_dither_seed:fill_dither_pattern==10
--hide@fill_dither_seed:fill_dither_pattern==11
--hide@fill_dither_seed:fill_dither_pattern==12
--hide@fill_dither_seed:fill_dither_pattern==13
--hide@fill_dither_seed:fill_dither_pattern==14
--hide@fill_dither_seed:fill_dither_pattern==15
---$checksection:fill::dither::反転
local fill_dither_invert = false

--hide@fill_dither_invert:fill_dither_pattern==0
--group:ランダム変化,false
---$tips:パスの描画方向に沿ったランダム変動の周期，ピクセル単位
---$track:ランダム周期, min = 4, max = 1024, step = 0.001, scale = 0.25
local rand_period = 32

---$tips:ランダム変動の大きさ，ピクセル単位
---$track:ランダム振幅, min = 0, max = 1024, step = 0.01, scale = 0.125
local rand_amplify = 0

---$tips:0 以上だと同じシードでも別オブジェクトだと別の乱数．
---     :負だと同じシードなら別オブジェクトでも同じ乱数．
---$track:ランダムシード, min = -65536, max = 65535, step = 1
local rand_seed = 10000

--group:その他,false
---$nolang: name
---$tips:PI = {
---     :  width: number?,
---     :  height: number?,
---     :  line: number?,
---     :  color_line: number?,
---     :  color_fill: number?,
---     :  radii: table|number|nil,
---     :  fixed_aspect: boolean|number|nil,
---     :  align_x: number?,
---     :  align_y: number?,
---     :  alpha_line: number?,
---     :  start_pos: number?,
---     :  end_pos: number?,
---     :  end_shape: string?,
---     :  join_shape: string?,
---     :  dash_pat: table?,
---     :  dash_pos: number?,
---     :  dash_end_shape: string?,
---     :  antialias: number?,
---     :  dither_pattern: string?,
---     :  dither_rate: number?,
---     :  dither_size: number?,
---     :  dither_X: number?,
---     :  dither_Y: number?,
---     :  dither_angle: number?,
---     :  dither_seed: number?,
---     :  dither_invert: boolean|number|nil,
---     :  inflation: number?,
---     :  alpha_fill: number?,
---     :  fill_antialias: number?,
---     :  fill_dither_pattern: string?,
---     :  fill_dither_rate: number?,
---     :  fill_dither_size: number?,
---     :  fill_dither_X: number?,
---     :  fill_dither_Y: number?,
---     :  fill_dither_angle: number?,
---     :  fill_dither_seed: number?,
---     :  fill_dither_invert: boolean|number|nil,
---     :  rand_period: number?,
---     :  rand_amplify: number?,
---     :  rand_seed: number?,
---     :}
---$value:PI
local PI = {}

local path_s = require("Path_S");
local obj, math, tonumber, type = obj, math, tonumber, type;

--#region PI / normalize parameters.

-- take parameters.
local function apply_aspect(r, a)
	return math.min(1 - a, 1) * r, math.min(1 + a, 1) * r;
end
radius = math.max(radius, 0);
aspect = math.min(math.max(aspect / 100, -1), 1);
local radii = {
	{ apply_aspect(radius, aspect) },
	{ apply_aspect(uniform and radius or math.max(r_RT, 0), aspect) },
	{ apply_aspect(uniform and radius or math.max(r_RB, 0), aspect) },
	{ apply_aspect(uniform and radius or math.max(r_LB, 0), aspect) },
};

local function as_pair(c)
	if type(c) == "number" then return c, c;
	elseif type(c) == "table" then
		local x, y = tonumber(c[1]), tonumber(c[2]);
		if x and y then return x, y end
	end
	return nil;
end
width = tonumber(PI.width) or width;
height = tonumber(PI.height) or height;
line = tonumber(PI.line) or line;
color_line = tonumber(PI.color_line) or color_line;
color_fill = tonumber(PI.color_fill) or color_fill;
if type(PI.radii) == "number" then
	local r = PI.radii;
	radii = { { r, r }, { r, r }, { r, r }, { r, r } };
elseif type(PI.radii) == "table" then
	if PI.radii.uniform then
		local x, y = as_pair(PI.radii.uniform);
		if x then radii = { { x, y }, { x, y }, { x, y }, { x, y } } end
	end
	for i = 1, 4 do
		local x, y = as_pair(PI.radii[i]);
		if x then radii[i] = { x, y } end
	end
end
fixed_aspect = path_s.PI.as_bool(PI.fixed_aspect, fixed_aspect);
align_x = tonumber(PI.align_x) or align_x;
align_y = tonumber(PI.align_y) or align_y;
alpha_line = tonumber(PI.alpha_line) or alpha_line;
start_pos = tonumber(PI.start_pos) or start_pos;
end_pos = tonumber(PI.end_pos) or end_pos;
end_shape = path_s.PI.end_shape(PI.end_shape, end_shape);
join_shape = path_s.PI.join_shape(PI.join_shape, join_shape);
if type(PI.dash_pat) == "table" then dash_pat = PI.dash_pat end
dash_pos = tonumber(PI.dash_pos) or dash_pos;
dash_end_shape = path_s.PI.end_shape(PI.dash_end_shape, dash_end_shape);
antialias = tonumber(PI.antialias) or antialias;
dither_pattern = path_s.PI.dither_pattern(PI.dither_pattern, dither_pattern);
dither_rate = tonumber(PI.dither_rate) or dither_rate;
dither_size = tonumber(PI.dither_size) or dither_size;
dither_X = tonumber(PI.dither_X) or dither_X;
dither_Y = tonumber(PI.dither_Y) or dither_Y;
dither_angle = tonumber(PI.dither_angle) or dither_angle;
dither_seed = tonumber(PI.dither_seed) or dither_seed;
dither_invert = path_s.PI.as_bool(PI.dither_invert, dither_invert);
inflation = tonumber(PI.inflation) or inflation;
alpha_fill = tonumber(PI.alpha_fill) or alpha_fill;
fill_antialias = tonumber(PI.fill_antialias) or fill_antialias;
fill_dither_pattern = path_s.PI.dither_pattern(PI.fill_dither_pattern, fill_dither_pattern);
fill_dither_rate = tonumber(PI.fill_dither_rate) or fill_dither_rate;
fill_dither_size = tonumber(PI.fill_dither_size) or fill_dither_size;
fill_dither_X = tonumber(PI.fill_dither_X) or fill_dither_X;
fill_dither_Y = tonumber(PI.fill_dither_Y) or fill_dither_Y;
fill_dither_angle = tonumber(PI.fill_dither_angle) or fill_dither_angle;
fill_dither_seed = tonumber(PI.fill_dither_seed) or fill_dither_seed;
fill_dither_invert = path_s.PI.as_bool(PI.fill_dither_invert, fill_dither_invert);
rand_period = tonumber(PI.rand_period) or rand_period;
rand_amplify = tonumber(PI.rand_amplify) or rand_amplify;
rand_seed = tonumber(PI.rand_seed) or rand_seed;

-- normalize parameters.
if width <= 0 or height <= 0 then return end -- early return if empty.
line = math.max(line, 0);
color_line = color_line % 2 ^ 24;
color_fill = color_fill % 2 ^ 24;
for i = 1, 4 do
	radii[i][1], radii[i][2] = math.max(radii[i][1], 0), math.max(radii[i][2], 0);
end
align_x = math.min(math.max(align_x / 100, -1), 1);
align_y = math.min(math.max(align_y / 100, -1), 1);
alpha_line = math.min(math.max(1 - alpha_line / 100, 0), 1);
start_pos = start_pos / 100;
end_pos = end_pos / 100;
antialias = math.max(antialias, 0);
dither_seed = math.floor(0.5 + dither_seed);
if dither_seed >= 0 then
	dither_seed = dither_seed +  2525 * (obj.id % 2 ^ 20);
end
dither_seed = dither_seed % 2 ^ 20;
dither_rate = math.min(math.max(dither_rate / 100, 0), 1);
dither_size = math.max(dither_size / 100, 1);
dither_angle = 2 * math.pi * ((dither_angle / 360) % 1);
inflation = math.max(inflation, 0);
alpha_fill = math.min(math.max(1 - alpha_fill / 100, 0), 1);
fill_antialias = math.max(fill_antialias, 0);
fill_dither_seed = math.floor(0.5 + fill_dither_seed);
if fill_dither_seed >= 0 then
	fill_dither_seed = fill_dither_seed +  2525 * (obj.id % 2 ^ 20);
end
fill_dither_seed = fill_dither_seed % 2 ^ 20;
fill_dither_rate = math.min(math.max(fill_dither_rate / 100, 0), 1);
fill_dither_size = math.max(fill_dither_size / 100, 1);
fill_dither_angle = 2 * math.pi * ((fill_dither_angle / 360) % 1);
rand_period = math.max(rand_period, 4);
rand_amplify = math.max(rand_amplify, 0);
rand_seed = math.min(math.max(math.floor(0.5 + rand_seed), -2 ^ 16), 2 ^ 16 - 1);

--#endregion PI / normalize parameters.

-- avoid corner sizes from being too large.
do local prev = {
		{ radii[1][1], radii[1][2] },
		{ radii[2][1], radii[2][2] },
		{ radii[3][1], radii[3][2] },
		{ radii[4][1], radii[4][2] },
	};
	for i = 1, 4 do
		local j, r1, r2, m = 2 - (i % 2),
			radii[i], radii[(i % 4) + 1],
			(i % 2) > 0 and width or height;
		if r1[j] + r2[j] >= m then
			local c1, c2 = r1[j], r2[j];
			if c1 <= m / 2 then c2 = m - c1;
			elseif c2 <= m / 2 then c1 = m - c2;
			else c1, c2 = m / 2, m / 2 end
			r1[j], r2[j] = c1, c2;
		end
	end
	-- adjust aspect ratios if specified to be fixed.
	if fixed_aspect then
		for i = 1, 4 do
			local r, r0 = radii[i], prev[i];
			local u, v = r[1] * r0[2], r[2] * r0[1];
			if u > v then r[1] = v / r0[2];
			elseif u < v then r[2] = u / r0[1] end
		end
	end
end

-- further calculations.
local has_fill, has_chrome = alpha_fill > 0,
	line > 0 and alpha_line > 0 and start_pos <= end_pos;

-- generate a path.
local pts, n_pts = { (radii[1][1] - radii[2][1]) / 2, -height / 2 }, 1;
for i = 1, 4 do
	local r, precision = radii[(i % 4) + 1], 0.5; -- difference at most 0.5 pixels is allowed.
	local rx, ry, a0 = r[1], r[2], (i / 2 - 1) * math.pi;
	local N = math.ceil(2 ^ -2.5 * math.pi * ((math.max(rx, ry) + line / 2) / precision) ^ 0.5);
	if math.min(rx, ry) <= 0 then rx, ry, N = 0, 0, 0 end

	local cx, cy = width / 2 - rx, height / 2 - ry;
	if i > 2 then cx = -cx end
	if (i % 4) < 2 then cy = -cy end
	for j = 0, N do
		local a = a0 + (j / math.max(N, 1)) * math.pi / 2;
		n_pts = n_pts + 1;
		pts[2 * n_pts - 1], pts[2 * n_pts] =
			cx + rx * math.cos(a), cy + ry * math.sin(a);
	end
end
n_pts = n_pts + 1;
pts[2 * n_pts - 1], pts[2 * n_pts] = pts[1], pts[2];

if rand_amplify > 0 then
	-- randomize the path.
	pts, n_pts = path_s.randomize(pts, n_pts, rand_period, rand_amplify,
		2, rand_seed);
end

-- measure the path.
local L, R, T, B, len = path_s.measure(pts, n_pts);
local th = math.max(path_s.line_inflation(end_shape, dash_end_shape, 0,
	line, antialias, 1, dash_pat), fill_antialias);
L, R, T, B = -- align to pixel at the specified center.
	L + align_x * width / 2, R + align_x * width / 2,
	T + align_y * height / 2, B + align_y * height / 2;
L, T = math.floor(L - th), math.floor(T - th);
R, B = math.max(math.ceil(R + th), L + 1), math.max(math.ceil(B + th), T + 1);

-- prepare the canvas.
obj.clearbuffer("object", R - L, B - T);
obj.cx, obj.cy = -(L + R) / 2, -(T + B) / 2;

-- draw the figures.
if has_fill or has_chrome then
	local cache_name = "tempbuffer";
	if has_fill and has_chrome then
		cache_name = "cache:path_s/coords";
		obj.setoption("drawtarget", "tempbuffer", obj.w, obj.h);
	end
	path_s.send(pts, n_pts, align_x * width / 2 - L, align_y * height / 2 - T, cache_name);

	-- draw the shape of the filling part.
	if has_fill then
		obj.clearbuffer(has_chrome and "tempbuffer" or "object", color_fill);
		path_s.path_mask_area_buffered(
			0, alpha_fill, 0, inflation, {
				width = fill_antialias,
				pattern = fill_dither_pattern, seed = fill_dither_seed,
				rate = fill_dither_rate,
				cx = obj.cx + obj.w / 2 + fill_dither_X, cy = obj.cy + obj.h / 2 + fill_dither_Y,
				size = fill_dither_size, rot = fill_dither_angle, inv = fill_dither_invert,
			},
			cache_name, n_pts,
			has_chrome and { name = "tempbuffer", w = obj.w, h = obj.h } or nil);
	end

	-- then the outline part.
	if has_chrome then
		obj.clearbuffer("object", color_line);
		path_s.path_mask_line_buffered(
			0, alpha_line, line, {
				width = antialias,
				pattern = dither_pattern, seed = dither_seed,
				rate = dither_rate,
				cx = obj.cx + obj.w / 2 + dither_X, cy = obj.cy + obj.h / 2 + dither_Y,
				size = dither_size, rot = dither_angle, inv = dither_invert,
			},
			cache_name, n_pts, len, true,
			start_pos, end_pos, end_shape, join_shape, join_shape == 2 and 2 or 1.4,
			dash_pat, dash_pos, true, dash_end_shape);
		if has_fill then
			obj.draw();
			assert(obj.copybuffer("object", "tempbuffer"));
		end
	end
end
