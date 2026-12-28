-- DarkSpec 選曲画面: 背景・暗さ調整・トップバー（検索 / ソート / IR / 時計）
local helper = require("common.helper")
local config = require("select.config")

local background = {}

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
        ref = 30, -- beatoraja 検索文字列
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "sel_search_text", 56, L.top_bar.y + 20, 390, 24, C.text_primary
    )

    -- ソート / フィルタ状態表示
    skin.text[#skin.text + 1] = {
        id = "sel_sort_label",
        font = "default_font",
        size = 18,
        align = 0,
        ref = 12, -- ソート条件
    }
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", 480, L.top_bar.y + 12, 240, 40, C.bg_panel_sub, 220
    )
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "sel_sort_label", 496, L.top_bar.y + 21, 210, 22, accent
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
            ref = 2, -- プレイヤー名
        }
        skin.destination[#skin.destination + 1] = helper.text_dst(
            "sel_ir_player", 1160, L.top_bar.y + 21, 240, 22, C.text_primary
        )
        skin.text[#skin.text + 1] = {
            id = "sel_ir_status",
            font = "default_font",
            size = 16,
            align = 2,
            constantText = "IR STATUS",
        }
        skin.destination[#skin.destination + 1] = helper.text_dst(
            "sel_ir_status", 1410, L.top_bar.y + 22, 134, 20, accent
        )
    end

    -- 時計 / セッション経過時間（ON/OFF 可能）
    if config.is_on(config.ids.CLOCK_ON, config.ids.CLOCK_OFF) then
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            "white", 1580, L.top_bar.y + 12, 300, 40, C.bg_panel_sub, 220
        )
        skin.value[#skin.value + 1] = {
            id = "sel_clock_hour",
            src = "white",
            digit = 2,
            ref = 27, -- 現在時刻（時）
            align = 2,
            zeropadding = 2,
        }
        skin.value[#skin.value + 1] = {
            id = "sel_clock_min",
            src = "white",
            digit = 2,
            ref = 28, -- 現在時刻（分）
            align = 2,
            zeropadding = 2,
        }
        skin.text[#skin.text + 1] = {
            id = "sel_clock_text",
            font = "default_font",
            size = 20,
            align = 1,
            constantText = "TIME / SESSION",
        }
        skin.destination[#skin.destination + 1] = helper.text_dst(
            "sel_clock_text", 1596, L.top_bar.y + 20, 268, 24, C.text_muted
        )
    end
end

return background
