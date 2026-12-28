-- DarkSpec 選曲画面: 自己ベスト・判定内訳・統計・ランキング/ライバル比較パネル
local helper = require("common.helper")
local config = require("select.config")

local score_panel = {}

function score_panel.build(skin, theme, accent)
    local S = config.layout.score_panel
    local R = config.layout.rival_panel
    local C = theme.colors

    local show_rival = config.is_on(config.ids.RIVAL_PANEL_ON, config.ids.RIVAL_PANEL_OFF)
    local show_judge = config.is_on(config.ids.JUDGE_DETAIL_ON, config.ids.JUDGE_DETAIL_OFF)

    -- ライバルパネルを OFF にした場合はスコアパネルを横幅いっぱいに拡張する
    local score_w = show_rival and S.w or (S.w + 20 + R.w)

    -- 1. 自己ベスト詳細パネル
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", S.x, S.y, score_w, S.h, C.bg_panel, 225
    )
    skin.text[#skin.text + 1] = {
        id = "score_panel_title",
        font = "default_font",
        size = 18,
        align = 0,
        constantText = "PERSONAL BEST / STATS",
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "score_panel_title", S.x + 20, S.y + S.h - 36, 300, 20, accent
    )

    -- ランク / EXスコア / スコアレート / ミス / コンボ の枠
    local stats = {
        "RANK", "EX SCORE", "RATE (%)", "MISS", "MAX COMBO",
    }
    for i, label in ipairs(stats) do
        local ry = S.y + S.h - 46 - i * 32
        local lid = "pb_label_" .. i
        skin.text[#skin.text + 1] = {
            id = lid,
            font = "default_font",
            size = 16,
            align = 0,
            constantText = label,
        }
        skin.destination[#skin.destination + 1] = helper.text_dst(
            lid, S.x + 24, ry, 140, 18, C.text_muted
        )
    end

    -- 判定内訳表示（PG / GR / GD / BD / PR、ON/OFF 可能）
    if show_judge then
        local jx = S.x + 240
        local judges = {
            { name = "PG", color = accent },
            { name = "GR", color = theme.accents.emerald },
            { name = "GD", color = theme.accents.amber },
            { name = "BD", color = theme.colors.slow },
            { name = "PR", color = theme.colors.danger },
        }
        for i, j in ipairs(judges) do
            local jy = S.y + S.h - 46 - i * 32
            local jid = "pb_judge_" .. string.lower(j.name)
            skin.text[#skin.text + 1] = {
                id = jid,
                font = "default_font",
                size = 16,
                align = 0,
                constantText = j.name,
            }
            skin.destination[#skin.destination + 1] = helper.text_dst(
                jid, jx, jy, 60, 18, j.color
            )
        end
    end

    -- クリアランプ推移 / プレイ回数 / 最終プレイ日時フッター
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", S.x + 20, S.y + 14, score_w - 40, 34, C.bg_panel_sub, 230
    )
    skin.text[#skin.text + 1] = {
        id = "pb_stats_footer",
        font = "default_font",
        size = 15,
        align = 0,
        constantText = "PLAY COUNT / LAST PLAY / LAMP HISTORY",
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "pb_stats_footer", S.x + 32, S.y + 22, score_w - 64, 18, C.text_muted
    )

    -- 2. オンラインランキング / ライバル比較パネル（ON/OFF 可能）
    if show_rival then
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            "white", R.x, R.y, R.w, R.h, C.bg_panel, 225
        )
        skin.text[#skin.text + 1] = {
            id = "rival_panel_title",
            font = "default_font",
            size = 18,
            align = 0,
            constantText = "RANKING / RIVAL COMPARE",
        }
        skin.destination[#skin.destination + 1] = helper.text_dst(
            "rival_panel_title", R.x + 20, R.y + R.h - 36, 360, 20, accent
        )

        -- ランキング行のプレースホルダー枠
        for i = 0, 4 do
            local ry = R.y + 20 + i * 40
            skin.destination[#skin.destination + 1] = helper.rect_dst(
                "white", R.x + 20, ry, R.w - 40, 32, C.bg_panel_sub, 215
            )
        end
    end
end

return score_panel
