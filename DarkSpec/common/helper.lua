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
