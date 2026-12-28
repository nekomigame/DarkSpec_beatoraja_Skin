-- DarkSpec 共通アセット定義（source / font / 共通イメージ）
local helper = require("common.helper")

local assets = {}

-- 全画面共通のソーステーブルを返す
function assets.sources()
    return {
        { id = "white",      path = "common/parts/white.png" },
        { id = "num_font",   path = "common/parts/num.png" },
        { id = "lamp",       path = "common/parts/lamp.png" },
        { id = "diff_badge", path = "common/parts/diff_badge.png" },
        { id = "panel_grad", path = "common/parts/panel_grad.png" },
    }
end

-- 全画面共通のフォント定義テーブルを返す
function assets.fonts()
    return {
        { id = "default_font", path = helper.resolve_font() },
    }
end

-- 全画面共通のイメージ定義テーブルを返す
function assets.images()
    return {
        { id = "white",      src = "white",      x = 0, y = 0, w = 1,  h = 1 },
        { id = "panel_grad", src = "panel_grad", x = 0, y = 0, w = 64, h = 64 },
    }
end

return assets
