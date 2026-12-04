 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#121317',
    base01 = '#1e2023',
    base02 = '#282a2e',
    base03 = '#8d919a',
    base04 = '#c3c6d0',
    base05 = '#e2e2e7',
    base06 = '#e2e2e7',
    base07 = '#e2e2e7',
    base08 = '#ffb4ab',
    base09 = '#ebb4ee',
    base0A = '#bac7df',
    base0B = '#a5c8ff',
    base0C = '#ebb4ee',
    base0D = '#a5c8ff',
    base0E = '#bac7df',
    base0F = '#d6e3fc',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e2e2e7',          bg = '#121317' })
  hi('TelescopeBorder',         { fg = '#8d919a',             bg = '#121317' })
  hi('TelescopePromptNormal',   { fg = '#e2e2e7',          bg = '#121317' })
  hi('TelescopePromptBorder',   { fg = '#8d919a',             bg = '#121317' })
  hi('TelescopePromptPrefix',   { fg = '#a5c8ff',             bg = '#121317' })
  hi('TelescopePromptCounter',  { fg = '#c3c6d0',  bg = '#121317' })
  hi('TelescopePromptTitle',    { fg = '#121317',             bg = '#a5c8ff' })
  hi('TelescopePreviewTitle',   { fg = '#121317',             bg = '#bac7df' })
  hi('TelescopeResultsTitle',   { fg = '#121317',             bg = '#ebb4ee' })
  hi('TelescopeSelection',      { fg = '#e2e2e7',          bg = '#282a2e' })
  hi('TelescopeSelectionCaret', { fg = '#a5c8ff',             bg = '#282a2e' })
  hi('TelescopeMatching',       { fg = '#a5c8ff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e2e2e7',          bg = '#121317' })
  hi('MiniPickBorder',         { fg = '#8d919a',             bg = '#121317' })
  hi('MiniPickPrompt',   { fg = '#e2e2e7',          bg = '#121317' })
  hi('MiniPickPromptPrefix',   { fg = '#a5c8ff',             bg = '#121317' })
  hi('MiniPickBorderText',    { fg = '#121317',             bg = '#a5c8ff' })
  hi('MiniPickMatchCurrent',      { fg = '#e2e2e7',          bg = '#282a2e' })
  hi('MiniPickPromptCaret', { fg = '#a5c8ff',             bg = '#282a2e' })
  hi('MiniPickMatchRanges',       { fg = '#a5c8ff',             bold = true })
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
