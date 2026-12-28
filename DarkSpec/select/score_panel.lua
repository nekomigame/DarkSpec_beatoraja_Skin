-- DarkSpec 選曲画面: 自己ベスト・判定内訳・統計・ランキング/ライバル比較パネル（実データ連動）
local helper = require("common.helper")
local refs   = require("common.refs")
local config = require("select.config")

local score_panel = {}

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
        align = 2,
        zeropadding = zeropadding or 0,
    }
end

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

    -- 自己ベスト各項目（EXスコア / スコアレート / ミス数 / 最大コンボ / 理論値）
    local stats = {
        { key = "ex",    label = "EX SCORE",  ref = refs.number.SCORE,      digit = 5 },
        { key = "maxex", label = "MAX SCORE", ref = refs.number.MAXSCORE,   digit = 5 },
        { key = "rate",  label = "RATE (%)",  ref = refs.number.SCORE_RATE, digit = 3 },
        { key = "miss",  label = "MISS",      ref = refs.number.MINBP,      digit = 4 },
        { key = "combo", label = "MAX COMBO", ref = refs.number.MAXCOMBO,   digit = 5 },
    }
    for i, st in ipairs(stats) do
        local ry = S.y + S.h - 46 - i * 32
        local lid = "pb_label_" .. st.key
        local vid = "pb_val_" .. st.key
        skin.text[#skin.text + 1] = {
            id = lid,
            font = "default_font",
            size = 16,
            align = 0,
            constantText = st.label,
        }
        add_num(skin, vid, st.ref, st.digit, 0)
        skin.destination[#skin.destination + 1] = helper.text_dst(lid, S.x + 24, ry, 110, 18, C.text_muted)
        -- 1桁幅 w=14, h=18（num.png 比率 0.75 を維持）
        skin.destination[#skin.destination + 1] = helper.value_dst(vid, S.x + 150, ry, 14, 18, C.text_primary)
    end

    -- 判定内訳表示（PG / GR / GD / BD / PR、ON/OFF 可能）
    if show_judge then
        local jx = S.x + 256
        local judges = {
            { name = "PG", ref = refs.number.PERFECT, color = accent },
            { name = "GR", ref = refs.number.GREAT,   color = theme.accents.emerald },
            { name = "GD", ref = refs.number.GOOD,    color = theme.accents.amber },
            { name = "BD", ref = refs.number.BAD,     color = theme.colors.slow },
            { name = "PR", ref = refs.number.POOR,    color = theme.colors.danger },
        }
        for i, j in ipairs(judges) do
            local jy = S.y + S.h - 46 - i * 32
            local jid = "pb_judge_" .. string.lower(j.name)
            local vid = "pb_jval_" .. string.lower(j.name)
            skin.text[#skin.text + 1] = {
                id = jid,
                font = "default_font",
                size = 16,
                align = 0,
                constantText = j.name,
            }
            add_num(skin, vid, j.ref, 5, 0)
            skin.destination[#skin.destination + 1] = helper.text_dst(jid, jx, jy, 48, 18, j.color)
            -- 5桁 x 14px = 70px（パネル右端 S.x+520 内に収まる）
            skin.destination[#skin.destination + 1] = helper.value_dst(vid, jx + 60, jy, 14, 18, C.text_primary)
        end
    end

    -- プレイ回数 / クリア回数 フッター
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", S.x + 20, S.y + 14, score_w - 40, 34, C.bg_panel_sub, 230
    )
    skin.text[#skin.text + 1] = {
        id = "pb_play_label",
        font = "default_font",
        size = 15,
        align = 0,
        constantText = "PLAY",
    }
    skin.text[#skin.text + 1] = {
        id = "pb_clear_label",
        font = "default_font",
        size = 15,
        align = 0,
        constantText = "CLEAR",
    }
    add_num(skin, "pb_play_val",  refs.number.PLAYCOUNT,  4, 0)
    add_num(skin, "pb_clear_val", refs.number.CLEARCOUNT, 4, 0)
    skin.destination[#skin.destination + 1] = helper.text_dst("pb_play_label",  S.x + 32,  S.y + 22, 56, 18, C.text_muted)
    skin.destination[#skin.destination + 1] = helper.value_dst("pb_play_val",   S.x + 96,  S.y + 22, 14, 18, C.text_primary)
    skin.destination[#skin.destination + 1] = helper.text_dst("pb_clear_label", S.x + 210, S.y + 22, 64, 18, C.text_muted)
    skin.destination[#skin.destination + 1] = helper.value_dst("pb_clear_val",  S.x + 286, S.y + 22, 14, 18, accent)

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

        -- ランキング行（IR / ライバル取得後の流し込み先スロット）
        for i = 0, 4 do
            local ry = R.y + 20 + i * 40
            skin.destination[#skin.destination + 1] = helper.rect_dst(
                "white", R.x + 20, ry, R.w - 40, 32, C.bg_panel_sub, 215
            )
            local rid = "rival_rank_slot_" .. (i + 1)
            skin.text[#skin.text + 1] = {
                id = rid,
                font = "default_font",
                size = 14,
                align = 0,
                constantText = string.format("#%d  ---", 5 - i),
            }
            skin.destination[#skin.destination + 1] = helper.text_dst(
                rid, R.x + 34, ry + 8, R.w - 68, 16, C.text_muted
            )
        end
    end
end

return score_panel
