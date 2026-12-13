return {
  -- Keep the previous theme available, but use the local two-colour theme.
  {
    "olimorris/onedarkpro.nvim",
    priority = 1000,
    opts = {
      styles = {
        comments = "italic",
      },
      options = {
        cursorline = true,
        transparency = true,
        lualine_transparency = true,
      },
      highlights = {
        NeoTreeNormal = { bg = "NONE" },
        NeoTreeNormalNC = { bg = "NONE" },
      },
    },
  },
  -- Active theme is Monokai Pro Spectrum. Set this back to "two-colour" to return to the old theme.
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "monokai-pro",
    },
  },
  {
    "akinsho/bufferline.nvim",
    opts = function(_, opts)
      opts.options.color_icons = false
      -- Colours come from the active theme; the old Two Colour overrides were removed.
      local existing_filter = opts.options.custom_filter
      opts.options.custom_filter = function(bufnr)
        if vim.api.nvim_buf_get_name(bufnr) == "" then
          return false
        end
        return existing_filter == nil or existing_filter(bufnr)
      end
    end,
  },
  -- Configure LazyVim's maintained Neo-tree integration on the right.
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      close_if_last_window = false,
      enable_git_status = true,
      enable_diagnostics = true,
      filesystem = {
        follow_current_file = { enabled = true },
        use_libuv_file_watcher = true,
        filtered_items = {
          visible = false,
          hide_dotfiles = false,
          hide_gitignored = true,
          hide_hidden = false,
          hide_by_name = { ".git" },
          never_show = { ".DS_Store" },
        },
      },
      window = {
        position = "right",
        width = 34,
      },
    },
  },
}
