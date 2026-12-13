-- Two text colours: cream everywhere, green for comments.
-- No additional plugins; transparent surfaces retain Ghostty's background/blur.
vim.cmd("highlight clear")
vim.o.background = "dark"
vim.g.colors_name = "two-colour"

local cream, green, background = "#d0c0a0", "#44b340", "#052329"
local function apply()
  if vim.g.colors_name ~= "two-colour" then
    return
  end
  -- Include plugin, Treesitter and language-server groups already registered.
  -- Keep links and emphasis, but remove other colours (including underlines).
  for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
    if not hl.link then
      if hl.fg then hl.fg = cream end
      if hl.bg then hl.bg = nil end
      if hl.sp then hl.sp = cream end
      hl.ctermfg, hl.ctermbg = nil, nil
      vim.api.nvim_set_hl(0, name, hl)
    end
  end
  local function set(names, value)
    for _, name in ipairs(names) do
      vim.api.nvim_set_hl(0, name, value)
    end
  end
  set({ "Normal", "NormalNC", "NormalFloat", "EndOfBuffer", "SignColumn",
    "LineNr", "WinSeparator", "FloatBorder", "NeoTreeNormal", "NeoTreeNormalNC",
    "Pmenu", "StatusLineNC", "TabLine", "TabLineFill" }, { fg = cream, bg = "NONE" })
  set({ "Comment", "@comment", "@comment.documentation", "@lsp.type.comment" },
    { fg = green, italic = false })
  set({ "String", "Character", "Number", "Boolean", "Float", "Constant",
    "Identifier", "Function", "Statement", "Conditional", "Repeat", "Label",
    "Operator", "Keyword", "Exception", "PreProc", "Type", "Special",
    "Delimiter", "Todo", "@variable", "@variable.builtin" }, { fg = cream })
  set({ "Visual", "Search", "IncSearch", "CurSearch", "PmenuSel", "TabLineSel",
    "NeoTreeCursorLine", "StatusLine" }, { fg = background, bg = cream })
  set({ "Cursor", "lCursor" }, { fg = background, bg = cream })
  set({ "CursorLine" }, { bg = "NONE" })
  set({ "CursorLineNr", "MatchParen", "Directory", "Title" }, { fg = cream, bold = true })
  for _, severity in ipairs({ "Error", "Warn", "Info", "Hint", "Ok" }) do
    set({ "Diagnostic" .. severity, "DiagnosticSign" .. severity,
      "DiagnosticVirtualText" .. severity }, { fg = cream, bold = true })
    set({ "DiagnosticUnderline" .. severity }, { sp = cream, undercurl = true })
  end
  -- Every standard syntax comment group (including language-specific captures).
  for name in pairs(vim.api.nvim_get_hl(0, {})) do
    if name:match("^@comment") or name:match("^@lsp%.type%.comment")
      or name:match("Comment$") then
      vim.api.nvim_set_hl(0, name, { fg = green })
    end
  end
  for i = 0, 15 do
    vim.g["terminal_color_" .. i] = (i == 0 or i == 8) and background or cream
  end
  vim.g.terminal_color_2, vim.g.terminal_color_10 = green, green
end

apply()
local group = vim.api.nvim_create_augroup("personal_two_colour", { clear = true })
-- Plugins can create colours when they load; reapply after their setup finishes.
local pending = false
local function refresh()
  if pending then return end
  pending = true
  vim.schedule(function()
    pending = false
    apply()
  end)
end
vim.api.nvim_create_autocmd("User", {
  group = group, pattern = { "LazyLoad", "VeryLazy" }, callback = refresh,
})
vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter", "UIEnter" }, {
  group = group, callback = refresh,
})
