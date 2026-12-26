return function(style)
    local previous_style = vim.g.sonokai_style
    vim.g.sonokai_style = style
    vim.cmd.runtime("colors/sonokai.vim")
    vim.g.colors_name = "sonokai-" .. style

    -- Keep the variant active until the next switch, including a return to plain Sonokai.
    vim.api.nvim_create_autocmd("ColorSchemePre", {
        once = true,
        callback = function()
            vim.g.sonokai_style = previous_style
        end,
    })
end
