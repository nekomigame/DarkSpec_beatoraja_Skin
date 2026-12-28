-- DarkSpec 選曲画面 固有設定（property ID・レイアウト定数）
local options = require("common.options")

local config = {}

-- 選曲画面固有の property ID（共通 900番台と重複しないよう 1100番台を使用）
config.ids = {
    -- 密度グラフ (Notes Graph)
    NOTES_GRAPH_ON  = 1100,
    NOTES_GRAPH_OFF = 1101,
    -- 判定内訳表示
    JUDGE_DETAIL_ON  = 1102,
    JUDGE_DETAIL_OFF = 1103,
    -- オンラインランキング / ライバル比較パネル
    RIVAL_PANEL_ON  = 1104,
    RIVAL_PANEL_OFF = 1105,
    -- 特殊ノーツ内訳表示
    SPECIAL_NOTES_ON  = 1106,
    SPECIAL_NOTES_OFF = 1107,
    -- フォルダ内クリアランプ集計グラフ
    LAMP_GRAPH_ON  = 1108,
    LAMP_GRAPH_OFF = 1109,
    -- プレイオプション確認パネル
    OPTION_BAR_ON  = 1110,
    OPTION_BAR_OFF = 1111,
    -- 時計 / セッション経過時間
    CLOCK_ON  = 1112,
    CLOCK_OFF = 1113,
    -- IR接続状態 / プロフィールバー
    IR_BAR_ON  = 1114,
    IR_BAR_OFF = 1115,
}

-- 選曲画面の property 定義（ON/OFF切替）
config.properties = {
    {
        name = "密度グラフ表示 (Notes Graph)",
        item = {
            { name = "ON",  op = config.ids.NOTES_GRAPH_ON },
            { name = "OFF", op = config.ids.NOTES_GRAPH_OFF },
        },
        def = "ON",
    },
    {
        name = "特殊ノーツ内訳表示 (SCR/CN/BSS/MINE)",
        item = {
            { name = "ON",  op = config.ids.SPECIAL_NOTES_ON },
            { name = "OFF", op = config.ids.SPECIAL_NOTES_OFF },
        },
        def = "ON",
    },
    {
        name = "判定内訳表示 (PG/GR/GD/BD/PR)",
        item = {
            { name = "ON",  op = config.ids.JUDGE_DETAIL_ON },
            { name = "OFF", op = config.ids.JUDGE_DETAIL_OFF },
        },
        def = "ON",
    },
    {
        name = "ランキング / ライバル比較パネル",
        item = {
            { name = "ON",  op = config.ids.RIVAL_PANEL_ON },
            { name = "OFF", op = config.ids.RIVAL_PANEL_OFF },
        },
        def = "ON",
    },
    {
        name = "クリアランプ集計グラフ (Folder Lamp Graph)",
        item = {
            { name = "ON",  op = config.ids.LAMP_GRAPH_ON },
            { name = "OFF", op = config.ids.LAMP_GRAPH_OFF },
        },
        def = "ON",
    },
    {
        name = "プレイオプション確認パネル",
        item = {
            { name = "ON",  op = config.ids.OPTION_BAR_ON },
            { name = "OFF", op = config.ids.OPTION_BAR_OFF },
        },
        def = "ON",
    },
    {
        name = "時計 / セッション経過時間",
        item = {
            { name = "ON",  op = config.ids.CLOCK_ON },
            { name = "OFF", op = config.ids.CLOCK_OFF },
        },
        def = "ON",
    },
    {
        name = "IR接続状態 / プロフィールバー",
        item = {
            { name = "ON",  op = config.ids.IR_BAR_ON },
            { name = "OFF", op = config.ids.IR_BAR_OFF },
        },
        def = "ON",
    },
}

-- 1920x1080 基準のレイアウト定数（左下原点 / beatoraja 標準座標系）
config.layout = {
    -- トップバー（検索・ソート・IR・時計）
    top_bar = { x = 0, y = 1016, w = 1920, h = 64 },

    -- 右側: バー型曲リスト & フォルダ集計グラフ
    songlist = {
        x = 1140,
        y = 140,
        w = 740,
        h = 840,
        center = 6,
        bar_count = 13,
        bar_h = 56,
        bar_gap = 6,
        lamp_graph = { x = 1140, y = 92, w = 740, h = 36 },
    },

    -- 左上: 楽曲・譜面情報パネル
    info_panel = {
        x = 40,
        y = 580,
        w = 1060,
        h = 400,
    },

    -- 左中: スコア・判定内訳・統計パネル
    score_panel = {
        x = 40,
        y = 290,
        w = 520,
        h = 266,
    },

    -- 右中（左列内）: オンラインランキング / ライバル比較パネル
    rival_panel = {
        x = 580,
        y = 290,
        w = 520,
        h = 266,
    },

    -- 左下: 密度グラフ & 特殊ノーツ内訳パネル
    graph_panel = {
        x = 40,
        y = 92,
        w = 1060,
        h = 176,
    },

    -- ボトムバー（プレイオプション確認パネル）
    option_bar = { x = 0, y = 0, w = 1920, h = 68 },
}

-- ON/OFF 判定用ショートカット（未設定時はデフォルト ON 扱い）
function config.is_on(on_id, off_id)
    if options.is_enabled(off_id) then
        return false
    end
    return true
end

-- 背景暗さプリセットのアルファ値を取得
function config.get_bg_dim_alpha(theme)
    if options.is_enabled(options.ids.BG_DIM_SOLID) then
        return theme.bg_alpha.solid
    elseif options.is_enabled(options.ids.BG_DIM_MEDIUM) then
        return theme.bg_alpha.medium
    elseif options.is_enabled(options.ids.BG_DIM_LIGHT) then
        return theme.bg_alpha.clear
    end
    return theme.bg_alpha.dark
end

return config
