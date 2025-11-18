-- Telescope, 
-- @source https://github.com/folke/neoconf.nvim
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
    'nvim-tree/nvim-web-devicons' 
}

return P
