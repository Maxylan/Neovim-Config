local P = {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    keys = function()
        local keys = {
            {
                "<leader><DEL>",
                function(item)
                    require("harpoon"):list():remove(item)
                end,
                desc = "Un-Harpoon File",
            },
            {
                "<leader>h",
                function()
                    require("harpoon"):list():add()
                end,
                desc = "Harpoon File",
            },
            {
                "<leader>H",
                function()
                    local harpoon = require("harpoon")
                    harpoon.ui:toggle_quick_menu(harpoon:list())
                end,
                desc = "Harpoon Quick Menu",
            },
        }

        for i = 1, 9 do
            table.insert(keys, {
                "<leader>" .. i,
                function()
                    require("harpoon"):list():select(i)
                end,
                desc = "Harpoon to File " .. i,
            })
        end
        return keys
    end,
}

return P
