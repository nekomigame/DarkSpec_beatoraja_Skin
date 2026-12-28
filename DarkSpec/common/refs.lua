-- DarkSpec beatoraja SkinProperty ref ID 定数定義
-- 数値・テキスト・オプションの参照 ID を一箇所で管理する

local refs = {}

-- テキスト参照 ID (STRING_*)
refs.text = {
    PLAYER_NAME = 2,
    TITLE       = 10,
    SUBTITLE    = 11,
    FULLTITLE   = 12,
    GENRE       = 13,
    ARTIST      = 14,
    SUBARTIST   = 15,
    SEARCH      = 30,

    -- オンラインランキング / ライバル名 (1〜5位: STRING_RANKING1〜5_NAME)
    RANKING_NAME_1 = 120,
    RANKING_NAME_2 = 121,
    RANKING_NAME_3 = 122,
    RANKING_NAME_4 = 123,
    RANKING_NAME_5 = 124,
}

-- 数値参照 ID (NUMBER_*)
refs.number = {
    -- 時計
    TIME_HOUR       = 27,
    TIME_MIN        = 28,
    TIME_SEC        = 29,

    -- スコア / ノーツ / 統計
    SCORE           = 71,  -- EXスコア (ベスト/現在)
    MAXSCORE        = 72,  -- 理論値
    TOTALNOTES      = 74,  -- 総ノーツ数
    MAXCOMBO        = 75,  -- 最大コンボ
    MINBP           = 76,  -- ミス数 (最小BP)
    PLAYCOUNT       = 77,  -- プレイ回数
    CLEARCOUNT      = 78,  -- クリア回数

    -- 曲情報
    MAXBPM          = 90,
    MINBPM          = 91,
    MAINBPM         = 92,
    PLAYLEVEL       = 96,

    -- レート / 判定内訳
    SCORE_RATE      = 102, -- 整数部 (%)
    SCORE_RATE_DEC  = 103, -- 小数部
    PERFECT         = 110,
    GREAT           = 111,
    GOOD            = 112,
    BAD             = 113,
    POOR            = 114,

    -- 曲長 (分 / 秒)
    SONG_TIME_MIN   = 1163,
    SONG_TIME_SEC   = 1164,

    -- 特殊ノーツ内訳（beatoraja 公式 SkinProperty.java 準拠）
    NOTES_NORMAL    = 350, -- NUMBER_TOTALNOTE_NORMAL (通常ノーツ)
    NOTES_LN        = 351, -- NUMBER_TOTALNOTE_LN (LN / CN)
    NOTES_SCRATCH   = 352, -- NUMBER_TOTALNOTE_SCRATCH (スクラッチ)
    NOTES_BSS       = 353, -- NUMBER_TOTALNOTE_BSS (バックスピン独立分類)
    NOTES_MINE      = 354, -- NUMBER_TOTALNOTE_MINE (地雷)

    -- ランキングスコア (1〜5位)
    RANKING_SCORE_1 = 380,
    RANKING_SCORE_2 = 381,
    RANKING_SCORE_3 = 382,
    RANKING_SCORE_4 = 383,
    RANKING_SCORE_5 = 384,

    -- フォルダ内曲数 / クリア数
    FOLDER_TOTAL    = 300,
    FOLDER_CLEAR    = 301,

    -- プレイオプション状態 / IR セッション情報
    OPT_RANDOM      = 42,
    OPT_GAUGE       = 40,
    OPT_HS          = 10,
    SESSION_MIN     = 23,
    SESSION_SEC     = 24,
}

-- 条件分岐用 op ID (OPTION_*)
refs.op = {
    -- IR / オンライン状態
    OFFLINE         = 50,
    ONLINE          = 51,

    -- 難易度 (0: UNKNOWN 〜 5: INSANE)
    DIFF_OTHER      = 150,
    DIFF_BEGINNER   = 151,
    DIFF_NORMAL     = 152,
    DIFF_HYPER      = 153,
    DIFF_ANOTHER    = 154,
    DIFF_INSANE     = 155,

    -- 判定ランク
    JUDGE_VERYHARD  = 180,
    JUDGE_HARD      = 181,
    JUDGE_NORMAL    = 182,
    JUDGE_EASY      = 183,
    JUDGE_VERYEASY  = 184,

    -- 自己ベストランク
    RANK_AAA        = 200,
    RANK_AA         = 201,
    RANK_A          = 202,
    RANK_B          = 203,
    RANK_C          = 204,
    RANK_D          = 205,
    RANK_E          = 206,
    RANK_F          = 207,
}

-- 数値画像ソースのセル幅・高さ定義（num.png 作成時の基準サイズ）
refs.num_grid = {
    src = "num_font",
    w = 240, -- 10桁横並び想定 (24x32 x 10)
    h = 32,
    divx = 10,
    divy = 1,
}

return refs
