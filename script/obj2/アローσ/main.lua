--information:アローσ@Path_S ${PACKAGE_VERSION} by ${AUTHOR}
---$script_tips:パスに沿ったラインと先端図形を配置して，矢印の形を描画するオブジェクトです．
--label:Path_S\図形
--require:${LEAST_AVIUTL_VERSION}
---$track:ライン幅, min = 0, max = 1000, step = 0.01, scale = 0.2
local line = 5

---$track:矢じりサイズ, min = 0, max = 2048, step = 0.01, scale = 0.125
local head_size = 32

---$color:色
local color= 0xffffff

--group:パス設定,true
---$value:頂点数
local num_points = 4

---$select:線タイプ
---折れ線 = 0
---補間移動 = 1
---2次ベジェ曲線 = 2
---3次ベジェ曲線 = 3
local path_type = 3

---$value:点リスト
local points = {-100.00,50.00,-75.00,0.00,-50.00,-50.00,-25.00,-50.00,0.00,-50.00,0.00,50.00,25.00,50.00,50.00,50.00,75.00,0.00,100.00,-50.00}

---$tips:折れ線近似の最大サンプル間隔，ピクセル単位
---$track:曲線精度, min = 1, max = 128, step = 1, scale = 0.25
local precision = 8

--group:ライン設定,false
---$tips:ライン描画範囲の始点，パス全体長からの % 単位
---$track:開始位置, min = 0, max = 100, step = 0.001
local start_pos = 0

---$tips:ライン描画範囲の終点，パス全体長からの % 単位
---$track:終了位置, min = 0, max = 100, step = 0.001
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

---$track:マイター限界, min = 100, max = 3200, step = 0.001, scale = 0.25
local miter_limit = 400

--hide@miter_limit:join_shape<2
--hide@miter_limit:join_shape==3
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
--group:矢じり設定,false
---$select:矢じり配置
---なし = 0
---終点 = 1
---両方 = 2
---双方向 = 3
local head_type = 1

---$figure:矢じり図形
local head_fig = "三角形"

--hide@head_fig:head_type==0
---$tips:矢じりの横幅の拡大率，% 単位
---$track:矢じり幅, min = 0, max = 800, step = 0.001, scale = 0.25
local head_width = 100

--hide@head_width:head_type==0
---$track:矢じり中心, min = -100, max = 100, step = 0.001
local head_center = -50

--hide@head_center:head_type==0
---$track:矢じり角度, min = -3600, max = 3600, step = 0.01, scale = 0.1
local head_rot = 0

--hide@head_rot:head_type==0
---$track:矢じり位置, min = -100, max = 100, step = 0.001
local head_pos = 0

--hide@head_pos:head_type==0
---$check:始点矢じりを別設定
local alt_head_settings = false

--hide@alt_head_settings:head_type<2
---$track:alt::矢じりサイズ, min = 0, max = 2048, step = 0.01, scale = 0.125
local alt_head_size = 32

--hide@alt_head_size:head_type<2
--hide@alt_head_size:alt_head_settings==0
---$figure:alt::矢じり図形
local alt_head_fig = "円"

--hide@alt_head_fig:head_type<2
--hide@alt_head_fig:alt_head_settings==0
---$tips:矢じりの横幅の拡大率，% 単位
---$track:alt::矢じり幅, min = 0, max = 800, step = 0.001, scale = 0.25
local alt_head_width = 100

--hide@alt_head_width:head_type<2
--hide@alt_head_width:alt_head_settings==0
---$track:alt::矢じり中心, min = -100, max = 100, step = 0.001
local alt_head_center = 0

--hide@alt_head_center:head_type<2
--hide@alt_head_center:alt_head_settings==0
---$track:alt::矢じり角度, min = -3600, max = 3600, step = 0.01, scale = 0.1
local alt_head_rot = 0

--hide@alt_head_rot:head_type<2
--hide@alt_head_rot:alt_head_settings==0
---$track:alt::矢じり位置, min = -100, max = 100, step = 0.001
local alt_head_pos = 0

