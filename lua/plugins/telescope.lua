-- Telescope, 
-- @source https://github.com/nvim-telescope/telescope.nvim
local P = {
    "nvim-telescope/telescope.nvim",
}

-- Telescope Dependencies (Some are optional)
P.dependencies = {
    -- @source https://github.com/nvim-lua/plenary.nvim
    "nvim-lua/plenary.nvim",
    -- @source https://github.com/nvim-treesitter/nvim-treesitter
    "nvim-treesitter/nvim-treesitter",
    -- @source https://github.com/nvim-tree/nvim-web-devicons
    'nvim-tree/nvim-web-devicons',
}

P.config = function()
    require('telescope').setup {
        defaults = {
            file_ignore_patterns = {
                "%node_modules/",
                "%__generated/",
                "%generated/"
            }
        }
    }
end

return P
