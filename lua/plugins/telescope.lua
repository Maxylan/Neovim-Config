-- Telescope,
-- @source https://github.com/nvim-telescope/telescope.nvim
local P = {
    "nvim-telescope/telescope.nvim",
    -- Telescope Dependencies (Some are optional)
    dependencies = {
        -- @source https://github.com/nvim-lua/plenary.nvim
        "nvim-lua/plenary.nvim",
        -- @source https://github.com/nvim-treesitter/nvim-treesitter
        "nvim-treesitter/nvim-treesitter",
        -- @source https://github.com/nvim-tree/nvim-web-devicons
        "nvim-tree/nvim-web-devicons",
        -- @source https://www.lazyvim.org/extras/editor/telescope
        "nvim-telescope/telescope-fzf-native.nvim"
    },
    opts = function(_, opts)
        return vim.tbl_extend("force", opts, {
            defaults = {
                file_ignore_patterns = {
                    "%node_modules/",
                    "%__generated/",
                    "%generated/",
                }
            }
        })
    end
}

return P
