P:add({
  {
    src = "https://github.com/folke/which-key.nvim",
    data = {
      config = function()
        local opts = {
          preset = "helix",
          triggers = {
            { "<Leader>", mode = { "n", "v" } },
            { "g", mode = { "n", "v" } },
            { "z", mode = { "n", "v" } },
            { "<C-w>", mode = { "n", "v" } },
            { "]", mode = { "n", "v" } },
            { "[", mode = { "n", "v" } },

            -- Marks
            { "'", mode = { "n", "v" } },
            { "`", mode = { "n", "v" } },

            -- Registers
            { '"', mode = { "n", "v" } },
            { "<C-r>", mode = { "i", "c" } },
          },
          win = {
            no_overlap = false,
          },
          expand = function(node)
            return not node.desc -- expand all nodes without a description
          end,
          icons = {
            separator = "│",
            group = "",
            mappings = false,
            keys = {
              BS = "󰁮 ",
            },
          },
          show_help = false,
          spec = {
            { "f", desc = "Motion: find next char" },
            { "F", desc = "Motion: find prev char" },
            { "t", desc = "Motion: find next char tail" },
            { "T", desc = "Motion: find prev char tail" },
            { ";", desc = "Motion: next find result" },
            { ",", desc = "Motion: prev find result" },
            { "gra", desc = "LSP: code action" },
            { "gri", desc = "LSP: implementation" },
            { "grn", desc = "LSP: rename" },
            { "grr", desc = "LSP: references" },
            { "grt", desc = "LSP: type definition" },
            { "grx", desc = "LSP: run codelens" },
            { "]d", desc = "Diagnostic: next" },
            { "[d", desc = "Diagnostic: previous" },
            { "]D", desc = "Diagnostic: last" },
            { "[D", desc = "Diagnostic: first" },
            { "<", group = "indent left" },
            { ">", group = "indent right" },
            { "=", group = "indent" },
            { "<Leader>", group = "leader" },
            { "<Leader>o", group = "overseer" },
            {
              mode = { "n", "v" },
              { "[", group = "prev" },
              { "]", group = "next" },
              { "g", group = "goto" },
              { "gr", group = "lsp" },
              { "z", group = "fold" },
              { "<Leader><Tab>", group = "tabs" },
              { "<Leader>S", group = "session" },
              { "<Leader>a", group = "ai" },
              { "<Leader>c", group = "code" },
              { "<Leader>d", group = "debug" },
              { "<Leader>g", group = "git" },
              { "<Leader>q", group = "quickfix" },
              { "<Leader>s", group = "search" },
              { "<Leader>u", group = "ui" },
              { "<Leader>x", group = "location list" },
              {
                "<Leader>b",
                group = "buffer",
                expand = function()
                  return require("which-key.extras").expand.buf()
                end,
              },
              {
                "<Leader>w",
                group = "windows",
                proxy = "<c-w>",
                expand = function()
                  return require("which-key.extras").expand.win()
                end,
              },
              { "gx", desc = "System: open with system app" },
              { "<C-_>", hidden = true },
            },
          },
        }
        require("which-key").setup(opts --[[@as wk.Opts]])
      end,
    },
  },
})
