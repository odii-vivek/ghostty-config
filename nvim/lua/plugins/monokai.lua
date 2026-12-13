-- Monokai Pro, Spectrum filter. Switch the filter here (pro, classic, octagon,
-- machine, ristretto, spectrum) and set LazyVim's colorscheme in personal-ui.lua.
return {
  "loctvl842/monokai-pro.nvim",
  priority = 1000,
  config = function()
    require("monokai-pro").setup({
      filter = "spectrum",
      -- Let the transparent Ghostty window show through.
      transparent_background = true,
    })
  end,
}
