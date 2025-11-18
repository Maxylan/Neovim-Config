-- Which-Key, inspector popup helping you to remember keybinds. 
-- @source https://github.com/folke/which-key.nvim
-- @source "opts" http://www.lazyvim.org/plugins/editor
local P = {
    "folke/which-key.nvim",
    event = "VeryLazy"
}

-- Which-Key Options
-- @source "opts" http://www.lazyvim.org/plugins/editor
P.opts = {
    preset = "helix",
    plugins = {
        spelling = true
    },
    win = {
        title = true,
        padding = { 1, 2 },
        -- title_pos = "center",
        -- border = "rounded"
        -- width = 0.8,
    },
    layout = {
        width = { min = 20 }, -- min and max width of the columns
        spacing = 3, -- spacing between columns
    },
}

-- Which-Key Dependencies
P.dependencies = {}

return P
