-- DarkSpec 選曲画面: 楽曲・譜面情報 / 密度グラフ / 特殊ノーツ内訳（実データ連動）
local helper = require("common.helper")
local refs   = require("common.refs")
local config = require("select.config")

local info_panel = {}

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

function info_panel.build(skin, theme, accent)
    local P = config.layout.info_panel
    local G = config.layout.graph_panel
    local C = theme.colors

    -- 1. 楽曲・譜面情報パネル背景 + グラデーション質感 + 左アクセントライン
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", P.x, P.y, P.w, P.h, C.bg_panel, 225
    )
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "panel_grad", P.x, P.y, P.w, P.h, C.bg_panel_sub, 65
    )
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", P.x, P.y, 4, P.h, accent, 255
    )

    -- ジャンル
    skin.text[#skin.text + 1] = {
        id = "info_genre",
        font = "default_font",
        size = 20,
        align = 0,
        ref = refs.text.GENRE,
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "info_genre", P.x + 28, P.y + P.h - 44, P.w - 380, 24, accent
    )

    -- 難易度バッジ（common/parts/diff_badge.png: 96x24 x 6種縦並び）
    local diffs = {
        { id = "diff_other",    y = 0,   op = refs.op.DIFF_OTHER },
        { id = "diff_beginner", y = 24,  op = refs.op.DIFF_BEGINNER },
        { id = "diff_normal",   y = 48,  op = refs.op.DIFF_NORMAL },
        { id = "diff_hyper",    y = 72,  op = refs.op.DIFF_HYPER },
        { id = "diff_another",  y = 96,  op = refs.op.DIFF_ANOTHER },
        { id = "diff_insane",   y = 120, op = refs.op.DIFF_INSANE },
    }
    for _, d in ipairs(diffs) do
        skin.image[#skin.image + 1] = {
            id = d.id,
            src = "diff_badge",
            x = 0,
            y = d.y,
            w = 96,
            h = 24,
        }
        skin.destination[#skin.destination + 1] = helper.rect_dst(
            d.id, P.x + P.w - 320, P.y + P.h - 48, 108, 28, { r = 255, g = 255, b = 255, a = 255 }, 255, { d.op }
        )
    end

    -- 判定ランク表示（op 条件切替）
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", P.x + P.w - 196, P.y + P.h - 48, 168, 28, C.bg_panel_sub, 255
    )
    local judge_ranks = {
        { key = "vh", text = "VERY HARD", op = refs.op.JUDGE_VERYHARD, color = C.danger },
        { key = "h",  text = "HARD",      op = refs.op.JUDGE_HARD,     color = C.slow },
        { key = "n",  text = "NORMAL",    op = refs.op.JUDGE_NORMAL,   color = C.text_primary },
        { key = "e",  text = "EASY",      op = refs.op.JUDGE_EASY,     color = theme.accents.emerald },
        { key = "ve", text = "VERY EASY", op = refs.op.JUDGE_VERYEASY, color = accent },
    }
    for _, jr in ipairs(judge_ranks) do
        local tid = "info_judge_rank_" .. jr.key
        skin.text[#skin.text + 1] = {
            id = tid,
            font = "default_font",
            size = 16,
            align = 1,
            constantText = jr.text,
        }
        skin.destination[#skin.destination + 1] = helper.text_dst(
            tid, P.x + P.w - 112, P.y + P.h - 42, 152, 18, jr.color, { jr.op }
        )
    end

    -- タイトル / サブタイトル / アーティスト
    skin.text[#skin.text + 1] = {
        id = "info_title",
        font = "default_font",
        size = 42,
        align = 0,
        ref = refs.text.TITLE,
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
        ref = refs.text.SUBTITLE,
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
        ref = refs.text.ARTIST,
        overflow = 1,
    }
    skin.destination[#skin.destination + 1] = helper.text_dst(
        "info_artist", P.x + 28, P.y + P.h - 200, P.w - 56, 32, C.text_primary
    )

    -- 区切り線
    skin.destination[#skin.destination + 1] = helper.rect_dst(
        "white", P.x + 28, P.y + 150, P.w - 56, 1, C.border, 180
    )

    -- メトリクスカード（BPM / NOTES / LENGTH / LEVEL）実数値連動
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

    -- BPM (MIN - MAIN - MAX)（num.png 比率 0.75: h=28→w=21, h=18→w=14）
    add_num(skin, "info_val_bpm_main", refs.number.MAINBPM, 4, 0)
    add_num(skin, "info_val_bpm_min",  refs.number.MINBPM,  3, 0)
    add_num(skin, "info_val_bpm_max",  refs.number.MAXBPM,  3, 0)
    skin.destination[#skin.destination + 1] = helper.value_dst("info_val_bpm_main", P.x + 44,  P.y + 48, 21, 28, C.text_primary)
    skin.destination[#skin.destination + 1] = helper.value_dst("info_val_bpm_min",  P.x + 148, P.y + 62, 14, 18, C.text_muted)
    skin.destination[#skin.destination + 1] = helper.value_dst("info_val_bpm_max",  P.x + 148, P.y + 42, 14, 18, C.text_muted)

    -- 総ノーツ数（5桁 x 21px = 105px）
    add_num(skin, "info_val_notes", refs.number.TOTALNOTES, 5, 0)
    skin.destination[#skin.destination + 1] = helper.value_dst("info_val_notes", P.x + 304, P.y + 48, 21, 28, C.text_primary)

    -- 曲長 (MM:SS、秒は必ず2桁0埋め)
    add_num(skin, "info_val_len_min", refs.number.SONG_TIME_MIN, 2, 0)
    add_num(skin, "info_val_len_sec", refs.number.SONG_TIME_SEC, 2, 1)
    skin.text[#skin.text + 1] = {
        id = "info_val_len_sep",
        font = "default_font",
        size = 24,
        align = 1,
        constantText = ":",
    }
    skin.destination[#skin.destination + 1] = helper.value_dst("info_val_len_min", P.x + 568, P.y + 48, 21, 28, C.text_primary)
    skin.destination[#skin.destination + 1] = helper.text_dst("info_val_len_sep",  P.x + 620, P.y + 52, 12, 24, C.text_muted)
    skin.destination[#skin.destination + 1] = helper.value_dst("info_val_len_sec", P.x + 632, P.y + 48, 21, 28, C.text_primary)

    -- 譜面レベル（2桁 x 21px = 42px）
    add_num(skin, "info_val_level", refs.number.PLAYLEVEL, 2, 0)
    skin.destination[#skin.destination + 1] = helper.value_dst("info_val_level", P.x + 840, P.y + 48, 21, 28, accent)

    -- 2. 密度グラフ (judgegraph) & 特殊ノーツ内訳パネル（ON/OFF 可能）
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
                "notes_graph_label", G.x + 24, G.y + G.h - 32, 260, 18, C.text_muted
            )

            -- ユーザー指定配色に沿った凡例チップ
            -- （beatoraja 標準の judgegraph type=0 は内部色固定のため、凡例とティントで案内）
            local legend = {
                { key = "note", label = "NOTE",    color = { r = 56,  g = 189, b = 248, a = 255 }, x = G.x + 260 },
                { key = "ln",   label = "LN/CN",   color = { r = 59,  g = 130, b = 246, a = 255 }, x = G.x + 340 },
                { key = "scr",  label = "SCRATCH", color = { r = 239, g = 68,  b = 68,  a = 255 }, x = G.x + 432 },
                { key = "bss",  label = "BSS",     color = { r = 163, g = 230, b = 53,  a = 255 }, x = G.x + 540 },
                { key = "mine", label = "MINE",    color = { r = 127, g = 29,  b = 29,  a = 255 }, x = G.x + 610 },
            }
            for _, lg in ipairs(legend) do
                skin.destination[#skin.destination + 1] = helper.rect_dst(
                    "white", lg.x, G.y + G.h - 28, 12, 12, lg.color, 255
                )
                local lid = "graph_legend_" .. lg.key
                skin.text[#skin.text + 1] = {
                    id = lid,
                    font = "default_font",
                    size = 13,
                    align = 0,
                    constantText = lg.label,
                }
                skin.destination[#skin.destination + 1] = helper.text_dst(
                    lid, lg.x + 16, G.y + G.h - 30, 80, 14, C.text_muted
                )
            end

            skin.destination[#skin.destination + 1] = helper.rect_dst(
                "white", G.x + 24, G.y + 20, graph_w, G.h - 62, C.bg_panel_sub, 240
            )

            -- beatoraja 密度分布グラフ（type = 0: ノーツ分布）
            skin.judgegraph[#skin.judgegraph + 1] = {
                id = "sel_notes_graph",
                type = 0,
                backTexOff = 1,
            }
            skin.bpmgraph[#skin.bpmgraph + 1] = {
                id = "sel_bpm_graph",
            }
            skin.destination[#skin.destination + 1] = helper.rect_dst(
                "sel_notes_graph", G.x + 24, G.y + 20, graph_w, G.h - 62, { r = 255, g = 255, b = 255, a = 255 }, 255
            )
            skin.destination[#skin.destination + 1] = helper.rect_dst(
                "sel_bpm_graph", G.x + 24, G.y + 20, graph_w, G.h - 62, theme.accents.amber, 160
            )
        end

        if show_special then
            local sx = show_graph and (G.x + 768) or (G.x + 24)
            local sw = show_graph and 268 or (G.w - 48)
            skin.destination[#skin.destination + 1] = helper.rect_dst(
                "white", sx, G.y + 14, sw, G.h - 28, C.bg_panel_sub, 240
            )
            skin.text[#skin.text + 1] = {
                id = "special_notes_label",
                font = "default_font",
                size = 15,
                align = 0,
                constantText = "SPECIAL NOTES",
            }
            skin.destination[#skin.destination + 1] = helper.text_dst(
                "special_notes_label", sx + 14, G.y + G.h - 38, sw - 28, 18, accent
            )

            -- beatoraja 公式 SkinProperty.java の分類（BSS は独立枠 353）
            local specials = {
                { key = "note",    label = "NOTE",    ref = refs.number.NOTES_NORMAL },
                { key = "ln",      label = "LN/CN",   ref = refs.number.NOTES_LN },
                { key = "scratch", label = "SCRATCH", ref = refs.number.NOTES_SCRATCH },
                { key = "bss",     label = "BSS",     ref = refs.number.NOTES_BSS },
                { key = "mine",    label = "MINE",    ref = refs.number.NOTES_MINE },
            }
            for i, sp in ipairs(specials) do
                local ry = G.y + G.h - 42 - i * 21
                local lid = "sp_label_" .. sp.key
                local vid = "sp_val_" .. sp.key
                skin.text[#skin.text + 1] = {
                    id = lid,
                    font = "default_font",
                    size = 14,
                    align = 0,
                    constantText = sp.label,
                }
                add_num(skin, vid, sp.ref, 5, 0)
                skin.destination[#skin.destination + 1] = helper.text_dst(lid, sx + 16, ry, 100, 16, C.text_muted)
                -- 右揃え 5桁 x 13px = 65px
                skin.destination[#skin.destination + 1] = helper.value_dst(vid, sx + sw - 82, ry, 13, 17, C.text_primary)
            end
        end
    end
end

return info_panel
