return function()
    -- Legacy Seoul256 does not define this Neovim highlight. After switching
    -- from a light theme, it can retain Neovim's nearly black default.
    vim.api.nvim_set_hl(0, "@variable", { link = "Identifier" })

    local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
    local line_number = vim.api.nvim_get_hl(0, { name = "LineNr", link = false })

    vim.api.nvim_set_hl(0, "SnacksPicker", { link = "Normal" })
    vim.api.nvim_set_hl(0, "SnacksPickerBorder", {
        fg = line_number.fg,
        bg = normal.bg,
        ctermfg = line_number.ctermfg,
        ctermbg = normal.ctermbg,
    })
    -- Tree guides should inherit the row background, including selection.
    vim.api.nvim_set_hl(0, "SnacksPickerTree", {
        fg = line_number.fg,
        ctermfg = line_number.ctermfg,
    })
end
