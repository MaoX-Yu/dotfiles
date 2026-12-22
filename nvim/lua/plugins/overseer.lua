P:add({
  {
    src = "https://github.com/stevearc/overseer.nvim",
    data = {
      cmd = {
        "OverseerOpen",
        "OverseerClose",
        "OverseerToggle",
        "OverseerRun",
        "OverseerShell",
        "OverseerTaskAction",
      },
      event = { "BufReadPost", "BufNewFile" },
      config = function()
        require("overseer").setup({
          dap = true,
          task_list = {
            direction = "right",
          },
        })
      end,
    },
  },
})

P.map({
  { "<Leader>ow", "<Cmd>OverseerToggle<CR>", desc = "Overseer: toggle task list" },
  { "<Leader>oo", "<Cmd>OverseerRun<CR>", desc = "Overseer: run task" },
  { "<Leader>ot", "<Cmd>OverseerTaskAction<CR>", desc = "Overseer: task action" },
  { "<Leader>os", "<Cmd>OverseerShell<CR>", desc = "Overseer: run shell" },
})
