-- Complete the legacy Vim palette for Neovim's UI and plugin highlights.
local palette = {
    background = "#d0d9ae",
    foreground = "#000000",
    gutter = "#bac29b",
    green = "#2e8b57",
    brown = "#a52a2a",
    gray = "#707070",
}

local highlights = {
    Cursor = { fg = palette.background, bg = palette.gray },
    NormalFloat = { fg = palette.foreground, bg = palette.background },
    NormalNC = { link = "Normal" },
    FloatBorder = { fg = palette.gray, bg = palette.background },
    FloatTitle = { link = "Title" },
    FloatFooter = { link = "Title" },
    WinSeparator = { fg = palette.gray, bg = palette.background },
    SignColumn = { fg = palette.brown, bg = palette.gutter },
    FoldColumn = { fg = palette.brown, bg = palette.gutter },
    EndOfBuffer = { fg = palette.gutter },
    Whitespace = { fg = palette.gray, bg = palette.background },
    SpecialKey = { fg = palette.gray, bg = palette.background },
    StatusLine = { fg = palette.foreground, bg = palette.gutter, bold = true },
    StatusLineNC = { fg = palette.gray, bg = palette.gutter },
    WinBar = { link = "Title" },
    WinBarNC = { fg = palette.gray, bg = palette.background },
    PmenuSbar = { bg = palette.gutter },
    PmenuThumb = { bg = palette.gray },
    CurSearch = { link = "Search" },
    Type = { fg = palette.brown },
    Statement = { fg = palette.foreground, italic = true },
    Special = { fg = palette.brown },
    Delimiter = { fg = palette.foreground },
    Operator = { fg = palette.foreground },
    ["@variable"] = { fg = palette.foreground },
    DiagnosticError = { fg = palette.brown },
    DiagnosticWarn = { fg = palette.brown },
    DiagnosticInfo = { fg = palette.green },
    DiagnosticHint = { fg = palette.gray },
    DiagnosticOk = { fg = palette.green },
    DiagnosticUnderlineWarn = { sp = palette.brown, undercurl = true },
    DiagnosticUnderlineError = { sp = "#ff0000", undercurl = true },
    Added = { fg = palette.green },
    Changed = { fg = palette.brown },
    Removed = { fg = palette.brown },
    -- Foreground-only highlights avoid colored rectangles in picker rows.
    SnacksPickerDirectory = { fg = palette.foreground, bold = true },
    SnacksPickerDir = { fg = palette.gray },
    SnacksPickerTree = { fg = palette.gray },
    SnacksPickerPathHidden = { fg = palette.gray },
    SnacksPickerPathIgnored = { fg = palette.gray },
    SnacksPickerGitStatusUntracked = { fg = palette.gray },
    SnacksPickerGitStatusIgnored = { fg = palette.gray },
    SnacksPickerComment = { fg = palette.green },
    SnacksPickerMatch = { fg = palette.brown, bold = true },
}

return function()
    vim.opt.background = "light"
    for name, highlight in pairs(highlights) do
        vim.api.nvim_set_hl(0, name, highlight)
    end
end
