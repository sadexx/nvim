return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000, -- load before all other plugins
  opts = {
    style = "night", -- night | storm | moon | day
    transparent = true,
    terminal_colors = true,
    styles = {
      comments = { italic = true },
      keywords = { italic = true },
    },
  },
  config = function(_, opts)
    require("tokyonight").setup(opts)
    vim.cmd.colorscheme("tokyonight")
  end,
}
