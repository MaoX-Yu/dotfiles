P:add({
  {
    src = "https://github.com/gbprod/yanky.nvim",
    data = {
      event = { "BufReadPost", "BufNewFile" },
      config = function()
        require("yanky").setup({
          textobj = {
            enabled = true,
          },
        })

        P.map({
          { "<Leader>p", "<Cmd>YankyRingHistory<CR>", mode = { "n", "x" }, desc = "Yanky: open history" },
          { "y", "<Plug>(YankyYank)", mode = { "n", "x" }, desc = "Yanky: yank" },
          { "p", "<Plug>(YankyPutAfter)", mode = { "n", "x" }, desc = "Yanky: put after cursor" },
          { "P", "<Plug>(YankyPutBefore)", mode = { "n", "x" }, desc = "Yanky: put before cursor" },
          { "gp", "<Plug>(YankyGPutAfter)", mode = { "n", "x" }, desc = "Yanky: put after selection" },
          { "gP", "<Plug>(YankyGPutBefore)", mode = { "n", "x" }, desc = "Yanky: put before selection" },
          { "[y", "<Plug>(YankyCycleForward)", desc = "Yanky: cycle forward" },
          { "]y", "<Plug>(YankyCycleBackward)", desc = "Yanky: cycle backward" },
          { "]p", "<Plug>(YankyPutIndentAfterLinewise)", desc = "Yanky: put indented after cursor (linewise)" },
          { "[p", "<Plug>(YankyPutIndentBeforeLinewise)", desc = "Yanky: put indented before cursor (linewise)" },
          { ">p", "<Plug>(YankyPutIndentAfterShiftRight)", desc = "Yanky: put and indent right" },
          { "<p", "<Plug>(YankyPutIndentAfterShiftLeft)", desc = "Yanky: put and indent left" },
          { ">P", "<Plug>(YankyPutIndentBeforeShiftRight)", desc = "Yanky: put before and indent right" },
          { "<P", "<Plug>(YankyPutIndentBeforeShiftLeft)", desc = "Yanky: put before and indent left" },
          { "=p", "<Plug>(YankyPutAfterFilter)", desc = "Yanky: put after and indent" },
          { "=P", "<Plug>(YankyPutBeforeFilter)", desc = "Yanky: put before and indent" },
          {
            "iy",
            function()
              require("yanky.textobj").last_put()
            end,
            mode = { "o", "x" },
            desc = "Yanky: last put",
          },
        })
      end,
    },
  },
})
