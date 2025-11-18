-- Disable auto-formatting for Django HTML templates
return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      -- Disable formatting for Django HTML templates
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      
      -- Completely disable formatting for HTML files
      opts.formatters_by_ft.html = {}
      
      -- Or disable only for specific Django template files
      opts.format_on_save = function(bufnr)
        local bufname = vim.api.nvim_buf_get_name(bufnr)
        
        -- Skip formatting for Django template files
        if bufname:match("templates/.*%.html$") then
          return false
        end
        
        -- Default format on save behavior for other files
        return { timeout_ms = 500, lsp_fallback = true }
      end
      
      return opts
    end,
  },
  
  -- Also disable prettier for HTML files
  {
    "prettier/vim-prettier",
    ft = { "javascript", "typescript", "css", "scss", "json", "yaml" },
    -- Explicitly remove HTML from the filetypes
  },
}