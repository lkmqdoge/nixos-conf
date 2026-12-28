vim.pack.add({ "https://github.com/tnowad/nvim-mono-colors" })
require("mono-colors").setup({
  transparent = false,
  tint = "green",    -- "amber", "green", "ice", "rose", "violet", or a hue from 0 to 360
  signals = true, -- colour diffs and diagnostics
  italics = {      -- or true / false for all code styles
    comments = true,
    keywords = false,
    functions = false,
    strings = true,
    variables = true,
  },
  overrides = {},
})
vim.cmd.colorscheme("mono-colors")

vim.api.nvim_create_autocmd({"FocusGained", "BufEnter", "CursorHold", "CursorHoldI"}, {
    pattern = '*',
    command = "if mode() !~ '\v(c|r.?|!|t)' && getcmdwintype() == \'\' | checktime | endif",
})

vim.api.nvim_create_autocmd({'FileChangedShellPost'}, {
    pattern = '*',
    command = "echohl WarningMsg | echo 'File changed on disk. Buffer reloaded.' | echohl None",
})
