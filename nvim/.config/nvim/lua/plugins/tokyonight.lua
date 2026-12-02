vim.pack.add({
  "https://github.com/folke/tokyonight.nvim"
})

-- Only comments, strings, constants and numbers get color.
-- Everything else is plain text.
local function overrides(c)
  local plain = { fg = c.fg, bold = false, italic = false }
  return {
    Comment = { fg = c.yellow, italic = true },
    String = { fg = c.green },
    Constant = { fg = c.blue },
    Number = { fg = c.magenta },
    Float = { fg = c.magenta },

    Boolean = plain,
    Character = plain,
    Identifier = plain,
    Function = plain,
    Statement = plain,
    Conditional = plain,
    Repeat = plain,
    Label = plain,
    Operator = plain,
    Keyword = plain,
    Exception = plain,
    PreProc = plain,
    Include = plain,
    Define = plain,
    Macro = plain,
    PreCondit = plain,
    Type = plain,
    StorageClass = plain,
    Structure = plain,
    Typedef = plain,
    Special = plain,
    SpecialChar = plain,
    Tag = plain,
    Delimiter = plain,
    SpecialComment = plain,

    ["@constructor"] = plain,
    ["@constant.builtin"] = plain,
    ["@function.method.call"] = plain,
    ["@function.builtin"] = plain,
    ["@keyword"] = plain,
    ["@keyword.import"] = plain,
    ["@keyword.exception"] = plain,
    ["@keyword.operator"] = plain,
    ["@keyword.return"] = plain,
    ["@keyword.conditional"] = plain,
    ["@keyword.function"] = plain,
    ["@keyword.repeat"] = plain,
    ["@operator"] = plain,
    ["@punctuation"] = plain,
    ["@punctuation.bracket"] = plain,
    ["@punctuation.delimiter"] = plain,
    ["@parameter"] = plain,
    ["@property"] = plain,
    ["@type"] = plain,
    ["@type.builtin"] = plain,
    ["@variable"] = plain,
    ["@variable.builtin"] = plain,
    ["@variable.member"] = plain,
    ["@variable.parameter"] = plain,
    ["@boolean"] = plain,
    ["@module"] = plain,
    ["@tag"] = plain,
    ["@tag.attribute"] = plain,
    ["@tag.delimiter"] = plain,

    ["@string"] = { fg = c.green },
    ["@constant"] = { fg = c.blue },
    ["@number"] = { fg = c.magenta },
    ["@number.float"] = { fg = c.magenta },
    -- Definitions get an accent color. Usages stay plain.
    ["@function"] = { fg = c.orange },
    ["@function.method"] = { fg = c.orange },
    ["@function.call"] = plain,
    ["@lsp.typemod.variable.definition"] = { fg = c.orange },
    ["@lsp.typemod.variable.declaration"] = { fg = c.orange },
    ["@lsp.typemod.parameter.definition"] = { fg = c.orange },
    ["@lsp.typemod.parameter.declaration"] = { fg = c.orange },
    ["@lsp.typemod.function.definition"] = { fg = c.orange },
    ["@lsp.typemod.function.declaration"] = { fg = c.orange },
    ["@lsp.typemod.method.definition"] = { fg = c.orange },
    ["@lsp.typemod.method.declaration"] = { fg = c.orange },
    -- gopls marks calls as function/method tokens. Keep them plain.
    ["@lsp.type.function"] = plain,
    ["@lsp.type.method"] = plain,
    ["@comment"] = { fg = c.yellow, italic = true },

    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.yellow },
  }
end

-- style "night" is used when the background is dark.
-- light_style "day" is used when the background is light.
require("tokyonight").setup({
  style = "night",
  light_style = "day",
  on_highlights = function(hl, c)
    for group, def in pairs(overrides(c)) do
      hl[group] = def
    end
  end,
})

vim.cmd.colorscheme("tokyonight")