--hide@alt_head_pos:head_type<2
--hide@alt_head_pos:alt_head_settings==0
--group:ランダム変化,false
---$tips:パスの描画方向に沿ったランダム変動の周期，ピクセル単位
---$track:ランダム周期, min = 4, max = 1024, step = 0.001, scale = 0.25
local rand_period = 32

---$tips:ランダム変動の大きさ，ピクセル単位
---$track:ランダム振幅, min = 0, max = 1024, step = 0.01, scale = 0.125
local rand_amplify = 0

---$tips:パスの始点終点をランダム変動の影響から除外します．
---$checksection:ランダム固定端
local rand_fix_end = true

---$tips:0 以上だと同じシードでも別オブジェクトだと別の乱数．
---     :負だと同じシードなら別オブジェクトでも同じ乱数．
---$track:ランダムシード, min = -65536, max = 65535, step = 1
local rand_seed = 10000

--group:スナップ設定,false
---$tips:格子状にスナップします．制御点以外に有効．
---$select:snap::グリッド
---なし = 0
---横のみ = 1
---縦のみ = 2
---縦横 = 3
local snap_grid = 0

---$track:snap::間隔X, min = 1, max = 1000, step = 0.01, scale = 0.1
local snap_grid_X = 40

--hide@snap_grid_X:snap_grid==0
--hide@snap_grid_X:snap_grid==2
---$track:snap::間隔Y, min = 1, max = 1000, step = 0.01, scale = 0.1
local snap_grid_Y = 40

--hide@snap_grid_Y:snap_grid==0
--hide@snap_grid_Y:snap_grid==1
---$check:snap::グリッド表示
local snap_show_grid = false

--hide@snap_show_grid:snap_grid==0
---$nolang: option:90°, option:45°, option:30°, option:15°, option:5°
---$tips:直前の点からの角度でスナップします．制御点以外に有効．
---$select:snap::隣との角度
---なし = 0
---90° = 1
---45° = 2
---30° = 3
---15° = 4
---5° = 5
local snap_angle_pos = 0

---$nolang: option:90°, option:45°, option:30°, option:15°, option:5°
---$tips:制御点の角度でスナップします．制御点のみに有効．
---$select:snap::制御点の角度
---なし = 0
---90° = 1
---45° = 2
---30° = 3
---15° = 4
---5° = 5
local snap_angle_ctrl = 0

--hide@snap_angle_ctrl:path_type<2
---$tips:直前の制御点と角度や長さを揃えます．
---$select:snap::隣の制御点
---なし = 0
---角度 = 1
---長さ = 2
---角度と長さ = 3
local snap_prev_ctrl = 0

--hide@snap_prev_ctrl:path_type<2
---$track:snap::スナップ距離, min = 0, max = 200, step = 0.01, scale = 0.1
local snap_threshold = 8

--group:その他,false
---$nolang: name
---$tips:PI = {
---     :  line: number?,
---     :  head_size: number?,
---     :  color: number?,
---     :  num_points: number?,
---     :  path_type: string?,
---     :  points: table?,
---     :  precision: number?,
---     :  start_pos: number?,
---     :  end_pos: number?,
---     :  end_shape: string?,
---     :  join_shape: string?,
---     :  miter_limit: number?,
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
---     :  head_type: string?,
---     :  head_fig: string?,
---     :  head_width: number?,
---     :  head_center: number?,
---     :  head_rot: number?,
---     :  head_pos: number?,
---     :  alt_head_settings: boolean|number|nil,
---     :  alt_head_size: number?,
---     :  alt_head_fig: string?,
---     :  alt_head_width: number?,
---     :  alt_head_center: number?,
---     :  alt_head_rot: number?,
---     :  alt_head_pos: number?,
---     :  rand_period: number?,
---     :  rand_amplify: number?,
---     :  rand_fix_end: boolean|number|nil,
---     :  rand_seed: number?,
---     :}
---$value:PI
local PI = {}

local path_s = require("Path_S");
local obj, math, tonumber, type = obj, math, tonumber, type;

