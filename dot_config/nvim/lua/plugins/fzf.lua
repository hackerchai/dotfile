return {
  "ibhagwan/fzf-lua",
  keys = {
    { "<D-p>", "<cmd>FzfLua files<cr>", desc = "Find Files" },
    { "<D-o>", "<cmd>FzfLua lsp_document_symbols<cr>", desc = "Document Symbols" },
    { "<D-O>", "<cmd>FzfLua lsp_workspace_symbols<cr>", desc = "Workspace Symbols" },
    { "<D-e>", "<cmd>FzfLua oldfiles<cr>", desc = "Recent Files" },
    { "<D-F>", "<cmd>FzfLua live_grep<cr>", desc = "Find in Files" },
  },
}
