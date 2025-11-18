 -- LSP Config
 local M =
    {
        'neovim/nvim-lspconfig',
        cmd = { 'LspInfo', 'LspInstall', 'LspStart' },
        event = { 'BufReadPre', 'BufNewFile' },
        dependencies = {
            { 'williamboman/mason-lspconfig.nvim' },
        },
        config = function()
            require('mason-lspconfig').setup({
                -- Automatically install LSPs
                automatic_installation = { exclude = { "lemminx", "clangd" } },
                ensure_installed = {
                    --[[ json ]] "jsonls",
                    --[[ yaml ]] "yamlls",
                    --[[ xml ]] "lemminx",
                    --[[ Markdown ]] "marksman",
                    --[[ Dockerfile ]] -- "dockerls",
                    --[[ Bash ]] "bashls",
                    --[[ lua, luau ]] "lua_ls",
                    --[[ Rust ]] "rust_analyzer",
                    --[[ C, C++ ]] -- "clangd",
                    --[[ C# ]] -- "omnisharp",
                    --[[ SQL ]] -- "sqlls",
                    --[[ GraphQL ]] "graphql",
                    --[[ js/ts ]] -- "eslint-lsp",
                    --[[ js/ts ]] -- "ts_ls",
                    --[[ HTML ]] "html",
                    --[[ css, scss ]] "cssls",
                    --[[ angular ]] -- "angularls",
                    --[[ php ]] -- "intelephense",
                    --[[ Java ]] -- "jdtls",
                    --[[ go ]] "gopls"
                },
                handlers = {
                    -- this first function is the "default handler"
                    -- it applies to every language server without a "custom handler"
                    function(server_name)
                        require('lspconfig')[server_name].setup({})
                    end,
                    -- Next, you can provide a dedicated handler for specific servers.
                    -- For example, a handler override for `ts_ls`:
                    ["ts_ls"] = function()
                        require("lspconfig").ts_ls.setup({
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
                        require("lspconfig").eslint.setup({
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

return M
