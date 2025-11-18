-- "Moonfly" is a nice colorscheme.
-- @source https://github.com/bluz71/vim-moonfly-colors
-- @credit https://github.com/radvil2/rvim.git

-- Global settings/variable-store.
local ui = Neomax.UI
local theme = ui.Theme
local name = "moonfly"
local T = {
    "bluz71/vim-moonfly-colors", 
    priority = 1000, 
    name = name,
    lazy = theme.name ~= name,
}

-- Theme/Colorscheme options:
T.opts = {
	italic_functions = false,
	terminal_colors = true,
	italic_comments = true,
	italic_keywords = false,
	italic_variables = false,
	transparent = false,
	transparent_sidebar = false,
	hide_inactive_statusline = true,
	dark_sidebar = true,
	dark_float = true,
	day_brightness = 0.3,
	lualine_bold = true,
	styles = {
		comments = "italic",
		keywords = "italic",
		functions = "NONE",
		variables = "NONE",
		sidebars = "normal",
		floats = "normal",
	},
}

T.config = function()
    local _theme = Neomax.Get(name)
    if not _theme then
        vim.notify('"' .. name .. '" was not installed!', vim.log.levels.ERROR)
        return
    end
    
    -- _theme.setup(M.opts)
    T.setup(T.opts)
    
    -- "vimscript initialization file"
    -- @source https://github.com/bluz71/vim-moonfly-colors#usage
    if not theme.transparency then
        vim.g.moonflyTransparent = true
    end

    -- Window Separator
    -- 0 will display no window separators
    -- 1 will display block separators; this is the default
    -- 2 will diplay line separators
    vim.g.moonflyWinSeparator = 2
    -- Improved window-separator look when "lines" (2) is chosen.
    vim.opt.fillchars = { 
        horiz = '━', 
        horizup = '┻', 
        horizdown = '┳', 
        vert = '┃', 
        vertleft = '┫', 
        vertright = '┣', 
        verthoriz = '╋', 
    }
    
    if theme.name == name then
        vim.cmd("colorscheme " .. name)
    end
end

return T
