-- Diagnostics
-- (has to be run *after* LazyVim initialization to not be overriden..)
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        vim.diagnostic.config({
            underline = true,
            virtual_text = false,
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = Nm.UI.Icons.Diagnostics.Error,
                    [vim.diagnostic.severity.WARN] = Nm.UI.Icons.Diagnostics.Warn,
                    [vim.diagnostic.severity.INFO] = Nm.UI.Icons.Diagnostics.Info,
                },
                numhl = {
                    [vim.diagnostic.severity.WARN] = "WarningMsg",
                },
            },
        })
    end
})
