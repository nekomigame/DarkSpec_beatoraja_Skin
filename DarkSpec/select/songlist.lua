-- DarkSpec 選曲画面: バー型曲リスト（EC:FN風 右側配置）・フォルダ内クリアランプ集計グラフ
local helper = require("common.helper")
local refs   = require("common.refs")
local config = require("select.config")

local songlist = {}

-- 曲リストのバー座標テーブルを生成する
local function build_bar_dst(imageset_id, x, y, w, h, gap, count, color, alpha)
    local dst = {}
    for i = 0, count - 1 do
        local bar_y = y + (count - 1 - i) * (h + gap)
        dst[#dst + 1] = {
            id = imageset_id,
            dst = {
                {
                    time = 0,
                    x = x,
                    y = bar_y,
                    w = w,
                    h = h,
                    a = alpha,
                    r = color.r,
                    g = color.g,
                    b = color.b,
                },
            },
        }
    end
    return dst
end

function songlist.build(skin, theme, accent)
    local L = config.layout.songlist
    local C = theme.colors

    -- 曲リスト背景パネル
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", L.x - 18, L.y - 10, L.w + 28, L.h + 20, C.bg_panel, 210
    )

    -- 曲リスト用テキスト定義
    skin.text[#skin.text + 1] = {
        id = "songbar_title",
        font = "default_font",
        size = 24,
        align = 0,
        overflow = 1,
    }

    -- 曲リスト用レベル数値定義（beatoraja 公式仕様: level は skin.value、align=0 で右揃え）
    skin.value[#skin.value + 1] = {
        id = "songbar_level",
        src = refs.num_grid.src,
        x = 0,
        y = 0,
        w = refs.num_grid.w,
        h = refs.num_grid.h,
        divx = refs.num_grid.divx,
        divy = refs.num_grid.divy,
        digit = 2,
        align = 0,
    }

    -- バー種別ごとの画像定義（公式 default/select.json 準拠: 8要素の imageset が必須）
    -- 0: song, 1: folder, 2: table, 3: grade, 4: nograde, 5: command, 6: search, 7: nosong
    local bar_ids = {
        "bar-song",
        "bar-folder",
        "bar-table",
        "bar-grade",
        "bar-nograde",
        "bar-command",
        "bar-search",
        "bar-nosong",
    }
    for _, bid in ipairs(bar_ids) do
        skin.image[#skin.image + 1] = {
            id = bid,
            src = "panel_grad",
            x = 0,
            y = 0,
            w = 64,
            h = 64,
        }
    end
    skin.imageset[#skin.imageset + 1] = {
        id = "bar_set",
        images = bar_ids,
    }

    -- クリアランプ11状態（common/parts/lamp.png: 16x40 x 11横並び）
    local lamp_defs = {}
    for idx = 0, 10 do
        local lid = "bar_lamp_" .. idx
        skin.image[#skin.image + 1] = {
            id = lid,
            src = "lamp",
            x = idx * 16,
            y = 0,
            w = 16,
            h = 40,
        }
        lamp_defs[#lamp_defs + 1] = {
            id = lid,
            dst = { { time = 0, x = 0, y = 8, w = 12, h = 40, a = 255, r = 255, g = 255, b = 255 } },
        }
    end

    -- 難易度7色分けのレベル表示定義
    local level_colors = {
        C.text_primary,
        theme.difficulties.beginner,
        theme.difficulties.normal,
        theme.difficulties.hyper,
        theme.difficulties.another,
        theme.difficulties.insane,
        theme.difficulties.unknown,
    }
    local level_defs = {}
    for _, lc in ipairs(level_colors) do
        level_defs[#level_defs + 1] = {
            id = "songbar_level",
            dst = {
                {
                    time = 0,
                    x = 24,
                    y = 16,
                    w = 18,
                    h = 24,
                    a = 255,
                    r = lc.r,
                    g = lc.g,
                    b = lc.b,
                },
            },
        }
    end

    -- 曲リスト本体（listoff / liston は imageset "bar_set" を参照）
    skin.songlist = {
        id = "songlist",
        center = L.center,
        clickable = { 2, 3, 4, 5, 6, 7, 8, 9, 10 },
        listoff = build_bar_dst("bar_set", L.x, L.y, L.w, L.bar_h, L.bar_gap, L.bar_count, C.bg_panel_sub, 235),
        liston = build_bar_dst("bar_set", L.x - 16, L.y, L.w + 16, L.bar_h, L.bar_gap, L.bar_count, accent, 145),
        text = {
            {
                id = "songbar_title",
                filter = 1,
                dst = {
                    {
                        time = 0,
                        x = 92,
                        y = 16,
                        w = L.w - 130,
                        h = 26,
                        a = 255,
                        r = C.text_primary.r,
                        g = C.text_primary.g,
                        b = C.text_primary.b,
                    },
                },
            },
            {
                id = "songbar_title",
                filter = 1,
                dst = {
                    {
                        time = 0,
                        x = 92,
                        y = 16,
                        w = L.w - 130,
                        h = 26,
                        a = 255,
                        r = theme.accents.amber.r,
                        g = theme.accents.amber.g,
                        b = theme.accents.amber.b,
                    },
                },
            },
        },
        level = level_defs,
        lamp = lamp_defs,
        playerlamp = lamp_defs,
        rivallamp = {},
        trophy = {},
        label = {},
        graph = nil,
    }

    -- 曲リスト配置
    skin.destination[#skin.destination + 1] = {
        id = "songlist",
        dst = {
            {
                time = 0,
                x = 0,
                y = 0,
                w = theme.resolution.w,
                h = theme.resolution.h,
                a = 255,
                r = 255,
                g = 255,
                b = 255,
            },
        },
    }

    -- 選択中バーのアクセントライン（視認性向上）
    local center_y = L.y + (L.bar_count - 1 - L.center) * (L.bar_h + L.bar_gap)
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", L.x - 16, center_y, 6, L.bar_h, accent, 255
    )

    -- フォルダ内クリアランプ集計グラフ
    if config.is_on(config.ids.LAMP_GRAPH_ON, config.ids.LAMP_GRAPH_OFF) then
        local G = L.lamp_graph
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            "white", G.x, G.y, G.w, G.h, C.bg_panel, 225
        )
        skin.text[#skin.text + 1] = {
            id = "folder_lamp_label",
            font = "default_font",
            size = 16,
            align = 0,
            constantText = "FOLDER CLEAR LAMP",
        }
        skin.destination[#skin.destination + 1] = helper.text_dst(
            "folder_lamp_label", G.x + 12, G.y + 9, 220, 18, C.text_muted
        )
        skin.graph[#skin.graph + 1] = {
            id = "folder_lamp_bar",
            src = "white",
            x = 0,
            y = 0,
            w = 1,
            h = 1,
            angle = 0,
            type = 100, -- フォルダクリアランプ達成率グラフ
        }
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            "white", G.x + 240, G.y + 10, G.w - 256, 16, C.bg_panel_sub, 255
        )
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            "folder_lamp_bar", G.x + 240, G.y + 10, G.w - 256, 16, accent, 220
        )
    end
end

return songlist
