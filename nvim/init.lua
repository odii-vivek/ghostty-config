-- Use one file explorer only. LazyVim otherwise defaults to Snacks Explorer.
vim.g.lazyvim_explorer = "neo-tree"

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
