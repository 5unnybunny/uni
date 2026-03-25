local utf8 = require 'lua-utf8'

-- check args
if #arg < 2 then
    print("Użycie: lua program.lua <nazwa_pliku_wejsciowego> <nazwa_pliku_wyjsciowego>")
    os.exit(1)
end

local input_filename = arg[1]
local output_filename = arg[2]

-- Function to check if a Unicode character's codepoint is within a given range
local function is_in_excluded_range(codepoint)
    -- Exclude characters « (U+00AB) and » (U+00BB)
    if codepoint == 0x00AB or codepoint == 0x00BB then
        return true
    end
    -- Exclude characters in the General Punctuation block (U+2000 to U+206F)
    if codepoint >= 0x2000 and codepoint <= 0x206F then
        return true
    end
    -- Exclude characters in the Letterlike Symbols block (U+2100 to U+214F)
    if codepoint >= 0x2100 and codepoint <= 0x214F then
        return true
    end
    return false
end


local function zlicz_symbole(filename)
    local file = io.open(filename, "r")
    if not file then
        print("Nie udało się otworzyć pliku: " .. filename)
        os.exit(1)
    end

    local symbol_count = {}
    local total_symbols = 0

    for line in file:lines() do
        for char in line:gmatch(utf8.charpattern) do
            -- Convert the character to lowercase using utf8.lower to handle Unicode properly
            char = utf8.lower(char)

            -- Get the codepoint of the character
            local codepoint = utf8.codepoint(char)

            -- Skip numbers, ASCII non-alphabet characters, and excluded Unicode characters in the specified ranges
            if not char:match("%d") and
               (char:match("%a") or codepoint > 127) and
               not is_in_excluded_range(codepoint) then
                symbol_count[char] = (symbol_count[char] or 0) + 1
                total_symbols = total_symbols + 1
            end
        end
    end

    file:close()


    -- Prepare symbol frequencies
    local symbol_frequency = {}
    for char, count in pairs(symbol_count) do
        -- Only include symbols with non-zero frequency
        if count > 0 then
            symbol_frequency[char] = count / total_symbols
        end
    end

    return symbol_frequency
end

local function oblicz_entropie(symbol_frequency)
    local entropia = 0
    for _, p in pairs(symbol_frequency) do
        if p > 0 then
            entropia = entropia - p * math.log(p) / math.log(2)
        end
    end
    return entropia
end

local function zapisz_wyniki(symbol_frequency, entropy, filename)
    local file = io.open(filename, "wb")  -- open in binary mode
    if not file then
        print("Nie udało się otworzyć pliku do zapisu: " .. filename)
        os.exit(1)
    end

    file:write("\239\187\191")  -- UTF-8 BOM
    file:write(string.format("Entropia binarna: %.3f\n", entropy))

    -- Convert symbol_frequency to a list of key-value pairs for sorting
    local sorted_symbols = {}
    for char, freq in pairs(symbol_frequency) do
        table.insert(sorted_symbols, {char = char, frequency = freq})
    end

    -- Sort by frequency in descending order
    table.sort(sorted_symbols, function(a, b)
        return a.frequency > b.frequency
    end)

    -- Write the sorted results to the file
    for _, entry in ipairs(sorted_symbols) do
        file:write(string.format("%s %.3f\n", entry.char, entry.frequency))
    end

    file:close()
    print("Wyniki zapisano do pliku: " .. filename)
end

-- main
local symbol_frequency = zlicz_symbole(input_filename)
local entropy = oblicz_entropie(symbol_frequency)
zapisz_wyniki(symbol_frequency, entropy, output_filename)
