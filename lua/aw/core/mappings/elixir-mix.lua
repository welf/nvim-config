-- =============================================================================
-- Elixir & Mix Keymappings
-- =============================================================================
-- Buffer-local <leader>E* shortcuts for Elixir files (elixir, eelixir, heex)
-- Terminal: Runs mix in a Neovim terminal split at the Mix project root

local last_cmd = nil

-- Find the nearest directory containing mix.exs (falls back to cwd)
local function mix_root(bufnr)
  local mix_file = vim.fs.find("mix.exs", { path = vim.api.nvim_buf_get_name(bufnr), upward = true })[1]
  return mix_file and vim.fs.dirname(mix_file) or vim.fn.getcwd()
end

-- Open a terminal split and run the command in the given directory
local function open_term(cmd, root)
  last_cmd = { cmd = cmd, root = root }
  vim.cmd("botright 15split | enew")
  vim.fn.jobstart(cmd, { cwd = root, term = true })
  vim.cmd("startinsert")
end

-- Build a function that runs the command returned by build_cmd
local function mix(build_cmd)
  return function()
    open_term(type(build_cmd) == "function" and build_cmd() or build_cmd, mix_root(0))
  end
end

local function rerun_last()
  if not last_cmd then
    vim.notify("No previous mix command", vim.log.levels.WARN)
    return
  end
  open_term(last_cmd.cmd, last_cmd.root)
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("aw-elixir-mix-mappings", { clear = true }),
  pattern = { "elixir", "eelixir", "heex" },
  callback = function(args)
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
    end

    -- Testing
    map("<leader>Et", mix("mix test"), "Mix test (all)")
    map("<leader>Ef", mix(function()
      return "mix test " .. vim.fn.shellescape(vim.api.nvim_buf_get_name(0))
    end), "Mix test (file)")
    map("<leader>En", mix(function()
      return "mix test " .. vim.fn.shellescape(vim.api.nvim_buf_get_name(0) .. ":" .. vim.fn.line("."))
    end), "Mix test (nearest)")
    map("<leader>Er", mix("mix test --failed"), "Mix test (rerun failed)")
    map("<leader>El", rerun_last, "Mix run last command")

    -- Build & dependencies
    map("<leader>Ec", mix("mix compile"), "Mix compile")
    map("<leader>Ed", mix("mix deps.get"), "Mix deps.get")

    -- Interactive shell
    map("<leader>Ei", mix("iex -S mix"), "IEx with project (iex -S mix)")
  end,
})
