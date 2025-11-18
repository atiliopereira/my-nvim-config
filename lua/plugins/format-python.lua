return {
  -- Disable none-ls for Python (we'll use conform + nvim-lint instead)
  {
    "nvimtools/none-ls.nvim",
    enabled = false,
  },

  -- Use conform.nvim for formatting with ruff
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.python = { "ruff_organize_imports", "ruff_format" }
    end,
  },

  -- Use nvim-lint for diagnostics
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.python = { "ruff", "mypy" }
    end,
  },

  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      -- Add these tools to ensure they're installed
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "ruff",
        "mypy",
      })
    end,
  },
}
