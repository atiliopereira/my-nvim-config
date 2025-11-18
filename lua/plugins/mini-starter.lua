return {
  {
    "nvim-mini/mini.starter",
    version = false, -- wait for new 0.8.0 release to put it back on semver
    event = "VimEnter",
    opts = function()
      local logo = table.concat({
        "            ██╗      █████╗ ███████╗██╗   ██╗██╗   ██╗██╗███╗   ███╗          Z",
        "            ██║     ██╔══██╗╚══███╔╝╚██╗ ██╔╝██║   ██║██║████╗ ████║      Z   ",
        "            ██║     ███████║  ███╔╝  ╚████╔╝ ██║   ██║██║██╔████╔██║  z       ",
        "            ██║     ██╔══██║ ███╔╝    ╚██╔╝  ╚██╗ ██╔╝██║██║╚██╔╝██║ z        ",
        "            ███████╗██║  ██║███████╗   ██║    ╚████╔╝ ██║██║ ╚═╝ ██║          ",
        "            ╚══════╝╚═╝  ╚═╝╚══════╝   ╚═╝     ╚═══╝  ╚═╝╚═╝     ╚═╝          ",
      }, "\n")
      local pad = string.rep(" ", 22)
      local new_section = function(name, action, section)
        return { name = name, action = action, section = pad .. section }
      end

      local starter = require("mini.starter")
      --stylua: ignore
      local config = {
        evaluate_single = true,
        header = logo,
        items = {
          new_section("f 🔍 Find file",       function() require("telescope.builtin").find_files() end,                        "Telescope"),
          new_section("r 📋 Recent files",    function() require("telescope.builtin").oldfiles() end,                          "Telescope"),
          new_section("g 🔎 Find text",       function() require("telescope.builtin").live_grep() end,                         "Telescope"),
          new_section("c ⚙️  Config",          function() require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") }) end, "Config"),
          new_section("x 🔌 Lazy Extras",     function() vim.cmd("LazyExtras") end,                                  "Config"),
          new_section("l 💤 Lazy",            function() vim.cmd("Lazy") end,                                        "Config"),
          new_section("n 📄 New file",        function() vim.cmd("ene | startinsert") end,                           "Built-in"),
          new_section("q ❌ Quit",            function() vim.cmd("qa") end,                                          "Built-in"),
          new_section("s 💾 Restore session", function() require("persistence").load() end,        "Session"),
        },
        content_hooks = {
          starter.gen_hook.adding_bullet(pad .. "  ", false),
          starter.gen_hook.aligning("center", "center"),
        },
      }
      return config
    end,
    config = function(_, config)
      -- close Lazy and re-open when starter is ready
      if vim.o.filetype == "lazy" then
        vim.cmd("close")
        vim.api.nvim_create_autocmd("User", {
          pattern = "MiniStarterOpened",
          callback = function()
            require("lazy").show()
          end,
        })
      end

      local starter = require("mini.starter")
      starter.setup(config)

      vim.api.nvim_create_autocmd("User", {
        pattern = "LazyVimStarted",
        callback = function(ev)
          local stats = require("lazy").stats()
          local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
          local pad_footer = string.rep(" ", 8)
          starter.config.footer = pad_footer .. "⚡ Neovim loaded " .. stats.count .. " plugins in " .. ms .. "ms"
          pcall(starter.refresh)
        end,
      })
    end,
  },
}