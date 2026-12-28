-- DarkSpec 選曲画面: プレイオプション確認パネル（ボトムバー）
local helper = require("common.helper")
local config = require("select.config")

local option_bar = {}

function option_bar.build(skin, theme, accent)
    if not config.is_on(config.ids.OPTION_BAR_ON, config.ids.OPTION_BAR_OFF) then
        return
    end

    local B = config.layout.option_bar
    local C = theme.colors

    -- ボトムバー背景 + グラデーション質感 + 上部ボーダー
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", B.x, B.y, B.w, B.h, C.bg_panel, 235
    )
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "panel_grad", B.x, B.y, B.w, B.h, C.bg_panel_sub, 55
    )
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", B.x, B.h - 1, B.w, 1, C.border, 200
    )

    -- プレイオプション確認カード（RANDOM / GAUGE / HS / ASSIST / LN TYPE / AUTO）
    local items = { "RANDOM", "GAUGE", "HS / FIX", "ASSIST", "LN TYPE", "AUTO" }
    local card_w = 172
    local gap = 14
    local start_x = 40

    for i, label in ipairs(items) do
        local cx = start_x + (i - 1) * (card_w + gap)
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            "white", cx, 12, card_w, 44, C.bg_panel_sub, 230
        )
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            "white", cx, 12, 3, 44, accent, 220
        )
        local tid = "opt_bar_" .. i
        skin.text[#skin.text + 1] = {
            id = tid,
            font = "default_font",
            size = 16,
            align = 0,
            constantText = label,
        }
        skin.destination[#skin.destination + 1] = helper.text_dst(
            tid, cx + 14, 24, card_w - 22, 18, C.text_primary
        )
    end

    -- 操作ヒント（右端、align=2 は x が右端基準）
    skin.text[#skin.text + 1] = {
        id = "opt_bar_hint",
        font = "default_font",
        size = 16,
        align = 2,
        constantText = "ENTER: PLAY  /  F1-F4: OPTION  /  TAB: SEARCH",
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "opt_bar_hint", 1880, 24, 600, 18, C.text_muted
    )
end

return option_bar
