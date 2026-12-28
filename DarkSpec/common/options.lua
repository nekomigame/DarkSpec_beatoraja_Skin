-- DarkSpec 共通オプション（property / offset）定義

local options = {}

-- 共通 property ID 定義（範囲の基準）
options.ids = {
    ACCENT_CYAN    = 900,
    ACCENT_VIOLET  = 901,
    ACCENT_EMERALD = 902,
    ACCENT_AMBER   = 903,
    ACCENT_ROSE    = 904,
    BG_DIM_SOLID   = 910,
    BG_DIM_DARK    = 911,
    BG_DIM_MEDIUM  = 912,
    BG_DIM_LIGHT   = 913,
}

-- アクセントカラー選択値と theme.accents キーの対応表
options.accent_map = {
    [options.ids.ACCENT_CYAN]    = "cyan",
    [options.ids.ACCENT_VIOLET]  = "violet",
    [options.ids.ACCENT_EMERALD] = "emerald",
    [options.ids.ACCENT_AMBER]   = "amber",
    [options.ids.ACCENT_ROSE]    = "rose",
}

-- 共通 property 定義
options.common_properties = {
    {
        name = "アクセントカラー (Accent Color)",
        item = {
            { name = "Cyan",    op = options.ids.ACCENT_CYAN },
            { name = "Violet",  op = options.ids.ACCENT_VIOLET },
            { name = "Emerald", op = options.ids.ACCENT_EMERALD },
            { name = "Amber",   op = options.ids.ACCENT_AMBER },
            { name = "Rose",    op = options.ids.ACCENT_ROSE },
        },
        def = "Cyan",
    },
    {
        name = "背景の暗さ (Background Dim)",
        item = {
            { name = "Solid (100%)", op = options.ids.BG_DIM_SOLID },
            { name = "Dark (80%)",   op = options.ids.BG_DIM_DARK },
            { name = "Medium (60%)", op = options.ids.BG_DIM_MEDIUM },
            { name = "Light (35%)",  op = options.ids.BG_DIM_LIGHT },
        },
        def = "Dark (80%)",
    },
}

-- 指定した option ID が有効か判定する（beatoraja 実行環境外では false）
function options.is_enabled(op_id)
    if skin_config == nil or skin_config.option == nil then
        return false
    end
    for _, v in pairs(skin_config.option) do
        if v == op_id then
            return true
        end
    end
    return false
end

-- 現在選択されているアクセントカラー名を取得する
function options.get_accent_name()
    for op_id, name in pairs(options.accent_map) do
        if options.is_enabled(op_id) then
            return name
        end
    end
    return "cyan"
end

return options
