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

return helper
