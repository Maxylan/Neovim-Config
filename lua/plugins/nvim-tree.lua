-- Nvim-tree, nice-looking file explorer.
-- @source https://github.com/nvim-tree/nvim-tree.lua

-- disable netrw (old, default built-int file explorer)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local P = {
    "nvim-tree/nvim-tree.lua",
    lazy = false,
    version = "*",
    dependencies = {
        "nvim-tree/nvim-web-devicons"
    },
    config = function()
        require("nvim-tree").setup {
            on_attach = function (bufnr)
                local api = require("nvim-tree.api");
                -- local Wk = require("which-key");

                -- default mappings
                api.config.mappings.default_on_attach(bufnr)
            end
        }
    end,
}

return P
