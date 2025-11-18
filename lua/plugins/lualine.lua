-- "Lualine" gives you a customizable bottom-bar with helpful info.
-- @source https://github.com/nvim-lualine/lualine.nvim
local P = {
    "nvim-lualine/lualine.nvim",
    lazy = false,
    -- Lualine Dependencies
    dependencies = {
        -- @source https://github.com/nvim-tree/nvim-web-devicons
        'nvim-tree/nvim-web-devicons'
    }
}

P.config = function()
    -- local default = Ll.get_config()
    local telescope = require('telescope.builtin')

    require('lualine').setup({
        options = {
            theme = Nm.UI.Theme.lualine,
            icons_enabled = true,
            component_separators = {
                left = '',
                right = ''
            },
            section_separators = {
                left = ' ',
                right = ' '
            },
            always_divide_middle = true,
            globalstatus = true,
            refresh = {
                statusline = 512,
                tabline = 1000,
                winbar = 1000,
            }
        },
        sections = {
            lualine_a = {
                'mode'
            },
            lualine_b = {
                {
                    'filetype',
                    colored = true,
                    icon_only = true,
                    separator = ''
                },
                {
                    'filename',
                    icons_enabled = true,
                    separator = ' :',
                    padding = 0,
                    path = 4,
                    on_click = function() telescope.find_files({}) end
                },
                'location',
                'diagnostics'
            },
            lualine_c = {
                'buffers'
            },
            lualine_x = {
                'encoding',
                'fileformat'
            },
            lualine_y = {
                'diff'
            },
            lualine_z = {
                'branch'
            }
        },
        inactive_sections = {
            lualine_a = {},
            lualine_b = {},
            lualine_c = {'filename'},
            lualine_x = {'location'},
            lualine_y = {},
            lualine_z = {}
        },
        tabline = {},
        winbar = {},
        inactive_winbar = {},
        extensions = {}
    })
end

return P