-- process snapping.
if (snap_grid ~= 0 or snap_angle_pos ~= 0 or snap_angle_ctrl ~= 0 or snap_prev_ctrl ~= 0) and snap_threshold > 0 then
	path_s.snap_anchors(path_type,
		points, num_points, false,
		(snap_grid == 1 or snap_grid == 3) and snap_grid_X or 0,
		(snap_grid == 2 or snap_grid == 3) and snap_grid_Y or 0,
		snap_angle_pos, snap_angle_ctrl, snap_prev_ctrl, snap_threshold,
		snap_show_grid and snap_grid ~= 0 and obj.getoption("gui"), 5);
end

-- set anchors.
if obj.getoption("gui") then
	num_points = math.max(math.floor(0.5 + (tonumber(num_points) or 4)), 2);
	path_type = math.min(math.max(math.floor(0.5 + path_type), 0), 3);
	local _, pts = path_s.anchor("points", path_type, points, num_points - 1, false);
	points = pts;
end

--#region PI / normalize parameters.

-- take parameters. (they don't affect to anchors.)
line = tonumber(PI.line) or line;
head_size = tonumber(PI.head_size) or head_size;
color = tonumber(PI.color) or color;
num_points = tonumber(PI.num_points) or num_points;
path_type = path_s.PI.path_type(PI.path_type, path_type);
points = type(PI.points) == "table" and PI.points or points;
precision = tonumber(PI.precision) or precision;
start_pos = tonumber(PI.start_pos) or start_pos;
end_pos = tonumber(PI.end_pos) or end_pos;
end_shape = path_s.PI.end_shape(PI.end_shape, end_shape);
join_shape = path_s.PI.join_shape(PI.join_shape, join_shape);
miter_limit = tonumber(PI.miter_limit) or miter_limit;
dash_pat = type(PI.dash_pat) == "table" and PI.dash_pat or dash_pat;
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
if type(PI.head_type) == "string" then
	local name2num = {
		["なし"] = 0, ["終点"] = 1, ["両方"] = 2, ["双方向"] = 3,
	};
	head_type = name2num[PI.head_type] or head_type;
end
head_fig = type(PI.head_fig) == "string" and PI.head_fig or head_fig;
head_width = tonumber(PI.head_width) or head_width;
head_center = tonumber(PI.head_center) or head_center;
head_rot = tonumber(PI.head_rot) or head_rot;
head_pos = tonumber(PI.head_pos) or head_pos;
alt_head_settings = path_s.PI.as_bool(PI.alt_head_settings, alt_head_settings);
alt_head_size = tonumber(PI.alt_head_size) or alt_head_size;
alt_head_fig = type(PI.alt_head_fig) == "string" and PI.alt_head_fig or alt_head_fig;
alt_head_width = tonumber(PI.alt_head_width) or alt_head_width;
alt_head_center = tonumber(PI.alt_head_center) or alt_head_center;
alt_head_rot = tonumber(PI.alt_head_rot) or alt_head_rot;
alt_head_pos = tonumber(PI.alt_head_pos) or alt_head_pos;
rand_period = tonumber(PI.rand_period) or rand_period;
rand_amplify = tonumber(PI.rand_amplify) or rand_amplify;
rand_fix_end = path_s.PI.as_bool(PI.rand_fix_end, rand_fix_end);
rand_seed = tonumber(PI.rand_seed) or rand_seed;

-- normalize parameters.
line = math.max(line, 0);
head_size = math.max(math.floor(0.5 + head_size), 0);
color = math.floor(0.5 + color) % 2 ^ 24;
num_points = math.max(math.floor(0.5 + num_points), 2);
precision = math.max(precision, 1);
start_pos = math.min(math.max(start_pos / 100, 0), 1);
end_pos = math.min(math.max(end_pos / 100, 0), 1);
miter_limit = math.max(miter_limit / 100, 1);
antialias = math.max(antialias, 0);
dither_seed = math.floor(0.5 + dither_seed);
if dither_seed >= 0 then
	dither_seed = dither_seed + 2525 * (obj.id % 2 ^ 20);
end
dither_seed = dither_seed % 2 ^ 20;
dither_rate = math.min(math.max(dither_rate / 100, 0), 1);
dither_size = math.max(dither_size / 100, 1);
dither_angle = 2 * math.pi * ((dither_angle / 360) % 1);
head_type = math.min(math.max(math.floor(0.5 + head_type), 0), 3);
head_width = math.max(head_width / 100, 0);
head_center = head_center / 100;
head_rot = math.pi / 180 * (head_rot % 360);
head_pos = math.min(math.max(head_pos / 100, -1), 1);
if head_type > 1 and alt_head_settings then
	alt_head_size = math.max(math.floor(0.5 + alt_head_size), 0);
	alt_head_width = math.max(alt_head_width / 100, 0);
	alt_head_center = alt_head_center / 100;
	alt_head_rot = math.pi / 180 * (alt_head_rot % 360);
	alt_head_pos = math.min(math.max(alt_head_pos / 100, -1), 1);
else
	alt_head_size = head_size;
	alt_head_fig = head_fig;
	alt_head_width = head_width;
	alt_head_center = head_center;
	alt_head_rot = head_rot;
	alt_head_pos = head_pos;
end
rand_period = math.max(rand_period, 4);
rand_amplify = math.max(rand_amplify, 0);
rand_seed = math.min(math.max(math.floor(0.5 + rand_seed), -2 ^ 16), 2 ^ 16 - 1);
if start_pos > end_pos then return end

--#endregion PI / normalize parameters.

-- parse/measure the path.
points, num_points = path_s.poll(path_type, points, num_points - 1, false, precision);
if rand_amplify > 0 then
	-- randomize the path.
	if rand_fix_end then
		-- append two extra points near the both ends, so the arrow heads don't shake (if at the ends).
		local x1, y1, x2, y2, x3, y3, x4, y4 = points[1], points[2], points[3], points[4],
			points[2 * num_points - 3], points[2 * num_points - 2],
			points[2 * num_points - 1], points[2 * num_points];
		local dx, dy = x2 - x1, y2 - y1; local l = (dx ^ 2 + dy ^ 2) ^ 0.5;
		x2, y2 = x1 + dx / l, y1 + dy / l;
		dx, dy = x3 - x4, y3 - y4; l = (dx ^ 2 + dy ^ 2) ^ 0.5;
		x3, y3 = x4 + dx / l, y4 + dy / l;

		points, num_points = path_s.randomize(points, num_points,
			rand_period, rand_amplify, 1, rand_seed);

		num_points = num_points + 2;
		table.insert(points, 3, x2);
		table.insert(points, 4, y2);
		table.insert(points, 2 * num_points - 3, x3);
		table.insert(points, 2 * num_points - 2, y3);
	else
		points, num_points = path_s.randomize(points, num_points,
			rand_period, rand_amplify, 0, rand_seed);
	end
end
local L, R, T, B = path_s.measure(points, num_points);
local th = path_s.line_inflation(end_shape, dash_end_shape, join_shape,
	line, antialias, miter_limit, dash_pat);
if head_type ~= 0 then
	-- take the arrow heads into account.
	th = math.max(th,
		head_size / 2 * ((math.abs(head_center) + 1) ^ 2 + head_width ^ 2) ^ 0.5,
		alt_head_size / 2 * ((math.abs(alt_head_center) + 1) ^ 2 + alt_head_width ^ 2) ^ 0.5);
end
L, T = math.floor(L - th), math.floor(T - th);
R, B = math.max(math.ceil(R + th), L + 1), math.max(math.ceil(B + th), T + 1);
local W, H, cx, cy = R - L, B - T, -(L + R) / 2, -(T + B) / 2;

-- calculate the head position.
local head_vertices = {};
if head_type ~= 0 and ((head_size > 0 and head_width > 0) or (alt_head_size > 0 and alt_head_width > 0)) then
	local function polygon(i, j, rot, size, width, center)
		local X, Y =
			(1 - j) * points[2 * i - 1] + j * points[2 * i + 1],
			(1 - j) * points[2 * i - 0] + j * points[2 * i + 2];
		local A = math.atan2(
			points[2 * i + 2] - points[2 * i - 0],
			points[2 * i + 1] - points[2 * i - 1]);

		-- as to the angle, interpolate with the neighbor secant.
		if j < 0.5 then i = i - 1;
		else i, j = i + 1, 1 - j end
		local dA = 0;
		if 0 < i and i < num_points then
			dA = math.atan2(
				points[2 * i + 2] - points[2 * i - 0],
				points[2 * i + 1] - points[2 * i - 1]);
			dA = (dA - A) / (2 * math.pi);
			dA = ((dA + 0.5) % 1) - 0.5;
			dA = 2 * math.pi * (0.5 - j) * dA;
		end
		A = A + dA + rot;

		local c, s = math.cos(A), math.sin(A);
		X, Y =
			X - center * size / 2 * s + cx,
			Y + center * size / 2 * c + cy;
		local w2x, w2y, h2x, h2y = size * width / 2, 0, 0, size / 2;
		w2x, w2y = w2x * c, w2x * s;
		h2x, h2y = h2y *-s, h2y * c;
		return
			{ X - w2x - h2x, Y - w2y - h2y, 0; 0, 0 },
			{ X + w2x - h2x, Y + w2y - h2y, 0; 1, 0 },
			{ X + w2x + h2x, Y + w2y + h2y, 0; 1, 1 },
			{ X - w2x + h2x, Y - w2y + h2y, 0; 0, 1 };
	end

	-- first tip.
	local pos = math.min(math.max(1 + head_pos, 0), 1);
	pos = (1 - pos) * start_pos + pos * end_pos;
	local i, j, l = path_s.find_index(-pos, points, num_points);
	table.insert(head_vertices, {
		polygon(i, j, head_rot + math.pi / 2,
			head_size, head_width, head_center)
	});

	if head_type > 1 then
		-- second tip.
		local pos2 = math.min(math.max(alt_head_pos, 0), 1);
		pos2 = (1 - pos2) * start_pos + pos2 * end_pos;
		if pos ~= pos2 then
			i, j = path_s.find_index(-pos2, l);
			table.insert(head_vertices, {
				polygon(i, j, alt_head_rot
					+ math.pi / 2 * (head_type == 2 and 1 or -1),
					alt_head_size, alt_head_width, alt_head_center)
			});
		end
	end
end

-- draw the path.
obj.clearbuffer(#head_vertices > 0 and "tempbuffer" or "object", W, H, color);
path_s.path_mask_line(
	0, 1, line, {
		width = antialias,
		pattern = dither_pattern, seed = dither_seed,
		rate = dither_rate,
		cx = cx + obj.w / 2 + dither_X, cy = cy + obj.h / 2 + dither_Y,
		size = dither_size, rot = dither_angle, inv = dither_invert,
	},
	nil, points, num_points - 1, false, 1,
	start_pos, end_pos, end_shape, join_shape, miter_limit,
	dash_pat, dash_pos, false, dash_end_shape,
	1, 0, cx, cy,
	#head_vertices > 0 and { name = "tempbuffer", w = W, h = H } or nil,
	#head_vertices > 0 and "object" or nil);

-- draw the arrow heads.
if #head_vertices > 0 then
	obj.setoption("drawtarget", "tempbuffer");
	local fig_size = math.ceil(head_size * math.max(head_width, 1));
	local blend = obj.getoption("blend");
	obj.setoption("blend", "alpha_max");
	if head_size > 0 and head_width > 0 and
		obj.load("figure", head_fig, color, fig_size) then
		obj.drawpoly(head_vertices[1]);
	end
	if #head_vertices > 1 then
		local alt_fig_size = math.ceil(alt_head_size * math.max(alt_head_width, 1));
		if (head_fig == alt_head_fig and fig_size == alt_fig_size) or
			(alt_head_size > 0 and alt_head_width > 0 and
			obj.load("figure", alt_head_fig, color, alt_fig_size)) then
			obj.drawpoly(head_vertices[2]);
		end
	end
	obj.setoption("blend", blend);
	assert(obj.copybuffer("object", "tempbuffer"));
end

-- adjust the center.
obj.cx, obj.cy = cx, cy;
