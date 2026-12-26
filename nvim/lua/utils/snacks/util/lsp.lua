-- Adapted from folke/snacks.nvim v2.32.0 (f0b5369); modified locally.
-- Apache-2.0. See ATTRIBUTION.md.
---@class mao.snacks.lsp
local M = {}

--- Adapt legacy bound LSP client functions to colon-style methods.
---@param client vim.lsp.Client
---@return vim.lsp.Client
function M.wrap(client)
  local meta = getmetatable(client)
  if meta and meta.request then
    return client
  end
  ---@diagnostic disable-next-line: undefined-field
  if client.wrapped then
    return client
  end
  local methods = { "request", "request_sync", "supports_method", "cancel_request", "notify" }
  -- old style
  return setmetatable({ wrapped = true }, {
    __index = function(_, k)
      if k == "supports_method" then
        -- supports_method doesn't support the bufnr argument
        return function(_, method)
          return client[k](method)
        end
      end
      if vim.tbl_contains(methods, k) then
        return function(_, ...)
          return client[k](...)
        end
      end
      return client[k]
    end,
  })
end

return M
