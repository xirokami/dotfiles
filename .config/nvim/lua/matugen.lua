 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#111317',
    base01 = '#1e2023',
    base02 = '#282a2d',
    base03 = '#8c919a',
    base04 = '#c2c7d0',
    base05 = '#e2e2e6',
    base06 = '#e2e2e6',
    base07 = '#e2e2e6',
    base08 = '#ffb4ab',
    base09 = '#e5b6f4',
    base0A = '#b8c8df',
    base0B = '#9fcaff',
    base0C = '#e5b6f4',
    base0D = '#9fcaff',
    base0E = '#b8c8df',
    base0F = '#d4e4fc',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e2e2e6',          bg = '#111317' })
  hi('TelescopeBorder',         { fg = '#8c919a',             bg = '#111317' })
  hi('TelescopePromptNormal',   { fg = '#e2e2e6',          bg = '#111317' })
  hi('TelescopePromptBorder',   { fg = '#8c919a',             bg = '#111317' })
  hi('TelescopePromptPrefix',   { fg = '#9fcaff',             bg = '#111317' })
  hi('TelescopePromptCounter',  { fg = '#c2c7d0',  bg = '#111317' })
  hi('TelescopePromptTitle',    { fg = '#111317',             bg = '#9fcaff' })
  hi('TelescopePreviewTitle',   { fg = '#111317',             bg = '#b8c8df' })
  hi('TelescopeResultsTitle',   { fg = '#111317',             bg = '#e5b6f4' })
  hi('TelescopeSelection',      { fg = '#e2e2e6',          bg = '#282a2d' })
  hi('TelescopeSelectionCaret', { fg = '#9fcaff',             bg = '#282a2d' })
  hi('TelescopeMatching',       { fg = '#9fcaff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e2e2e6',          bg = '#111317' })
  hi('MiniPickBorder',         { fg = '#8c919a',             bg = '#111317' })
  hi('MiniPickPrompt',   { fg = '#e2e2e6',          bg = '#111317' })
  hi('MiniPickPromptPrefix',   { fg = '#9fcaff',             bg = '#111317' })
  hi('MiniPickBorderText',    { fg = '#111317',             bg = '#9fcaff' })
  hi('MiniPickMatchCurrent',      { fg = '#e2e2e6',          bg = '#282a2d' })
  hi('MiniPickPromptCaret', { fg = '#9fcaff',             bg = '#282a2d' })
  hi('MiniPickMatchRanges',       { fg = '#9fcaff',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
