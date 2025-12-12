-- Mason, automatically installs & manages LSP's.
local P = {
    'mason-org/mason-lspconfig.nvim',
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
    },
    lazy = false,
    opts = {
        -- Automatically install LSPs
        automatic_installation = { exclude = { "gopls", "clangd" } },
        ensure_installed = {
            --[[ json ]] "jsonls",
            --[[ yaml ]] "yamlls",
            --[[ xml ]] "lemminx",
            --[[ Markdown ]] "marksman",
            --[[ Dockerfile ]] "dockerls",
            --[[ Bash ]] "bashls",
            --[[ lua, luau ]] "lua_ls",
            --[[ Rust ]] "rust_analyzer",
            --[[ C, C++ ]] -- "clangd",
            --[[ C# ]] -- "omnisharp",
            --[[ SQL ]] -- "sqlls",
            --[[ GraphQL ]] "graphql",
            --[[ js/ts ]] "eslint",
            --[[ js/ts ]] "ts_ls",
            --[[ HTML ]] "html",
            --[[ css, scss ]] "cssls",
            --[[ css, scss ]] "css_variables",
            --[[ css, scss ]] "somesass_ls",
            --[[ angular ]] -- "angularls",
            --[[ php ]] -- "intelephense",
            --[[ Java ]] -- "jdtls",
            --[[ go ]] -- "gopls"
        },
    },
    config = function()
        require('mason-lspconfig').setup({
            handlers = {
                -- this first function is the "default handler"
                -- it applies to every language server without a "custom handler"
                function(server_name)
                    vim.lsp.config(server_name, {})
                end,
                -- Next, you can provide a dedicated handler for specific servers.
                -- For example, a handler override for `ts_ls`:
                ["ts_ls"] = function()
                    vim.lsp.config("ts_ls", {
                        root_markers = {
                            '.editorconfig',
                            '.eslint-aeb-nxt.json',
                            "tsconfig.json",
                            "jsconfig.json",
                            "package.json",
                            ".git"
                        }
                    })
                end,
                ["eslint"] = function()
                    vim.lsp.config("eslint", {
                        workspace_required = true,
                        workingDirectory = { mode = 'auto' },
                        root_dir = function(bufnr, on_dir)
                            local root_file_patterns = {
                                '.eslint-aeb-nxt.json',
                                '.eslintrc',
                                '.eslintrc.js',
                                '.eslintrc.cjs',
                                '.eslintrc.yaml',
                                '.eslintrc.yml',
                                '.eslintrc.json',
                                'eslint.config.js',
                                'eslint.config.mjs',
                                'eslint.config.cjs',
                                'eslint.config.ts',
                                'eslint.config.mts',
                                'eslint.config.cts',
                            }

                            local fname = vim.api.nvim_buf_get_name(bufnr)
                            root_file_patterns = util.insert_package_json(root_file_patterns, 'eslintConfig', fname)
                            on_dir(vim.fs.dirname(vim.fs.find(root_file_patterns, { path = fname, upward = true })[1]))
                        end
                    })
                end
            }
        })
    end
}

return P
