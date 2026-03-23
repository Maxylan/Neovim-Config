-- Nvim Treesitter, an interface abstraction-layer for Vim/Neovim.
-- @source https://github.com/nvim-treesitter/nvim-treesitter
-- @wiki https://github.com/nvim-treesitter/nvim-treesitter/wiki/Installation
local P = {
    "nvim-treesitter/nvim-treesitter",
    enabled = false,
    event = { "LazyFile", "VeryLazy" },
    cmd = { "TSUpdate", "TSInstall", "TSLog", "TSUninstall" },
    build = function()
        local TS = require("nvim-treesitter")
        if not TS.get_installed then
            LazyVim.error("Please restart Neovim and run `:TSUpdate` to use the `nvim-treesitter` **main** branch.")
            return
        end
        -- make sure we're using the latest treesitter util
        package.loaded["lazyvim.util.treesitter"] = nil
        LazyVim.treesitter.build(function()
            TS.update(nil, { summary = true })
        end)
    end,

    -- Treesitter Configuration
    opts = function ()
        vim.wo.foldmethod = 'expr'
        vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'

        return {
            -- @see https://github.com/nvim-treesitter/nvim-treesitter/wiki/List-of-parsers
            ensure_installed = {
                "c", "cpp", "c_sharp", "java", "scala", "regex", "bash", "lua",
                "luau", "vim", "vimdoc", "csv", "xml", "yaml", "javascript",
                "typescript", "css", "scss", "html", "http", "dockerfile",
                "go", "rust", "php", "ini", "json", "jsdoc", "markdown", "sql"
            },
            -- Candidates:
            -- { "hack", "ssh_config", "tmux" }
            sync_install = true,
            auto_install = true,
            highlight = { enable = true },
            indent = { enable = true },
            incremental_selection = {
                enable = true,
                keymaps = {
                    init_selection = "gnn", -- set to `false` to disable one of the mappings
                    node_incremental = "grn",
                    scope_incremental = "grc",
                    node_decremental = "grm",
                },
            },
        }
    end
}

return P
