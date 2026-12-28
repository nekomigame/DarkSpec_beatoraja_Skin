-- DarkSpec 汎用ヘルパー関数

local helper = {}

-- 配列テーブルを連結して新しいテーブルを返す
function helper.concat(...)
    local result = {}
    for i = 1, select("#", ...) do
        local tbl = select(i, ...)
        if tbl then
            for _, v in ipairs(tbl) do
                result[#result + 1] = v
            end
        end
    end
    return result
end

-- 浅いテーブルコピーに別テーブルの要素を上書きする
function helper.merge(base, override)
    local result = {}
    if base then
        for k, v in pairs(base) do
            result[k] = v
        end
    end
    if override then
        for k, v in pairs(override) do
            result[k] = v
        end
    end
    return result
end

-- スキンルート相対パスを組み立てる
function helper.path(relative_path)
    return relative_path
end

-- common/parts/ 内のフォントファイルを候補から自動検出する
-- beatoraja (LuaJ) でも安全に動くよう、io.open のみで存在確認を行う
local FONT_CANDIDATES = {
    "common/parts/ipaexg.ttf",
    "common/parts/ipaexm.ttf",
    "common/parts/ipag.ttf",
    "common/parts/ipagp.ttf",
    "common/parts/ipam.ttf",
    "common/parts/ipamp.ttf",
    "common/parts/font.ttf",
    "common/parts/font.otf",
}

local function file_exists(path)
    local ok, f = pcall(io.open, path, "rb")
    if ok and f then
        f:close()
        return true
    end
    return false
end

function helper.resolve_font(candidates)
    local list = candidates or FONT_CANDIDATES
    for _, rel_path in ipairs(list) do
        if file_exists(rel_path) then
            return rel_path
        end
        if skin_config and type(skin_config.get_path) == "function" then
            local ok, resolved = pcall(skin_config.get_path, rel_path)
            if ok and resolved and file_exists(resolved) then
                return rel_path
            end
        end
    end
    -- どれも確認できない場合の既定パス（IPAex明朝）
    return "common/parts/ipaexm.ttf"
end

-- 単色矩形（white ソース前提）の destination 要素を生成する
function helper.rect_dst(id, x, y, w, h, color, alpha_override, op)
    local entry = {
        id = id,
        dst = {
            {
                time = 0,
                x = x,
                y = y,
                w = w,
                h = h,
                a = alpha_override or (color and color.a) or 255,
                r = (color and color.r) or 255,
                g = (color and color.g) or 255,
                b = (color and color.b) or 255,
            },
        },
    }
    if op ~= nil then
        entry.op = op
    end
    return entry
end

-- テキストの destination 要素を生成する
function helper.text_dst(id, x, y, w, h, color, op)
    local entry = {
        id = id,
        dst = {
            {
                time = 0,
                x = x,
                y = y,
                w = w,
                h = h,
                a = (color and color.a) or 255,
                r = (color and color.r) or 255,
                g = (color and color.g) or 255,
                b = (color and color.b) or 255,
            },
        },
    }
    if op ~= nil then
        entry.op = op
    end
    return entry
end

-- 数値の destination 要素を生成する
function helper.value_dst(id, x, y, w, h, color, op)
    return helper.text_dst(id, x, y, w, h, color, op)
end

return helper
