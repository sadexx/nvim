return {
  "nvim-treesitter/nvim-treesitter",
  version = "v0.9.3",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" },
  opts = {
    ensure_installed = {
      "typescript", "tsx", "javascript",
      "c", "cpp",
      "lua", "vim", "vimdoc",
      "json", "yaml", "markdown", "markdown_inline",
    },
    highlight = { enable = true },
    indent = { enable = true },
    -- Incremental selection: use <CR> to expand, <BS> to shrink
    incremental_selection = {
      enable = true,
      keymaps = {
        init_selection = "<CR>",
        node_incremental = "<CR>",
        node_decremental = "<BS>",
      },
    },
  },
  config = function(_, opts)
    require("nvim-treesitter.config").setup(opts)
  end,
}
