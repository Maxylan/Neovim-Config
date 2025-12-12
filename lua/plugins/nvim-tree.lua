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
            end,
            update_focused_file = {
                enable = true,
                update_root = {
                    enable = true,
                    ignore_list = {
                        "node_modules",
                        "__generated",
                        "generated"
                    },
                },
                exclude = function(buf)
                    return string.find(buf.file, "node_modules|__generated|generated")
                end
            },
            view = {
                width = 48,
                cursorline = true
            },
            diagnostics = {
                enable = true,
                show_on_dirs = true,
                show_on_open_dirs = false,
                debounce_delay = 256,
                severity = {
                    min = vim.diagnostic.severity.ERROR
                },
                icons = {
                    hint = Nm.UI.Icons.Diagnostics.Hint,
                    info = Nm.UI.Icons.Diagnostics.Info,
                    warning = Nm.UI.Icons.Diagnostics.Warn,
                    error = Nm.UI.Icons.Diagnostics.Error,
                }
            },
            renderer = {
                highlight_diagnostics = "all",
                icons = {
                    web_devicons = {
                        file = {
                            enable = true,
                            color = true,
                        },
                        folder = {
                            enable = false,
                            color = true,
                        },
                    },
                    git_placement = "before",
                    hidden_placement = "after",
                    modified_placement = "after",
                    diagnostics_placement = "after",
                    bookmarks_placement = "signcolumn",
                    glyphs = {
                        default = Nm.UI.Icons.KindIcons.File,
                        symlink = Nm.UI.Icons.Folder.Symlink,
                        bookmark = Nm.UI.Icons.Common.Star,
                        modified = Nm.UI.Icons.Action.Modify,
                        hidden = Nm.UI.Icons.Common.Hidden,
                        folder = {
                            arrow_closed = Nm.UI.Icons.Folder.ArrowClosed,
                            arrow_open = Nm.UI.Icons.Folder.ArrowOpened,
                            default = Nm.UI.Icons.Folder.Default,
                            open = Nm.UI.Icons.Folder.Opened,
                            empty = Nm.UI.Icons.Folder.Empty,
                            empty_open = Nm.UI.Icons.Folder.EmptyOpened,
                            symlink = Nm.UI.Icons.Folder.Symlink,
                            symlink_open = Nm.UI.Icons.Folder.SymlinkOpened,
                        },
                        git = {
                            unstaged = Nm.UI.Icons.Git.Unstaged,
                            staged = Nm.UI.Icons.Git.Staged,
                            unmerged = Nm.UI.Icons.Git.Unmerged,
                            renamed = Nm.UI.Icons.Git.Renamed,
                            untracked = Nm.UI.Icons.Git.Untracked,
                            deleted = Nm.UI.Icons.Git.Deleted,
                            ignored = Nm.UI.Icons.Git.Ignored,
                        },
                    },
                }
            }
        }
    end,
}

return P
