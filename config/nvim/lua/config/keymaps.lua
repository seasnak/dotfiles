-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local map = LazyVim.safe_keymap_set

-- disable ctrl+/ terminal
vim.keymap.del({ "n", "t" }, "<C-/>")
vim.keymap.del({ "n", "t" }, "<C-_>")

-- terminal settings
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "[T]erminal [E]scape" })

-- terminal menu
map("n", "<leader>tt", function()
    require("toggleterm").toggle()
end, { desc = "[T]erminal [T]oggle " })
map("n", "<leader>tf", function()
    require("toggleterm").toggle(0, nil, nil, "float")
end, { desc = "[T]erminal ([F]loating)" })
map("n", "<leader>th", function()
    require("toggleterm").toggle(0, nil, nil, "horizontal")
end, { desc = "[T]erminal ([H]orizontal)" })

-- groups
LazyVim.on_load("which-key.nvim", function()
    require("which-key").add({
        { "<leader>t", group = "terminal" },
        -- { "<leader>a", group = "annotations", icon = "󰙆" }
    })
end)
