-- "Moonfly" is a nice colorscheme.
-- @source https://github.com/bluz71/vim-moonfly-colors
-- @credit https://github.com/radvil2/rvim.git

-- Global settings/variable-store.
local theme = Nm.Global.Theme
local ui = Nm.UI
local name = "moonfly"
local T = {
    "bluz71/vim-moonfly-colors", 
    name = name,
    lazy = theme.name ~= name,
    -- priority = 1000, 
}

-- Theme/Colorscheme options:
T.setup = function()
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

    -- 'autocmd' overrides.
    -- @source https://github.com/bluz71/vim-moonfly-colors?tab=readme-ov-file#overriding-highlights 
    Nm.Autocmd(
        "HighlightOverride", 
        "moonfly", 
        function()
            local disable = function(value) 
                return { bg = value, ctermbg = value }
            end

            if theme.transparency.Normal then
                vim.api.nvim_set_hl(0, "Normal", disable(theme.transparency.Normal)) end
            if theme.transparency.LineNr then
                vim.api.nvim_set_hl(0, "LineNr", disable(theme.transparency.LineNr)) end
            if theme.transparency.CursorLineNr then
                vim.api.nvim_set_hl(0, "CursorLineNr", disable(theme.transparency.CursorLineNr)) end
            if theme.transparency.SignColumn then
                vim.api.nvim_set_hl(0, "SignColumn", disable(theme.transparency.SignColumn)) end
            if theme.transparency.StatusLine then
                vim.api.nvim_set_hl(0, "StatusLine", disable(theme.transparency.StatusLine)) end
            if theme.transparency.EndOfBuffer then
                vim.api.nvim_set_hl(0, "EndOfBuffer", disable(theme.transparency.EndOfBuffer)) end
        end
    ).Create("ColorScheme")
end

T.config = function()
    local _theme = Nm.Get(name)
    if not _theme then
        vim.notify('"' .. name .. '" was not installed!', vim.log.levels.ERROR)
        return
    end
    
    -- _theme.setup(M.opts)
    T.setup() 
    
    if theme.name == name then
        vim.cmd("colorscheme " .. name)
    end
end

return T
