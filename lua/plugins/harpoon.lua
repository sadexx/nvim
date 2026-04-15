return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = { "nvim-lua/plenary.nvim" },
  -- Load immediately — harpoon state must be available before buffer reads
  lazy = false,
  config = function()
    local harpoon = require("harpoon")
    harpoon:setup()

    local map = vim.keymap.set

    -- Add current file to harpoon list
    map("n", "<leader>a", function() harpoon:list():add() end, { desc = "Harpoon: add file" })

    -- Toggle the quick menu
    map("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Harpoon: menu" })

    -- Jump to slots 1–4
    map("n", "<C-1>", function() harpoon:list():select(1) end, { desc = "Harpoon: file 1" })
    map("n", "<C-2>", function() harpoon:list():select(2) end, { desc = "Harpoon: file 2" })
    map("n", "<C-3>", function() harpoon:list():select(3) end, { desc = "Harpoon: file 3" })
    map("n", "<C-4>", function() harpoon:list():select(4) end, { desc = "Harpoon: file 4" })

    -- Cycle through list
    map("n", "<C-S-p>", function() harpoon:list():prev() end, { desc = "Harpoon: prev" })
    map("n", "<C-S-n>", function() harpoon:list():next() end, { desc = "Harpoon: next" })
  end,
}
