return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          files = {
            hidden = true,
            exclude = { "node_modules", ".git" },
            include = { ".env" },
          },
          explorer = {
            layout = { preset = "default", preview = true },
            jump = { close = true },
            win = {
              list = {
                keys = {
                  ["<C-l>"] = "nop",
                  ["<C-h>"] = "nop",
                  ["<C-j>"] = function()
                    vim.cmd([[normal! 5j]])
                  end,
                  ["<C-k>"] = function()
                    vim.cmd([[normal! 5k]])
                  end,
                },
              },
              input = {
                keys = {
                  ["<C-l>"] = "nop",
                  ["<C-h>"] = "nop",
                  ["<C-j>"] = "list_down",
                  ["<C-k>"] = "list_up",
                },
              },
            },
          },
        },
        win = {
          input = {
            keys = {
              ["<C-l>"] = { "focus_preview", mode = { "i", "n" } },
              ["<C-h>"] = { "nop", mode = { "i", "n" } },
            },
          },
          preview = {
            keys = {
              ["<C-h>"] = { "focus_input", mode = { "i", "n" } },
              ["<C-l>"] = { "nop", mode = { "i", "n" } },
            },
          },
        },
      },
    },
  },
}
