-- DarkSpec 選曲画面: バー型曲リスト（EC:FN風 右側配置）・フォルダ内クリアランプ集計グラフ
local helper = require("common.helper")
local config = require("select.config")

local songlist = {}

-- 曲リストのバー座標テーブルを生成する
local function build_bar_dst(image_id, x, y, w, h, gap, count, color, alpha)
    local dst = {}
    for i = 0, count - 1 do
        local bar_y = y + (count - 1 - i) * (h + gap)
        dst[#dst + 1] = {
            id = image_id,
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

    -- 曲リスト用フォントテキスト定義（EC:FN風に右側でくっきり見せる）
    skin.text[#skin.text + 1] = {
        id = "songbar_title",
        font = "default_font",
        size = 24,
        align = 0,
        overflow = 1,
    }
    skin.text[#skin.text + 1] = {
        id = "songbar_level",
        font = "default_font",
        size = 22,
        align = 2,
    }

    -- 選択中 / 非選択バー用イメージ定義（panel_grad で立体感を出す）
    skin.image[#skin.image + 1] = { id = "bar_off", src = "panel_grad", x = 0, y = 0, w = 64, h = 64 }
    skin.image[#skin.image + 1] = { id = "bar_on",  src = "panel_grad", x = 0, y = 0, w = 64, h = 64 }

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

    -- 曲リスト本体
    -- 注意: skin.songlist.graph は GraphDistribution 専用の構造体のため、
    --       通常の skin.graph テーブルを渡すと SkinBar 生成が失敗するので nil にする。
    skin.songlist = {
        id = "songlist",
        center = L.center,
        clickable = { 2, 3, 4, 5, 6, 7, 8, 9, 10 },
        listoff = build_bar_dst("bar_off", L.x, L.y, L.w, L.bar_h, L.bar_gap, L.bar_count, C.bg_panel_sub, 235),
        liston = build_bar_dst("bar_on", L.x - 16, L.y, L.w + 16, L.bar_h, L.bar_gap, L.bar_count, accent, 145),
        level = {
            {
                id = "songbar_level",
                dst = {
                    {
                        time = 0,
                        x = 76,
                        y = 16,
                        w = 56,
                        h = 24,
                        a = 255,
                        r = accent.r,
                        g = accent.g,
                        b = accent.b,
                    },
                },
            },
        },
        text = {
            {
                id = "songbar_title",
                dst = {
                    {
                        time = 0,
                        x = 96,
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
        },
        lamp = lamp_defs,
        playerlamp = lamp_defs,
        rivallamp = {},
        trophy = {},
        label = {},
        graph = nil,
    }

    -- 曲リスト配置
    -- beatoraja は destination の dst が空だと「描画されないSkinObject」として削除するため必須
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

    -- フォルダ内クリアランプ集計グラフ（独立した skin.graph として安全に描画）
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
