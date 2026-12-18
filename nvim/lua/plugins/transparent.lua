-- Transparent background everywhere (editor, sidebars, floats, statusline, tabline, pickers...)
return {
  -- Make the colorscheme itself transparent
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },

  -- Catch-all: clears the background of every highlight group (plugins included)
  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("transparent").setup({
        groups = {
          "Normal", "NormalNC", "Comment", "Constant", "Special", "Identifier",
          "Statement", "PreProc", "Type", "Underlined", "Todo", "String",
          "Function", "Conditional", "Repeat", "Operator", "Structure",
          "LineNr", "NonText", "SignColumn", "CursorLine", "CursorLineNr",
          "StatusLine", "StatusLineNC", "EndOfBuffer", "WinSeparator",
          "VertSplit", "FoldColumn", "Folded",
        },
        extra_groups = {
          -- floats, popups, menus
          "NormalFloat", "FloatBorder", "FloatTitle", "Pmenu", "PmenuSbar",
          "TabLine", "TabLineFill", "TabLineSel", "MsgArea",
          -- LazyVim: snacks (explorer, picker, dashboard, notifier, terminal...)
          "SnacksNormal", "SnacksNormalNC", "SnacksWinBar", "SnacksWinBarNC",
          "SnacksBackdrop", "SnacksPicker", "SnacksPickerBorder",
          "SnacksPickerInput", "SnacksPickerInputBorder", "SnacksPickerList",
          "SnacksPickerListBorder", "SnacksPickerPreview",
          "SnacksPickerPreviewBorder", "SnacksPickerBox", "SnacksPickerBoxBorder",
          "SnacksInputNormal", "SnacksInputBorder", "SnacksNotifierNormal",
          "SnacksDashboardNormal",
          -- which-key, notify, noice, bufferline, neo-tree, trouble, telescope
          "WhichKeyNormal", "WhichKeyFloat", "WhichKeyBorder",
          "NotifyBackground", "NoiceCmdlinePopup", "NoiceCmdlinePopupBorder",
          "BufferLineFill", "BufferLineBackground",
          "NeoTreeNormal", "NeoTreeNormalNC", "NeoTreeEndOfBuffer",
          "TroubleNormal", "TroubleNormalNC",
          "TelescopeNormal", "TelescopeBorder",
        },
        exclude_groups = {},
        on_clear = function() end,
      })
      -- Statusline (lualine) sections
      require("transparent").clear_prefix("lualine_c_")
      require("transparent").clear_prefix("lualine_x_")
      require("transparent").clear_prefix("lualine_y_")
      require("transparent").clear_prefix("BufferLine")
      require("transparent").clear_prefix("NeoTree")
      require("transparent").clear_prefix("Snacks")
    end,
  },

  -- Lualine: use a transparent-friendly theme background
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = "auto"
    end,
  },
}
