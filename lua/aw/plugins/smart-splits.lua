return {
  "mrjones2014/smart-splits.nvim",
  version = "^3",
  lazy = false,
  dependencies = {
    -- v3 moved multiplexer support out of core; this needs the matching WezTerm
    -- plugin in ~/.config/wezterm/plugins.lua (smart-splits-nvim/backend-wezterm)
    { "smart-splits-nvim/backend-wezterm", opts = {} },
  },
  config = function()
    require("smart-splits").setup({
      resize = { amount = 3 },
      -- only applies inside Neovim; crossing into WezTerm panes follows the
      -- WezTerm plugin's own at_edge
      move = { at_edge = "wrap" },
      mux = { backend = "smart-splits-backend-wezterm" },
      ignored_buftypes = { "nofile", "quickfix", "prompt" },
      ignored_filetypes = { "NvimTree", "neo-tree" },
    })

    -- Moving between splits
    vim.keymap.set("n", "<C-h>", require("smart-splits").move_cursor_left, { desc = "Move cursor left" })
    vim.keymap.set("n", "<C-j>", require("smart-splits").move_cursor_down, { desc = "Move cursor down" })
    vim.keymap.set("n", "<C-k>", require("smart-splits").move_cursor_up, { desc = "Move cursor up" })
    vim.keymap.set("n", "<C-l>", require("smart-splits").move_cursor_right, { desc = "Move cursor right" })

    -- Resizing splits
    vim.keymap.set("n", "<A-h>", require("smart-splits").resize_left, { desc = "Resize split left" })
    vim.keymap.set("n", "<A-j>", require("smart-splits").resize_down, { desc = "Resize split down" })
    vim.keymap.set("n", "<A-k>", require("smart-splits").resize_up, { desc = "Resize split up" })
    vim.keymap.set("n", "<A-l>", require("smart-splits").resize_right, { desc = "Resize split right" })

    -- Swapping buffers between splits
    vim.keymap.set("n", "<leader><leader>h", require("smart-splits").swap_buf_left, { desc = "Swap buffer left" })
    vim.keymap.set("n", "<leader><leader>j", require("smart-splits").swap_buf_down, { desc = "Swap buffer down" })
    vim.keymap.set("n", "<leader><leader>k", require("smart-splits").swap_buf_up, { desc = "Swap buffer up" })
    vim.keymap.set("n", "<leader><leader>l", require("smart-splits").swap_buf_right, { desc = "Swap buffer right" })
  end,
}
