-- DarkSpec 選曲画面: 楽曲・譜面情報 / 密度グラフ / 特殊ノーツ内訳
local helper = require("common.helper")
local config = require("select.config")

local info_panel = {}

function info_panel.build(skin, theme, accent)
    local P = config.layout.info_panel
    local G = config.layout.graph_panel
    local C = theme.colors

    -- 1. 楽曲・譜面情報パネル背景 + 左アクセントライン
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", P.x, P.y, P.w, P.h, C.bg_panel, 225
    )
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", P.x, P.y, 4, P.h, accent, 255
    )

    -- ジャンル / 難易度タグ / 判定ランク
    skin.text[#skin.text + 1] = {
        id = "info_genre",
        font = "default_font",
        size = 20,
        align = 0,
        ref = 13, -- ジャンル
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "info_genre", P.x + 28, P.y + P.h - 44, P.w - 260, 24, accent
    )

    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", P.x + P.w - 210, P.y + P.h - 50, 182, 34, C.bg_panel_sub, 255
    )
    skin.text[#skin.text + 1] = {
        id = "info_judge_rank",
        font = "default_font",
        size = 18,
        align = 1,
        constantText = "JUDGE / DIFF",
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "info_judge_rank", P.x + P.w - 202, P.y + P.h - 42, 166, 20, C.text_primary
    )

    -- タイトル / サブタイトル / アーティスト
    skin.text[#skin.text + 1] = {
        id = "info_title",
        font = "default_font",
        size = 42,
        align = 0,
        ref = 10, -- 楽曲タイトル
        overflow = 1,
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "info_title", P.x + 28, P.y + P.h - 118, P.w - 56, 52, C.text_primary
    )

    skin.text[#skin.text + 1] = {
        id = "info_subtitle",
        font = "default_font",
        size = 22,
        align = 0,
        ref = 11, -- サブタイトル
        overflow = 1,
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "info_subtitle", P.x + 28, P.y + P.h - 154, P.w - 56, 28, C.text_muted
    )

    skin.text[#skin.text + 1] = {
        id = "info_artist",
        font = "default_font",
        size = 26,
        align = 0,
        ref = 14, -- アーティスト
        overflow = 1,
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "info_artist", P.x + 28, P.y + P.h - 200, P.w - 56, 32, C.text_primary
    )

    -- 区切り線
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", P.x + 28, P.y + 150, P.w - 56, 1, C.border, 180
    )

    -- BPM / ノーツ数 / 曲長（メトリクスカード）
    local metrics = {
        { label = "BPM",    x = P.x + 28 },
        { label = "NOTES",  x = P.x + 28 + 260 },
        { label = "LENGTH", x = P.x + 28 + 520 },
        { label = "LEVEL",  x = P.x + 28 + 780 },
    }
    for _, m in ipairs(metrics) do
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            "white", m.x, P.y + 34, 232, 92, C.bg_panel_sub, 225
        )
        local lid = "info_metric_" .. string.lower(m.label)
        skin.text[#skin.text + 1] = {
            id = lid,
            font = "default_font",
            size = 16,
            align = 0,
            constantText = m.label,
        }
        skin.destination[#skin.destination + 1] = helper.text_dst(
            lid, m.x + 16, P.y + 94, 200, 18, C.text_muted
        )
    end

    -- 2. 密度グラフ & 特殊ノーツ内訳パネル（ON/OFF 可能）
    local show_graph = config.is_on(config.ids.NOTES_GRAPH_ON, config.ids.NOTES_GRAPH_OFF)
    local show_special = config.is_on(config.ids.SPECIAL_NOTES_ON, config.ids.SPECIAL_NOTES_OFF)

    if show_graph or show_special then
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            "white", G.x, G.y, G.w, G.h, C.bg_panel, 225
        )

        if show_graph then
            local graph_w = show_special and 720 or (G.w - 48)
            skin.text[#skin.text + 1] = {
                id = "notes_graph_label",
                font = "default_font",
                size = 16,
                align = 0,
                constantText = "NOTES DENSITY GRAPH",
            }
            skin.destination[#skin.destination + 1] = helper.text_dst(
                "notes_graph_label", G.x + 24, G.y + G.h - 32, 300, 18, C.text_muted
            )
            skin.destination[#skin.destination + 1] = helper.rect_dst(
                "white", G.x + 24, G.y + 20, graph_w, G.h - 62, C.bg_panel_sub, 240
            )
        end

        if show_special then
            local sx = show_graph and (G.x + 768) or (G.x + 24)
            local sw = show_graph and 268 or (G.w - 48)
            skin.destination[#skin.destination + 1] = helper.rect_dst(
                "white", sx, G.y + 20, sw, G.h - 40, C.bg_panel_sub, 240
            )
            skin.text[#skin.text + 1] = {
                id = "special_notes_label",
                font = "default_font",
                size = 16,
                align = 0,
                constantText = "SPECIAL NOTES (SCR / CN / BSS / MINE)",
            }
            skin.destination[#skin.destination + 1] = helper.text_dst(
                "special_notes_label", sx + 14, G.y + G.h - 46, sw - 28, 18, accent
            )
        end
    end
end

return info_panel
