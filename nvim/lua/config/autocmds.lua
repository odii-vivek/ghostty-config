-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Open the project tree on the right whenever the editor starts.
-- The directory check skips this only during the one-time plugin bootstrap.
vim.api.nvim_create_autocmd("VimEnter", {
  group = vim.api.nvim_create_augroup("personal_open_project_tree", { clear = true }),
  callback = function()
    local neo_tree = vim.fn.stdpath("data") .. "/lazy/neo-tree.nvim"
    if vim.fn.isdirectory(neo_tree) == 1 then
      vim.schedule(function()
        vim.cmd("Neotree show right")
      end)
    end
  end,
})
