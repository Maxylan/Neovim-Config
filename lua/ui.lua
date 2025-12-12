-- @Maxylan "neomax" Global UI/Color Configuration 

local M = {
	Theme = {
		name = "catppuccin",
		nicename = "Catppuccin",
		colorscheme = "catppuccin-mocha",
        -- Lualine has a limited list of available themes supported out-of-the-box.
        -- @ref https://github.com/nvim-lualine/lualine.nvim/blob/master/THEMES.md#ayu_mirage
        lualine = "ayu_mirage"
	},
	-- Default to predefined color-palette fallback, credit to user @radvil2
	Colors = require("colors-fallback"),
    -- Icons
    Icons = require("icons")
}

-- Control background
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })

return M
