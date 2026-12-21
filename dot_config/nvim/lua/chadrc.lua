-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "chadracula-evondev", -- You can try: onedark, catppuccin, gruvbox, nord, tokyonight
  transparency = true, -- Set to false for solid background
  hl_override = {
    Comment = { italic = true },
    ["@comment"] = { italic = true },
    Visual = { 
      bg = "#4B0082",  -- Indigo color for selection background
      fg = "#FFFFFF"   -- White text for better visibility
    },
    -- Override background color for all buffers
    -- normal = { bg = "#1a1b26" }, -- change this hex color to any color you want
    -- normalfloat = { bg = "#1a1b26" }, -- for floating windows
    -- nvimtreenormal = { bg = "#1a1b26" }, -- for nvimtree
  },
}

-- M.nvdash = {
--   load_on_startup = false,
--   header = {
--     "   / | / /__  ____ _   __(_)___ ___ ",
--     "  /  |/ / _ \\/ __ \\ | / / / __ `__ \\",
--     " / /|  /  __/ /_/ / |/ / / / / / / /",
--     "/_/ |_/\\___/\\____/|___/_/_/ /_/ /_/ ",
--   },
-- }
--
-- M.mason = {
--   pkgs = {
--     "typescript-language-server",
--     "lua-language-server",
--     "eslint-lsp",
--     "prettierd",
--   },
-- }

M.ui = {
  statusline = {
    overriden_modules = function(modules)
      table.remove(modules, 11)
      table.remove(modules, 7)
      table.remove(modules, 7)
      table.move(modules, 3, 3, 6, modules)
      table.remove(modules, 3)
      table.insert(modules, 6, " ")
      table.remove(modules, 7)
    end,
    theme = "minimal",
    separator_style = "round",
  },
  tabufline = {
    lazyload = false,
  },
}

return M
