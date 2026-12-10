return {
    'm4xshen/autoclose.nvim',
    config = function()
        local prose_filetypes = { 'markdown', 'text', 'gitcommit' }

        require('autoclose').setup({
            keys = {
                ['"'] = { escape = true, close = true, pair = '""', disabled_filetypes = prose_filetypes },
                ["'"] = { escape = true, close = true, pair = "''", disabled_filetypes = prose_filetypes },
                ['`'] = { escape = true, close = true, pair = '``', disabled_filetypes = prose_filetypes },
            },
        })
    end
}
