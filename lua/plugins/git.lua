return {
  -- Signs in the gutter + hunk actions
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
      },
      on_attach = function(buffer)
        local gs = package.loaded.gitsigns
        local map = function(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc })
        end

        -- Navigation
        map("n", "]h", gs.next_hunk,               "Next hunk")
        map("n", "[h", gs.prev_hunk,               "Prev hunk")
        -- Actions
        map("n", "<leader>hs", gs.stage_hunk,       "Stage hunk")
        map("n", "<leader>hr", gs.reset_hunk,       "Reset hunk")
        map("n", "<leader>hS", gs.stage_buffer,     "Stage buffer")
        map("n", "<leader>hu", gs.undo_stage_hunk,  "Undo stage hunk")
        map("n", "<leader>hR", gs.reset_buffer,     "Reset buffer")
        map("n", "<leader>hp", gs.preview_hunk,     "Preview hunk")
        map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
        map("n", "<leader>hd", gs.diffthis,         "Diff this")
        -- Text object: select hunk with ih
        map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Select hunk")
      end,
    },
  },

  -- Full Git interface (:Git, :GBrowse, etc.)
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "G", "GBrowse", "Gdiffsplit" },
    keys = {
      { "<leader>gs", "<cmd>Git<CR>",             desc = "Git status" },
      { "<leader>gc", "<cmd>Git commit<CR>",      desc = "Git commit" },
      { "<leader>gp", "<cmd>Git push<CR>",        desc = "Git push" },
      { "<leader>gl", "<cmd>Git log --oneline<CR>", desc = "Git log" },
    },
  },
}
