-- Native diagnostic virtual lines (built into Neovim >= 0.11, replaces lsp_lines.nvim)
local M = {}

-- Remember the last enabled config so toggling back on restores its options
local last_enabled = { current_line = true }

function M.toggle()
  local current = vim.diagnostic.config().virtual_lines
  if current then
    last_enabled = current
    vim.diagnostic.config({ virtual_lines = false })
  else
    vim.diagnostic.config({ virtual_lines = last_enabled })
  end
end

vim.diagnostic.config({
  virtual_text = true, -- Show diagnostics after the end of each line
  virtual_lines = { current_line = true }, -- Expanded diagnostics under the cursor line only
})

return M
