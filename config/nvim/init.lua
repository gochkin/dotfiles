-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- Load core Neovim settings, keymaps, and autocommands
-- All settings from the original '[[ Setting options ]]', '[[ Basic Keymaps ]]',
-- and '[[ Basic Autocommands ]]' sections are now in 'lua/core/init.lua'.
require("core")

-- Load plugin manager (lazy.nvim) and plugin configurations
-- The lazy.nvim bootstrap and the entire `require("lazy").setup({...})` block
-- are now in 'lua/plugins/init.lua'.
require("plugins")

-- Load user-specific configurations
-- This is the place for your personal settings that are not part of
-- core Neovim setup or managed plugins.
-- For now, 'lua/user/init.lua' is a placeholder.
require("user")

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et

