local map = vim.keymap.set

-- Better up/down
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Move: down", expr = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Move: up", expr = true })

-- Move
map("", "gs", "^", { desc = "Move: goto line first non-blank" })
map("", "gh", "0", { desc = "Move: goto line start" })
map("", "gl", "$", { desc = "Move: goto line end" })
map("!", "<C-h>", "<Left>", { desc = "Move: left" })
map("!", "<C-l>", "<Right>", { desc = "Move: right" })
map("!", "<M-f>", "<Cmd>norm! w<CR>", { desc = "Move: next word" })
map("!", "<M-b>", "<Cmd>norm! b<CR>", { desc = "Move: prev word" })

-- Escape
map("i", "jj", "<Esc>", { desc = "Edit: escape" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Edit: escape" })

-- Add undo break-points
map("i", ",", ",<C-g>u")
map("i", ".", ".<C-g>u")
map("i", ";", ";<C-g>u")

-- Better inputs
map("!", ",,", "_")
map("!", ",.", "&")
map("!", ",/", "*")

-- Command line
map("c", "<CR>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-y>"
  end
  return "<CR>"
end, { expr = true })

-- Close
map({ "n", "t" }, "<C-q>", "<Cmd>close<CR>", { desc = "Window: close" })
map("n", "q", function()
  if vim.bo.bt ~= "" then
    return "<Cmd>close<CR>"
  end
  return "q"
end, { expr = true, desc = "Macro: record" })

-- Clear search and stop snippet with <Esc>
map({ "s" }, "<Esc>", function()
  vim.snippet.stop()
  return "<Esc>"
end, { expr = true, desc = "Edit: escape" })

-- Clear search, stop snippet, clear multicursors with <Esc> (normal mode only)
map("n", "<Esc>", function()
  local had_hlsearch = vim.v.hlsearch == 1
  vim.cmd("noh")
  vim.snippet.stop()
  if had_hlsearch then
    return ""
  end
  if _G.MultiCursor then
    _G.MultiCursor.clear(0)
  end
  return "<Esc>"
end, { expr = true, desc = "Edit: escape" })

-- Better indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Commenting
map("n", "gco", "o<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>", { desc = "Comment: add below" })
map("n", "gcO", "O<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>", { desc = "Comment: add above" })
map("n", "<C-/>", "gccj", { remap = true, desc = "Comment: toggle" })
map("n", "<C-_>", "gccj", { remap = true, desc = "Comment: toggle" })
map("v", "<C-/>", "gc", { remap = true, desc = "Comment: toggle" })
map("v", "<C-_>", "gc", { remap = true, desc = "Comment: toggle" })

-- Pack
map("n", "<Leader>l", "<Cmd>lua vim.pack.update()<CR>", { desc = "Pack: update" })

-- LSP
map("n", "K", vim.lsp.buf.hover, { desc = "LSP: hover" })
map("n", "<Leader>K", "<Cmd>norm! K<CR>", { desc = "LSP: keywordprg" })
map("n", "gd", vim.lsp.buf.definition, { desc = "LSP: definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "LSP: declaration" })
map("n", "<Leader>cd", vim.diagnostic.open_float, { desc = "LSP: line diagnostics" })
map("n", "<Leader>cc", vim.lsp.codelens.enable, { desc = "LSP: show codelens" })
map("n", "<Leader>cl", "<Cmd>checkhealth vim.lsp<CR>", { desc = "LSP: info" })

-- Treesitter
map({ "n", "x", "o" }, "<M-o>", function()
  if vim.treesitter.get_parser(nil, nil, { error = false }) then
    vim.treesitter.select("parent", vim.v.count1)
  else
    vim.lsp.buf.selection_range(vim.v.count1)
  end
end, { desc = "Select: increment" })
map({ "n", "x", "o" }, "<C-Space>", "<M-o>", { remap = true, desc = "Select: increment" })

map({ "x", "o" }, "<M-i>", function()
  if vim.treesitter.get_parser(nil, nil, { error = false }) then
    vim.treesitter.select("child", vim.v.count1)
  else
    vim.lsp.buf.selection_range(-vim.v.count1)
  end
end, { desc = "Select: decrement" })
map({ "x", "o" }, "<BS>", "<M-i>", { remap = true, desc = "Select: decrement" })

-- Highlights under cursor
map("n", "<Leader>ui", vim.show_pos, { desc = "Inspect: pos" })
map("n", "<Leader>uI", "<Cmd>InspectTree<CR>", { desc = "Inspect: tree" })

-- Quickfix
map("n", "<Leader>qf", vim.cmd.copen, { desc = "Quickfix: open" })
map("n", "<Leader>qc", vim.cmd.cclose, { desc = "Quickfix: close" })
map("n", "<Leader>xl", vim.cmd.lopen, { desc = "Loclist: open" })
map("n", "<Leader>xc", vim.cmd.lclose, { desc = "Loclist: close" })
map("n", "<Leader>xd", vim.diagnostic.setloclist, { desc = "Loclist: diagnostics" })

-- Notification
map("n", "<Leader>n", "<Cmd>messages<CR>", { desc = "Notification: messages" })

-- Clear search, diff update and redraw
-- taken from runtime/lua/_editor.lua
map(
  "n",
  "<Leader>ur",
  "<Cmd>nohlsearch<Bar>diffupdate<Bar>normal! <C-l><CR>",
  { desc = "UI: redraw / clear hlsearch / diff update" }
)

-- Buffers
map("n", "<Leader>bb", "<Cmd>e #<CR>", { desc = "Buffer: switch to other" })
map("n", "<Leader>bC", "<Cmd>:bd<CR>", { desc = "Buffer: close buffer and window" })

-- Resize window using <ctrl> arrow keys
map("n", "<C-Up>", "<Cmd>resize +2<CR>", { desc = "Window: increase height" })
map("n", "<C-Down>", "<Cmd>resize -2<CR>", { desc = "Window: decrease height" })
map("n", "<C-Left>", "<Cmd>vertical resize -2<CR>", { desc = "Window: decrease width" })
map("n", "<C-Right>", "<Cmd>vertical resize +2<CR>", { desc = "Window: increase width" })

-- Windows
map("n", "<Leader>w", "<C-w>", { desc = "Window: window commands", remap = true })

-- Tabs
map("n", "[<Tab>", "<Cmd>tabprevious<CR>", { desc = "Tab: previous" })
map("n", "]<Tab>", "<Cmd>tabnext<CR>", { desc = "Tab: next" })
map("n", "<Leader><Tab>[", "<Cmd>tabfirst<CR>", { desc = "Tab: first" })
map("n", "<Leader><Tab>]", "<Cmd>tablast<CR>", { desc = "Tab: last" })
map("n", "<Leader><Tab><Tab>", "<Cmd>tabnew<CR>", { desc = "Tab: new" })
map("n", "<Leader><Tab>c", "<Cmd>tabclose<CR>", { desc = "Tab: close" })
map("n", "<Leader><Tab>o", "<Cmd>tabonly<CR>", { desc = "Tab: close others" })
