P:add({
  {
    src = "https://github.com/lewis6991/gitsigns.nvim",
    data = {
      config = function()
        require("gitsigns").setup({
          signs = {
            add = { text = "▎" },
            change = { text = "▎" },
            changedelete = { text = "▎" },
            untracked = { text = "▎" },
          },
          signs_staged = {
            add = { text = "▎" },
            change = { text = "▎" },
            changedelete = { text = "▎" },
          },
          on_attach = function(bufnr)
            local gitsigns = require("gitsigns")

            local function map(mode, l, r, desc)
              vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
            end

            -- Navigation
            map("n", "]g", function()
              if vim.wo.diff then
                vim.cmd.normal({ "]c", bang = true })
              else
                gitsigns.nav_hunk("next")
              end
            end, "Git: next hunk")
            map("n", "[g", function()
              if vim.wo.diff then
                vim.cmd.normal({ "[c", bang = true })
              else
                gitsigns.nav_hunk("prev")
              end
            end, "Git: prev hunk")
            map("n", "]G", function()
              gitsigns.nav_hunk("last")
            end, "Git: last hunk")
            map("n", "[G", function()
              gitsigns.nav_hunk("first")
            end, "Git: first hunk")

            -- Actions
            map("n", "<Leader>gh", gitsigns.stage_hunk, "Git: stage hunk")
            map("n", "<Leader>gH", gitsigns.stage_buffer, "Git: stage buffer")
            map("v", "<Leader>gh", function()
              gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
            end, "Git: stage line")
            map("n", "<Leader>gr", gitsigns.reset_hunk, "Git: reset hunk")
            map("n", "<Leader>gR", gitsigns.reset_buffer, "Git: reset buffer")
            map("v", "<Leader>gr", function()
              gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
            end, "Git: reset line")

            map("n", "<Leader>gp", gitsigns.preview_hunk, "Git: preview hunk")
            map("n", "<Leader>gi", gitsigns.preview_hunk_inline, "Git: preview hunk inline")

            map("n", "<Leader>gb", function()
              gitsigns.blame_line({ full = true })
            end, "Git: blame line")

            map("n", "<Leader>gd", gitsigns.diffthis, "Git: diff")
            map("n", "<Leader>gD", function()
              gitsigns.diffthis("~")
            end, "Git: diff head")

            map("n", "<Leader>gq", gitsigns.setqflist, "Git: set quickfix (buffer)")
            map("n", "<Leader>gQ", function()
              gitsigns.setqflist("all")
            end, "Git: set quickfix")

            -- Toggles
            map("n", "<Leader>gl", gitsigns.toggle_current_line_blame, "Git: toggle blame line")
            map("n", "<Leader>gw", gitsigns.toggle_word_diff, "Git: toggle word diff")

            -- Text object
            map({ "o", "x" }, "ih", gitsigns.select_hunk, "Git: select hunk")
          end,
        })
      end,
    },
  },
})
