-- DarkSpec 共通テーマ定義（ダークテーマ / アクセントカラープリセット）

local theme = {}

-- 基準解像度（Full HD / 16:9）
theme.resolution = {
    w = 1920,
    h = 1080,
}

-- ベースカラー（ダークテーマ共通）
theme.colors = {
    bg_primary   = { r = 12,  g = 14,  b = 18,  a = 255 }, -- 最背面
    bg_panel     = { r = 20,  g = 24,  b = 32,  a = 220 }, -- パネル背景
    bg_panel_sub = { r = 28,  g = 33,  b = 44,  a = 200 }, -- サブ領域
    border       = { r = 56,  g = 64,  b = 80,  a = 180 }, -- 枠線
    text_primary = { r = 238, g = 242, b = 247, a = 255 }, -- 主要テキスト
    text_muted   = { r = 148, g = 158, b = 176, a = 255 }, -- 補助テキスト
    danger       = { r = 239, g = 68,  b = 68,  a = 255 }, -- 危険域・ミス
    fast         = { r = 56,  g = 189, b = 248, a = 255 }, -- FAST
    slow         = { r = 251, g = 146, b = 60,  a = 255 }, -- SLOW
}

-- アクセントカラープリセット（options.lua の選択値と対応）
theme.accents = {
    cyan    = { r = 34,  g = 211, b = 238, a = 255 },
    violet  = { r = 167, g = 139, b = 250, a = 255 },
    emerald = { r = 52,  g = 211, b = 153, a = 255 },
    amber   = { r = 251, g = 191, b = 36,  a = 255 },
    rose    = { r = 251, g = 113, b = 133, a = 255 },
}

-- 背景プリセットの暗さ（アルファ値）
theme.bg_alpha = {
    solid  = 255,
    dark   = 210,
    medium = 160,
    clear  = 90,
}

-- アクセント名から色テーブルを取得する
function theme.get_accent(name)
    return theme.accents[name] or theme.accents.cyan
end

return theme
