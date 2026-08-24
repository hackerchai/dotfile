return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      ["*"] = {
        keys = {
          -- JetBrains style navigation
          { "<D-b>", vim.lsp.buf.definition, desc = "Go to Definition" },
          { "<D-B>", vim.lsp.buf.type_definition, desc = "Go to Type Definition" },
          { "<D-i>", vim.lsp.buf.implementation, desc = "Go to Implementation" },
          { "<D-R>", vim.lsp.buf.rename, desc = "Rename" },
          { "<D-k>", vim.lsp.buf.hover, desc = "Quick Documentation" },
          { "<M-CR>", vim.lsp.buf.code_action, desc = "Show Context Actions" },
          {
            "<D-l>",
            function()
              vim.lsp.buf.format({ async = true })
            end,
            desc = "Reformat Code",
          },
          -- Find usages
          { "gr", vim.lsp.buf.references, desc = "Find Usages" },
          -- Diagnostic navigation
          { "[d", vim.diagnostic.goto_prev, desc = "Previous Diagnostic" },
          { "]d", vim.diagnostic.goto_next, desc = "Next Diagnostic" },
        },
      },
      lua_ls = {
        settings = {
          Lua = {
            runtime = {
              version = "LuaJIT",
            },
            diagnostics = {
              globals = { "vim" },
              disable = { "missing-fields" },
            },
            workspace = {
              checkThirdParty = false,
              library = {
                vim.env.VIMRUNTIME,
              },
            },
            completion = {
              callSnippet = "Replace",
            },
            format = {
              enable = true,
            },
            telemetry = {
              enable = false,
            },
          },
        },
      },
    },
  },
}
