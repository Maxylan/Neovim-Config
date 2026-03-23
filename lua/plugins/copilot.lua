-- In your ~/.config/nvim/lua/plugins/copilot.lua
return {
    {
        "zbirenbaum/copilot.lua",
        cmd = "Copilot",
        event = "InsertEnter",
        config = function()
            require("copilot").setup({
                suggestion = { -- ghost text
                    enabled = true,
                    auto_trigger = true,
                    keymap = {
                        accept = "<M-l>",
                        accept_word = false,
                        accept_line = false,
                        next = "<M-]>",
                        prev = "<M-[>",
                        dismiss = "<C-]>",
                        toggle_auto_trigger = false,
                    }
                },
                panel = { -- panel
                    enabled = false
                },
                filetypes = {
                    typescript = true,
                    javascript = true,
                    markdown = true,
                    html = true,
                    scss = true,
                    css = true,
                    lua = true,
                    ["*"] = false,
                },
                copilot_node_command = "/home/maxy/.nvm/versions/node/v24.11.1/bin/node",
            })
        end,
    },
    {
        "CopilotC-Nvim/CopilotChat.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        build = "make tiktoken",
        opts = {
            model = "claude-opus-4.6",
            -- Lower = focused
            -- Higher = creative
            temperature = 0.16,
            --[[
            providers = {
                get_url = function(opts) return "https://platform-ai-dev.nxt.internal.aeb.com/ai-searcher/#/chat" end,
                -- get_headers = function() return { ["Authorization"] = "Bearer " .. api_key } end,
                get_models = function() return { { id = "nxt", name = "nXt Assistant" } } end,
                prepare_input = require('CopilotChat.config.providers').copilot.prepare_input,
                prepare_output = require('CopilotChat.config.providers').copilot.prepare_output,
            },
            ]]
            window = {
                -- 'vertical', 'horizontal', 'float'
                layout = "float",
                width = 0.5,
                height = 0.4,
                row = 1
            },
            auto_insert_mode = true,
            -- Instruction files to look for in current working directory
            instruction_files = {
                '.github/copilot-instructions.md',
                '.github/agents/nxt.agent.md',
                'nxt.agent.md',
                'AGENTS.md',
            },
        },
    },
    {
        "ravitemer/mcphub.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "Joakker/lua-json5",
        },
        build = "npm install -g mcp-hub@latest",
        config = function()
            require("mcphub").setup({
                json_decode = require'json5'.parse,
            })
        end
    }
}
