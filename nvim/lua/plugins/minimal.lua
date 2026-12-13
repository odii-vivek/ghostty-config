-- Plain editing mode: no file tree, tabs, status bar, or start dashboard.
-- Keeps the Monokai Pro theme and the Vim options from config/options.lua.
-- To bring any of these back, change enabled = false to enabled = true.
return {
  { "nvim-neo-tree/neo-tree.nvim", enabled = false },
  { "akinsho/bufferline.nvim", enabled = false },
  { "nvim-lualine/lualine.nvim", enabled = false },
  { "folke/snacks.nvim", opts = { dashboard = { enabled = false } } },
}
