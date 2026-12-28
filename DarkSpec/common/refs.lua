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

    -- 特殊ノーツ内訳（beatoraja 拡張参照 / 環境に応じて調整）
    NOTES_SCR       = 350,
    NOTES_CN        = 351,
    NOTES_BSS       = 352,
    NOTES_MINE      = 353,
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
