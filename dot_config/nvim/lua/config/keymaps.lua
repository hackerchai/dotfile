-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- lua/config/keymaps.lua
local map = vim.keymap.set

-- ==================== JetBrains Style Keymaps (fzf-lua) ====================

-- Cmd-b: Go to declaration/definition
map("n", "<D-b>", function()
  vim.lsp.buf.definition()
end, { desc = "Go to Definition (Cmd-b)" })

-- Cmd-Shift-b: Go to type definition
map("n", "<D-B>", function()
  vim.lsp.buf.type_definition()
end, { desc = "Go to Type Definition (Cmd-Shift-b)" })

-- Cmd-i: Go to implementation
map("n", "<D-i>", function()
  vim.lsp.buf.implementation()
end, { desc = "Go to Implementation (Cmd-i)" })

-- Cmd-p: File picker
map("n", "<D-p>", function()
  require("fzf-lua").files()
end, { desc = "Find Files (Cmd-p)" })

-- Cmd-o: Symbol picker (current document)
map("n", "<D-o>", function()
  require("fzf-lua").lsp_document_symbols()
end, { desc = "Document Symbols (Cmd-o)" })

-- Cmd-Shift-o: Symbol picker (workspace)
map("n", "<D-O>", function()
  require("fzf-lua").lsp_workspace_symbols()
end, { desc = "Workspace Symbols (Cmd-Shift-o)" })

-- Cmd-Shift-r: Rename symbol
map("n", "<D-R>", function()
  vim.lsp.buf.rename()
end, { desc = "Rename (Cmd-Shift-r)" })

-- Cmd-[: Navigate backward
map("n", "<D-[>", "<C-o>", { desc = "Navigate Back (Cmd-[)" })

-- Cmd-]: Navigate forward
map("n", "<D-]>", "<C-i>", { desc = "Navigate Forward (Cmd-])" })

-- ==================== Additional JetBrains Common Keymaps ====================

-- Cmd-e: Recent files
map("n", "<D-e>", function()
  require("fzf-lua").oldfiles()
end, { desc = "Recent Files (Cmd-e)" })

-- Cmd-Shift-e: Recent edit locations
map("n", "<D-E>", function()
  require("fzf-lua").jumps()
end, { desc = "Jump List (Cmd-Shift-e)" })

-- Cmd-f: Search in current file
map("n", "<D-f>", function()
  require("fzf-lua").grep_curbuf()
end, { desc = "Find (Cmd-f)" })

map("n", "<D-F>", function()
  require("fzf-lua").live_grep()
end, { desc = "Find in Files (Cmd-Shift-f)" })

-- Cmd-r: Replace in current file
map("n", "<D-r>", ":%s/", { desc = "Replace (Cmd-r)" })

-- Cmd-Shift-a: Command palette
map("n", "<D-A>", function()
  require("fzf-lua").commands()
end, { desc = "Find Action (Cmd-Shift-a)" })

-- Cmd-k: Quick documentation
map("n", "<D-k>", function()
  vim.lsp.buf.hover()
end, { desc = "Quick Documentation (Cmd-k)" })

-- Alt-Enter: Code action
map("n", "<M-CR>", function()
  vim.lsp.buf.code_action()
end, { desc = "Show Context Actions (Alt-Enter)" })

-- Cmd-l: Format code
map("n", "<D-l>", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Reformat Code (Cmd-l)" })

-- Cmd-/: Toggle comment
map("n", "<D-/>", "gcc", { remap = true, desc = "Comment Line (Cmd-/)" })
map("v", "<D-/>", "gc", { remap = true, desc = "Comment Selection (Cmd-/)" })

-- Cmd-d: Duplicate line
map("n", "<D-d>", "yyp", { desc = "Duplicate Line (Cmd-d)" })

-- Cmd-Shift-d: Toggle breakpoint
map("n", "<D-D>", function()
  require("dap").toggle_breakpoint()
end, { desc = "Toggle Breakpoint (Cmd-Shift-d)" })

-- Cmd-w: Close buffer
map("n", "<C-w>", "<cmd>bd<cr>", { desc = "Close Tab (Cmd-w)" })

-- Cmd-Shift-w: Close all other buffers
map("n", "<C-W>", "<cmd>%bd|e#|bd#<cr>", { desc = "Close Other Tabs (Cmd-Shift-w)" })

-- Cmd-Shift-p: Git files
map("n", "<D-P>", function()
  require("fzf-lua").git_files()
end, { desc = "Git Files (Cmd-Shift-p)" })

-- Cmd-u: Find references
map("n", "<D-u>", function()
  require("fzf-lua").lsp_references()
end, { desc = "Find Usages (Cmd-u)" })

-- Cmd-Shift-h: Find and replace in project
map("n", "<D-H>", function()
  require("fzf-lua").grep_project()
end, { desc = "Replace in Files (Cmd-Shift-h)" })

-- Cmd-g: Go to line
map("n", "<D-g>", function()
  require("fzf-lua").blines()
end, { desc = "Go to Line (Cmd-g)" })

-- Copy relative path
vim.keymap.set("n", "<leader>yr", function()
  vim.fn.setreg("+", vim.fn.expand("%:."))
end, { desc = "Copy relative path" })

-- Copy relative path with line number
vim.keymap.set("n", "<leader>yl", function()
  vim.fn.setreg("+", vim.fn.expand("%:.") .. ":" .. vim.fn.line("."))
end, { desc = "Copy relative path with line number" })

-- Copy absolute path
vim.keymap.set("n", "<leader>ya", function()
  vim.fn.setreg("+", vim.fn.expand("%:p"))
end, { desc = "Copy absolute path" })

-- Copy filename only
vim.keymap.set("n", "<leader>yn", function()
  vim.fn.setreg("+", vim.fn.expand("%:t"))
end, { desc = "Copy filename" })

-- Copy directory path
vim.keymap.set("n", "<leader>yd", function()
  vim.fn.setreg("+", vim.fn.expand("%:h"))
end, { desc = "Copy directory path" })
