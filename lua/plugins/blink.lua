local P = {
    "saghen/blink.cmp",
    opts = function(_, opts)
        local ls = require("luasnip")

        opts.keymap = vim.tbl_extend("force", opts.keymap, {
            ["<Tab>"] = {
                function(cmp)
                    if ls.jumpable(1) then
                        return ls.jump(1)
                    end

                    return cmp.select_next()
                end,
                "snippet_forward",
                "fallback",
            },
            ["<S-Tab>"] = {
                function(cmp)
                    if ls.jumpable(-1) then
                        return ls.jump(-1)
                    end

                    return cmp.select_prev()
                end,
                "snippet_backward",
                "fallback",
            },
        })

        return opts
    end,
}

return P
