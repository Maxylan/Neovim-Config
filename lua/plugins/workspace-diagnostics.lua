-- 'workspace-diagnostics', will populate "Diagnostics", ensuring you get errors
-- across multiple files, not just the ones opened.
-- @see https://github.com/artemave/workspace-diagnostics.nvim
local P = {
    "artemave/workspace-diagnostics.nvim",
    opts = {
        workspace_files = function()
            local workspace_files = vim.fn.split(vim.fn.system('git ls-files'), "\n")

            -- This saves performance/time by excluding certain paths from the list of workspace files.
            -- Paradoxically, the longer the exclude list, the slower this runs though. But I don't think it
            -- can be optimized, I imagine the real performance hit is the LSP Diagnostics check that follows.
            return Nm.ListExclude(workspace_files, {
                ".git",
                "node_modules",
                "__generated",
                "generated",
            })
        end
    }
}

-- Runs on `LspAttach`, populates your Diagnostics w/ all files of a type supported
-- by the attached LSP.
-- @see https://artem.rocks/posts/workspace_diagnostics_nvim
-- @see https://neovimcraft.com/plugin/artemave/workspace-diagnostics.nvim/
Nm.Autocmd("LspAttach", nil, function()
    for _, client in ipairs(vim.lsp.get_clients()) do
      require("workspace-diagnostics").populate_workspace_diagnostics(client, 0)
    end
end).Create("LspAttach")

return P
