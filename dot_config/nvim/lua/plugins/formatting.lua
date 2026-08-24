return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      javascript = { "prettier" },
      typescript = { "prettier" },
    },
    format_on_save = function(bufnr)
      if vim.g.autoformat == false then
        return
      end
      return {
        timeout_ms = 500,
        lsp_fallback = true,
      }
    end,
  },
}
