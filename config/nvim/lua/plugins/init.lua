-- ~/.config/nvim/lua/plugins/init.lua
-- This file handles lazy.nvim plugin manager setup.
-- It bootstraps lazy.nvim and then tells it to load all plugin
-- specifications from .lua files in this 'lua/plugins/' directory.

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    lazyrepo,
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_err_writeln("Error cloning lazy.nvim:\n" .. out) -- Changed to nvim_err_writeln
    error("Error cloning lazy.nvim:\n" .. out) -- Ensure error stops execution
  end
end ---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

-- [[ Configure and install plugins ]]
-- lazy.nvim will automatically load all *.lua files in `lua/plugins/`
-- as plugin specifications. Each file should return a table or a list of tables
-- that conform to the lazy.nvim plugin spec format.
--
-- For example comments like `require 'kickstart.plugins.debug'` or
-- `{ import = 'custom.plugins' }` from the original single-file setup
-- are no longer needed here, as their functionality is achieved by placing
-- .lua files directly in this `lua/plugins/` directory.
require("lazy").setup(
  {
    spec = {
      { import = "plugins.autopairs" },
      { import = "plugins.debug" },
      { import = "plugins.gitsigns" },
      { import = "plugins.indent_line" },
      { import = "plugins.lint" },
      { import = "plugins.neo-tree" },
      { import = "plugins.completion" },
      { import = "plugins.completion" },
      { import = "plugins.formatting" },
      { import = "plugins.lsp" },
      { import = "plugins.telescope" },
      { import = "plugins.treesitter" },
      { import = "plugins.ui" },
      { import = "plugins.utils" },
    },
    opts = {
       -- lazy.nvim's own configuration options go here
      ui = {
        -- If you are using a Nerd Font: set icons to an empty table which will use the
        -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
        icons = vim.g.have_nerd_font and {} or {
          cmd = "⌘",
          config = "🛠",
          event = "📅",
          ft = "📂",
          init = "⚙",
          keys = "🗝",
          plugin = "🔌",
          runtime = "💻",
          require = "🌙",
          source = "📄",
          start = "🚀",
          task = "📌",
          lazy = "💤 ",
        },
      },
      -- checker = { enabled = true, notify = false }, -- Optional: check for updates
      -- performance = {
      --   rtp = {
      --     -- disable some rtp plugins, add more here if you want
      --     disabled_plugins = {
      --       "gzip",
      --       "matchit",
      --       "matchparen",
      --       "netrwPlugin",
      --       "tarPlugin",
      --       "tohtml",
      --       "tutor",
      --       "zipPlugin",
      --     },
      --   },
      -- },
    }
  }
)

-- print("Plugin manager (lazy.nvim) initialized and loading from lua/plugins/ directory.") -- Optional
