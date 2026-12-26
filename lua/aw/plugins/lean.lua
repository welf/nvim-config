return {
  "Julian/lean.nvim",
  event = { "BufReadPre *.lean", "BufNewFile *.lean" },
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  init = function()
    -- lean.nvim has no setup(); its plugin/ file reads vim.g.lean_config on load
    vim.g.lean_config = {
      mappings = false, -- localleader == leader here; defaults would shadow <leader>r/s/c/d/x
      infoview = {
        autoopen = true,
        width = 50,
      },
      abbreviations = {
        enable = true,
        leader = "\\",
      },
    }
  end,
  config = function()
    -- leanls is configured by lean.nvim (not lspconfig/mason); add cmp capabilities
    vim.lsp.config("leanls", {
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("aw-lean-mappings", { clear = true }),
      pattern = "lean",
      callback = function(args)
        local map = function(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
        end
        map("<leader>Li", "<cmd>LeanInfoviewToggle<CR>", "Lean: toggle infoview")
        map("<leader>Lg", "<cmd>LeanGotoInfoview<CR>", "Lean: go to infoview")
        map("<leader>Lr", "<cmd>LeanRestartFile<CR>", "Lean: restart file")
        map("<leader>Lp", "<cmd>LeanInfoviewPinTogglePause<CR>", "Lean: pause infoview")
        map("<leader>Ls", "<cmd>LeanSorryFill<CR>", "Lean: fill sorries")
        map("<leader>La", "<cmd>LeanAbbreviationsReverseLookup<CR>", "Lean: how to type char")
      end,
    })
  end,
}
