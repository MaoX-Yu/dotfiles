vim.g.diffs = {
  integrations = { "neogit", "gitsigns", "telescope" },
}
vim.g.diffs_diff = {}
vim.g.diffs_review = { layout = "split" }
vim.g.diffs_conflict = {}

P:add({
  "https://forge.barrettruth.com/barrettruth/diffs.nvim",
  "https://forge.barrettruth.com/barrettruth/diffs-collection.nvim",
})
