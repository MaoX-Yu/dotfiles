P:add({
  {
    src = "https://github.com/folke/persistence.nvim",
    data = {
      config = function()
        require("persistence").setup({})
      end,
    },
  },
})

-- stylua: ignore
P.map({
  { "<Leader>Ss", function() require("persistence").load() end, desc = "Session: restore for cwd" },
  { "<Leader>SS", function() require("persistence").select() end, desc = "Session: select" },
  { "<Leader>Sl", function() require("persistence").load({ last = true }) end, desc = "Session: restore last" },
  { "<Leader>Sd", function() require("persistence").stop() end, desc = "Session: don't save" },
})
