P:add({
  "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
  {
    src = "https://github.com/nvim-telescope/telescope.nvim",
    data = {
      config = function()
        require("telescope").setup({
          defaults = {
            layout_strategy = "bottom_pane",
            borderchars = {
              prompt = { "─", " ", " ", " ", "─", "─", " ", " " },
              results = { " " },
              preview = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
            },
            sorting_strategy = "ascending",
            preview = {
              hide_on_startup = true,
            },
            mappings = {
              i = {
                ["<M-p>"] = require("telescope.actions.layout").toggle_preview,
              },
              n = {
                ["<M-p>"] = require("telescope.actions.layout").toggle_preview,
              },
            },
          },
        })
        require("telescope").load_extension("fzf")

        local action_state = require("telescope.actions.state")
        local actions = require("telescope.actions")
        local builtin = require("telescope.builtin")
        local path_utils = require("telescope.utils")
        local themes = require("telescope.themes")

        local is_uri = path_utils.is_uri
        path_utils.is_uri = function(filename)
          if filename:match("^%a:[/\\]") then
            return false
          end
          return is_uri(filename)
        end

        local function select_one(prompt, choices, opts, on_choice)
          opts = opts or {}

          local content_width = 0
          for _, choice in ipairs(choices) do
            content_width = math.max(content_width, vim.fn.strwidth(choice.label))
          end
          local needed_width = math.max(vim.fn.strwidth(prompt) + 2, content_width + 6)

          opts = vim.tbl_deep_extend("keep", opts, {
            layout_config = {
              width = function(_, max_columns, _)
                return math.min(math.max(80, needed_width), max_columns)
              end,
              height = function(_, _, max_lines)
                return math.min(#choices + 4, max_lines)
              end,
            },
          })
          opts = themes.get_dropdown(opts) --[[@as table]]
          require("telescope.pickers")
            .new(opts, {
              prompt_title = prompt,
              finder = require("telescope.finders").new_table({
                results = choices,
                entry_maker = function(choice)
                  return {
                    display = choice.label,
                    ordinal = choice.label,
                    value = choice,
                  }
                end,
              }),
              sorter = require("telescope.config").values.generic_sorter(opts),
              attach_mappings = function(prompt_bufnr)
                actions.select_default:replace(function()
                  local selection = action_state.get_selected_entry()
                  actions.close(prompt_bufnr)
                  on_choice(selection and selection.value, selection and selection.value.index)
                end)
                return true
              end,
            })
            :find()
        end

        vim.ui.select = function(items, opts, on_choice)
          opts = opts or {}
          local choices = {}
          for i, item in ipairs(items) do
            local label = opts.format_item and opts.format_item(item) or tostring(item)
            choices[i] = { index = i, item = item, label = label }
          end

          select_one(opts.prompt or "Select", choices, { kind = opts.kind }, function(value)
            if value then
              on_choice(value.item, value.index)
            else
              on_choice(nil, nil)
            end
          end)
        end

        local function smart()
          if vim.fs.find(".git", { upward = true })[1] then
            builtin.git_files()
          else
            builtin.find_files()
          end
        end

        local function buffer_path_display(_, path)
          return vim.fn.fnamemodify(path, ":.")
        end

        local function grep_string()
          local mode = vim.fn.mode(true)
          local search
          if mode == "V" then
            local s = vim.fn.getpos("'<")
            local e = vim.fn.getpos("'>")
            local vlines = vim.fn.getline(s[2], e[2]) --[[@as string[] ]]
            search = table.concat(vlines, "\n")
          elseif mode:find("[v\22]") then
            local s = vim.fn.getpos("'<")
            local e = vim.fn.getpos("'>")
            local lines = vim.fn.getline(s[2], e[2]) --[[@as string[] ]]
            if #lines > 0 then
              lines[1] = string.sub(lines[1], s[3])
              if #lines == 1 then
                lines[1] = string.sub(lines[1], 1, e[3] - s[3] + 1)
              else
                lines[#lines] = string.sub(lines[#lines], 1, e[3])
              end
              search = table.concat(lines, "\n")
            end
          else
            search = vim.fn.expand("<cword>")
          end
          builtin.grep_string({ search = search })
        end

        -- stylua: ignore
        P.map({
          -- Top Pickers
          { "<Leader><Space>", smart, desc = "Find: smart files" },
          { "<Leader>,", function() builtin.buffers({ path_display = buffer_path_display }) end, desc = "Buffer: list" },
          { "<Leader>/", function() builtin.live_grep() end, desc = "Search: grep" },
          { "<Leader>:", function() builtin.command_history() end, desc = "Search: command history" },
          -- find
          { "<Leader>f", function() builtin.find_files() end, desc = "Find: files" },
          -- git
          { "<Leader>gC", function() builtin.git_branches() end, desc = "Git: branches" },
          -- Grep
          { "<Leader>sb", function() builtin.current_buffer_fuzzy_find() end, desc = "Search: buffer lines" },
          { "<Leader>sB", function() builtin.live_grep({ grep_open_files = true }) end, desc = "Search: grep open buffers" },
          { "<Leader>sg", function() builtin.live_grep() end, desc = "Search: grep" },
          { "<Leader>sw", grep_string, desc = "Search: word or selection", mode = { "n", "x" } },
          -- search
          { '<Leader>s"', function() builtin.registers() end, desc = "Search: registers" },
          { '<Leader>s/', function() builtin.search_history() end, desc = "Search: history" },
          { "<Leader>sc", function() builtin.command_history() end, desc = "Search: command history" },
          { "<Leader>sC", function() builtin.commands() end, desc = "Search: commands" },
          { "<Leader>sd", function() builtin.diagnostics({ bufnr = 0 }) end, desc = "Search: buffer diagnostics" },
          { "<Leader>sD", function() builtin.diagnostics() end, desc = "Search: diagnostics" },
          { "<Leader>sh", function() builtin.help_tags() end, desc = "Search: help pages" },
          { "<Leader>sH", function() builtin.highlights() end, desc = "Search: highlights" },
          { "<Leader>sj", function() builtin.jumplist() end, desc = "Search: jumps" },
          { "<Leader>sk", function() builtin.keymaps() end, desc = "Search: keymaps" },
          { "<Leader>sl", function() builtin.loclist() end, desc = "Search: location list" },
          { "<Leader>sm", function() builtin.marks() end, desc = "Search: marks" },
          { "<Leader>sM", function() builtin.man_pages() end, desc = "Search: man pages" },
          { "<Leader>sq", function() builtin.quickfix() end, desc = "Search: quickfix list" },
          { "<Leader>sr", function() builtin.oldfiles() end, desc = "Search: recent" },
          { "<Leader>sR", function() builtin.resume() end, desc = "Search: resume" },
          { "<Leader>uC", function() builtin.colorscheme() end, desc = "UI: colorschemes" },
          -- LSP
          { "<Leader>ss", function() builtin.lsp_document_symbols() end, desc = "LSP: document symbols" },
          { "<Leader>sS", function() builtin.lsp_workspace_symbols() end, desc = "LSP: workspace symbols" },
        })
      end,
    },
  },
})
