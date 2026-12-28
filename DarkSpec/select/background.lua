-- DarkSpec 選曲画面: 背景・暗さ調整・トップバー（検索 / ソート / IR / 時計）
local helper = require("common.helper")
local refs   = require("common.refs")
local config = require("select.config")

local background = {}

-- 数値表示定義の共通登録ヘルパー（beatoraja 仕様: align=0 右揃え, zeropadding=1 で先頭0埋め）
local function add_num(skin, id, ref_id, digit, zeropadding)
    skin.value[#skin.value + 1] = {
        id = id,
        src = refs.num_grid.src,
        x = 0,
        y = 0,
        w = refs.num_grid.w,
        h = refs.num_grid.h,
        divx = refs.num_grid.divx,
        divy = refs.num_grid.divy,
        digit = digit,
        ref = ref_id,
        align = 0,
        zeropadding = zeropadding or 0,
        padding = zeropadding or 0,
    }
end

function background.build(skin, theme, accent)
    local L = config.layout
    local C = theme.colors
    local dim_alpha = config.get_bg_dim_alpha(theme)

    -- 1. 背景ベース（ダークテーマ）
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", 0, 0, theme.resolution.w, theme.resolution.h, C.bg_primary, 255
    )

    -- 背景画像 / 動画の暗さ調整オーバーレイ
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", 0, 0, theme.resolution.w, theme.resolution.h, C.bg_primary, dim_alpha
    )

    -- 2. トップバー背景 + 下部アクセントライン
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", L.top_bar.x, L.top_bar.y, L.top_bar.w, L.top_bar.h, C.bg_panel, 235
    )
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", L.top_bar.x, L.top_bar.y, L.top_bar.w, 2, accent, 220
    )

    -- クイック検索バー枠（左上）
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", 40, L.top_bar.y + 12, 420, 40, C.bg_panel_sub, 230
    )
    skin.text[#skin.text + 1] = {
        id = "sel_search_text",
        font = "default_font",
        size = 20,
        align = 0,
        ref = refs.text.SEARCH,
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "sel_search_text", 56, L.top_bar.y + 20, 390, 24, C.text_primary
    )

    -- 選択中タイトル / フォルダ名表示（枠幅を広げて文字のはみ出しを防止）
    skin.text[#skin.text + 1] = {
        id = "sel_sort_label",
        font = "default_font",
        size = 18,
        align = 0,
        ref = refs.text.FULLTITLE,
        overflow = 1,
    }
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", 480, L.top_bar.y + 12, 620, 40, C.bg_panel_sub, 220
    )
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "sel_sort_label", 496, L.top_bar.y + 21, 588, 22, accent
    )

    -- IR 接続状態 / プロフィールバー（ON/OFF 可能）
    if config.is_on(config.ids.IR_BAR_ON, config.ids.IR_BAR_OFF) then
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            "white", 1140, L.top_bar.y + 12, 420, 40, C.bg_panel_sub, 220
        )
        skin.text[#skin.text + 1] = {
            id = "sel_ir_player",
            font = "default_font",
            size = 18,
            align = 0,
            ref = refs.text.PLAYER_NAME,
        }
        skin.destination[#skin.destination + 1] = helper.text_dst(
            "sel_ir_player", 1160, L.top_bar.y + 21, 240, 22, C.text_primary
        )
        skin.text[#skin.text + 1] = {
            id = "sel_ir_online",
            font = "default_font",
            size = 15,
            align = 2,
            constantText = "IR ONLINE",
        }
        skin.text[#skin.text + 1] = {
            id = "sel_ir_offline",
            font = "default_font",
            size = 15,
            align = 2,
            constantText = "OFFLINE",
        }
        -- align=2 は x がテキスト右端基準
        skin.destination[#skin.destination + 1] = helper.text_dst(
            "sel_ir_online", 1544, L.top_bar.y + 22, 134, 20, theme.accents.emerald, { refs.op.ONLINE }
        )
        skin.destination[#skin.destination + 1] = helper.text_dst(
            "sel_ir_offline", 1544, L.top_bar.y + 22, 134, 20, C.text_muted, { refs.op.OFFLINE }
        )
    end

    -- 時計 (HH:MM:SS)（ON/OFF 可能）
    -- num.png (24x32) の縦横比 0.75 を維持するため、h=24 に対して 1桁幅 w=18 を指定
    if config.is_on(config.ids.CLOCK_ON, config.ids.CLOCK_OFF) then
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            "white", 1580, L.top_bar.y + 12, 300, 40, C.bg_panel_sub, 220
        )

        add_num(skin, "sel_clock_hour", refs.number.TIME_HOUR, 2, 1)
        add_num(skin, "sel_clock_min",  refs.number.TIME_MIN,  2, 1)
        add_num(skin, "sel_clock_sec",  refs.number.TIME_SEC,  2, 1)

        skin.text[#skin.text + 1] = {
            id = "sel_clock_sep1",
            font = "default_font",
            size = 22,
            align = 1,
            constantText = ":",
        }
        skin.text[#skin.text + 1] = {
            id = "sel_clock_sep2",
            font = "default_font",
            size = 22,
            align = 1,
            constantText = ":",
        }

        local cy = L.top_bar.y + 20
        -- 2桁 x 18px = 36px 単位で中央揃え配置 (枠: 1580..1880, 中央: 1730)
        skin.destination[#skin.destination + 1] = helper.value_dst("sel_clock_hour", 1656, cy, 18, 24, C.text_primary)
        skin.destination[#skin.destination + 1] = helper.text_dst("sel_clock_sep1",  1700, cy, 12, 24, C.text_muted)
        skin.destination[#skin.destination + 1] = helper.value_dst("sel_clock_min",  1712, cy, 18, 24, C.text_primary)
        skin.destination[#skin.destination + 1] = helper.text_dst("sel_clock_sep2",  1756, cy, 12, 24, C.text_muted)
        skin.destination[#skin.destination + 1] = helper.value_dst("sel_clock_sec",  1768, cy, 18, 24, C.text_muted)
    end
end

return background
