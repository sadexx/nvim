return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    -- Native sorter: significantly faster than the Lua fallback.
    -- Requires cmake and gcc/clang to build.
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
      cond = vim.fn.executable("make") == 1,
    },
  },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<CR>",              desc = "Find files" },
    { "<leader>fg", "<cmd>Telescope live_grep<CR>",               desc = "Live grep" },
    { "<leader>fb", "<cmd>Telescope buffers<CR>",                 desc = "Buffers" },
    { "<leader>fh", "<cmd>Telescope help_tags<CR>",               desc = "Help tags" },
    { "<leader>fd", "<cmd>Telescope diagnostics<CR>",             desc = "Diagnostics" },
    { "<leader>fr", "<cmd>Telescope oldfiles<CR>",                desc = "Recent files" },
    { "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>",    desc = "Document symbols" },
  },
  config = function()
    local telescope = require("telescope")
    local actions = require("telescope.actions")

    telescope.setup({
      defaults = {
        path_display = { "smart" },
        -- Disable treesitter-based previewer highlighting.
        -- vim.treesitter.language.ft_to_lang() was removed in Neovim 0.10;
        -- Telescope HEAD hasn't patched all call sites yet.
        preview = {
          treesitter = false,
        },
        mappings = {
          i = {
            ["<C-k>"] = actions.move_selection_previous,
            ["<C-j>"] = actions.move_selection_next,
            ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
          },
        },
      },
    })

    pcall(telescope.load_extension, "fzf")
  end,
}
