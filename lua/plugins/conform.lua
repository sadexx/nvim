return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    formatters_by_ft = {
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      typescript = { "prettier" },
      typescriptreact = { "prettier" },
    },
    format_on_save = {
      timeout_ms = 500,
      lsp_format = "fallback",
    },
    formatters = {
      prettier = {
        prepend_args = function()
          local global_config = vim.fn.expand("~/.prettierrc")
          if vim.fn.filereadable(global_config) == 1 then
            return { "--config", global_config }
          end
          return {}
        end,
      },
    },
  },
}
