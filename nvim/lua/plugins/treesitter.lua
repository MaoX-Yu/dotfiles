P:add({
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    data = {
      config = function()
        require("nvim-treesitter").install({
          "bash",
          "c",
          "diff",
          "go",
          "gomod",
          "gosum",
          "gowork",
          "json",
          "lua",
          "luadoc",
          "markdown",
          "markdown_inline",
          "python",
          "query",
          "regex",
          "rust",
          "toml",
          "vim",
          "vimdoc",
          "yaml",
        })

        vim.api.nvim_create_autocmd("FileType", {
          group = vim.api.nvim_create_augroup("mao.treesitter", { clear = true }),
          callback = function()
            local ok = pcall(vim.treesitter.start)
            if ok then
              vim.wo.foldmethod = "expr"
              vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
              vim.bo.indentexpr = "v:lua.require('nvim-treesitter').indentexpr()"
            end
          end,
        })
      end,
    },
  },
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
    data = {
      config = function()
        require("nvim-treesitter-textobjects").setup({
          move = {
            set_jumps = true,
          },
        })

        local move = require("nvim-treesitter-textobjects.move")
        local map = vim.keymap.set

        map({ "n", "x", "o" }, "]f", function()
          move.goto_next_start("@function.outer", "textobjects")
        end, { desc = "Treesitter: next function start" })
        map({ "n", "x", "o" }, "]]", function()
          move.goto_next_start("@class.outer", "textobjects")
        end, { desc = "Treesitter: next class start" })
        map({ "n", "x", "o" }, "]z", function()
          move.goto_next_start("@fold", "folds")
        end, { desc = "Treesitter: next fold" })

        map({ "n", "x", "o" }, "]F", function()
          move.goto_next_end("@function.outer", "textobjects")
        end, { desc = "Treesitter: next function end" })
        map({ "n", "x", "o" }, "][", function()
          move.goto_next_end("@class.outer", "textobjects")
        end, { desc = "Treesitter: next class end" })

        map({ "n", "x", "o" }, "[f", function()
          move.goto_previous_start("@function.outer", "textobjects")
        end, { desc = "Treesitter: previous function start" })
        map({ "n", "x", "o" }, "[[", function()
          move.goto_previous_start("@class.outer", "textobjects")
        end, { desc = "Treesitter: previous class start" })
        map({ "n", "x", "o" }, "[z", function()
          move.goto_previous_start("@fold", "folds")
        end, { desc = "Treesitter: previous fold" })

        map({ "n", "x", "o" }, "[F", function()
          move.goto_previous_end("@function.outer", "textobjects")
        end, { desc = "Treesitter: previous function end" })
        map({ "n", "x", "o" }, "[]", function()
          move.goto_previous_end("@class.outer", "textobjects")
        end, { desc = "Treesitter: previous class end" })
      end,
    },
  },
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter-context",
    data = {
      event = { "BufReadPost", "BufNewFile" },
      config = function()
        local tsc = require("treesitter-context")
        require("utils.snacks.toggle")({
          name = "Treesitter Context",
          get = tsc.enabled,
          set = function(state)
            if state then
              tsc.enable()
            else
              tsc.disable()
            end
          end,
        }):map("<Leader>ut")

        require("treesitter-context").setup({
          mode = "cursor",
          max_lines = 3,
        })
      end,
    },
  },
})
