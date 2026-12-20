P:add({
  {
    src = "https://github.com/pyman666/agent-buffer.nvim",
    data = {
      config = function()
        require("agent-buffer").setup({
          default_profile = "pi",
          profiles = {
            pi = { cmd = { "pi" } },
          },
          auto_insert = true,
          close_on_exit = true,
        })
      end,
    },
  },
})

P.map({
  { "<leader>aa", "<Cmd>vertical AgentBuffer<CR>", mode = { "n" }, desc = "Agents: open" },
  { "<leader>al", "<Plug>(AgentBufferSendLine)", mode = { "n" }, remap = true, desc = "Agents: send line" },
  { "<leader>av", "<Plug>(AgentBufferSendVisual)", mode = { "x" }, remap = true, desc = "Agents: send selection" },
})
