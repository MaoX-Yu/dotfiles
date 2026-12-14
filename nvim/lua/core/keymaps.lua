local map = vim.keymap.set

-- Better up/down
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true })

-- Move
map("", "gs", "^", { desc = "Goto line first non-blank" })
map("", "gh", "0", { desc = "Goto line start" })
map("", "gl", "$", { desc = "Goto line end" })
map("!", "<C-h>", "<Left>", { desc = "Move left" })
map("!", "<C-l>", "<Right>", { desc = "Move right" })
map("!", "<M-f>", "<Cmd>norm! w<CR>", { desc = "Move next word" })
map("!", "<M-b>", "<Cmd>norm! b<CR>", { desc = "Move prev word" })

-- Escape
map("i", "jj", "<Esc>", { desc = "Escape" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Escape" })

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
map({ "n", "t" }, "<C-q>", "<Cmd>close<CR>", { desc = "Close" })
map("n", "q", function()
  if vim.bo.bt ~= "" then
    return "<Cmd>close<CR>"
  end
  return "q"
end, { expr = true, desc = "Record macros" })

-- Clear search and stop snippet with <Esc>
map({ "s" }, "<Esc>", function()
  vim.snippet.stop()
  return "<Esc>"
end, { expr = true, desc = "Escape" })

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
end, { expr = true, desc = "Escape" })

-- Better indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Commenting
map("n", "gco", "o<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>", { desc = "Add comment below" })
map("n", "gcO", "O<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>", { desc = "Add comment above" })
map("n", "<C-/>", "gccj", { remap = true, desc = "Toggle comment" })
map("n", "<C-_>", "gccj", { remap = true, desc = "Toggle comment" })
map("v", "<C-/>", "gc", { remap = true, desc = "Toggle comment" })
map("v", "<C-_>", "gc", { remap = true, desc = "Toggle comment" })

-- Pack
map("n", "<Leader>l", "<Cmd>lua vim.pack.update()<CR>", { desc = "Pack" })

-- LSP
map("n", "K", vim.lsp.buf.hover, { desc = "Hover" })
map("n", "<Leader>K", "<Cmd>norm! K<CR>", { desc = "Keywordprg" })
map("n", "gd", vim.lsp.buf.definition, { desc = "Definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Declaration" })
map("n", "<Leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "<Leader>cc", vim.lsp.codelens.enable, { desc = "Show codelens" })
map("n", "<Leader>cl", "<Cmd>checkhealth vim.lsp<CR>", { desc = "LSP info" })

-- Treesitter
map({ "n", "x", "o" }, "<M-o>", function()
  if vim.treesitter.get_parser(nil, nil, { error = false }) then
    vim.treesitter.select("parent", vim.v.count1)
  else
    vim.lsp.buf.selection_range(vim.v.count1)
  end
end, { desc = "Increment selection" })
map({ "n", "x", "o" }, "<C-Space>", "<M-o>", { remap = true, desc = "Increment selection" })

map({ "x", "o" }, "<M-i>", function()
  if vim.treesitter.get_parser(nil, nil, { error = false }) then
    vim.treesitter.select("child", vim.v.count1)
  else
    vim.lsp.buf.selection_range(-vim.v.count1)
  end
end, { desc = "Decrement selection" })
map({ "x", "o" }, "<BS>", "<M-i>", { remap = true, desc = "Decrement selection" })

-- Highlights under cursor
map("n", "<Leader>ui", vim.show_pos, { desc = "Inspect pos" })
map("n", "<Leader>uI", "<Cmd>InspectTree<CR>", { desc = "Inspect tree" })

-- Quickfix
map("n", "<Leader>qf", vim.cmd.copen, { desc = "Open quickfix" })
map("n", "<Leader>qc", vim.cmd.cclose, { desc = "Close quickfix" })
map("n", "<Leader>xl", vim.cmd.lopen, { desc = "Open location list" })
map("n", "<Leader>xc", vim.cmd.lclose, { desc = "Close location list" })
map("n", "<Leader>xd", vim.diagnostic.setloclist, { desc = "Diagnostics list" })

-- Notification
map("n", "<Leader>n", "<Cmd>messages<CR>", { desc = "Notification" })

-- Clear search, diff update and redraw
-- taken from runtime/lua/_editor.lua
map(
  "n",
  "<Leader>ur",
  "<Cmd>nohlsearch<Bar>diffupdate<Bar>normal! <C-l><CR>",
  { desc = "Redraw / Clear hlsearch / Diff update" }
)

-- Buffers
map("n", "<Leader>bb", "<Cmd>e #<CR>", { desc = "Switch to other buffer" })
map("n", "<Leader>bC", "<Cmd>:bd<CR>", { desc = "Close buffer and window" })

-- Resize window using <ctrl> arrow keys
map("n", "<C-Up>", "<Cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<C-Down>", "<Cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<Cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<Cmd>vertical resize +2<CR>", { desc = "Increase window width" })

-- Windows
map("n", "<Leader>w", "<C-w>", { desc = "Windows", remap = true })

-- Tabs
map("n", "[<Tab>", "<Cmd>tabprevious<CR>", { desc = "Previous tab" })
map("n", "]<Tab>", "<Cmd>tabnext<CR>", { desc = "Next tab" })
map("n", "<Leader><Tab>[", "<Cmd>tabfirst<CR>", { desc = "First tab" })
map("n", "<Leader><Tab>]", "<Cmd>tablast<CR>", { desc = "Last tab" })
map("n", "<Leader><Tab><Tab>", "<Cmd>tabnew<CR>", { desc = "New tab" })
map("n", "<Leader><Tab>c", "<Cmd>tabclose<CR>", { desc = "Close tab" })
map("n", "<Leader><Tab>o", "<Cmd>tabonly<CR>", { desc = "Close other tabs" })
