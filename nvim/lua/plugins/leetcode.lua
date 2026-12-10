P:add({
  {
    src = "https://github.com/kawre/leetcode.nvim",
    data = {
      config = function()
        local opts = {
          ---@type lc.lang
          lang = "python3",
          cn = { -- leetcode.cn
            enabled = true,
          },
        }
        require("leetcode").setup(opts --[[@as lc.UserConfig]])
      end,
    },
  },
})
