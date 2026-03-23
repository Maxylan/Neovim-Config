-- LSP Config
local P = {
    {
        "hrsh7th/nvim-cmp",
        version = false,
        event = "InsertEnter",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
        },
        opts = function(_, opts)
            vim.lsp.config("*", { capabilities = require("cmp_nvim_lsp").default_capabilities() })
            vim.api.nvim_set_hl(0, "CmpGhostText", { link = "Comment", default = true })

            local ls = require("luasnip")
            local cmp = require("cmp")

            return {
                snippet = {
                    expand = function(args)
                        ls.lsp_expand(args.body)
                    end,
                },
                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },
                mapping = vim.tbl_extend("force", opts.mapping, {
                    -- These all seem to be overridden by LazyVim, see 'keymaps.lua'
                    ["<C-Space>"] = cmp.mapping.complete({}),
                    ["<C-e>"] = cmp.mapping.close(),
                    ["<C-u>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-d>"] = cmp.mapping.scroll_docs(4),
                    ["<CR>"] = cmp.mapping.confirm({
                        behavior = cmp.ConfirmBehavior.Replace,
                        select = false,
                    }),
                    --[[ Handled in 'blink.lua' (forced upon us by LazyVim)
                    ["<Tab>"] = cmp.mapping(function(fallback)
                        if ls.jumpable(1) then
                            ls.jump(1)
                        elseif cmp.visible() then
                            cmp.select_next()
                            -- cmp.select_next_item()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),

                    ["<S-Tab>"] = cmp.mapping(function(fallback)
                        if ls.jumpable(-1) then
                            ls.jump(-1)
                        elseif cmp.visible() then
                            cmp.select_prev()
                            -- cmp.select_prev_item()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                    ]]
                }),
                sources = {
                    -- { name = "lazydev" },
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                },
                experimental = {
                    -- only show ghost text when we show ai completions
                    ghost_text = vim.g.ai_cmp and {
                        hl_group = "CmpGhostText",
                    } or false,
                },
            }
        end,
    },
}

return P
