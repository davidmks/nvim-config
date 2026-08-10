-- Autocommands
-- See `:help lua-guide-autocommands`

-- Highlight yanked text
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Spell checking. Treesitter decides what counts as prose through its `@spell`
-- captures, so in code only comments are checked, plus Python docstrings and
-- JSX text. Actual code is never touched.
--
-- `go` is left out on purpose: its treesitter query marks every string literal
-- as checkable, so SQL and URLs get flagged. Add it if you want that anyway.
local spell_filetypes = {
  'markdown',
  'text',
  'gitcommit',
  'tex',
  'plaintex',
  'typst',
  'asciidoc',
  'python',
  'lua',
  'javascript',
  'javascriptreact',
  'typescript',
  'typescriptreact',
  'rust',
  'java',
  'c',
  'ruby',
  'sh',
  'bash',
  'css',
}

vim.api.nvim_create_autocmd('FileType', {
  desc = 'Enable spell checking',
  group = vim.api.nvim_create_augroup('spell-check', { clear = true }),
  callback = function(event)
    -- 'spell' is window-local, so it has to be cleared as well as set. Setting
    -- it only on a match would leak spell checking into the next file opened
    -- in the same window.
    vim.opt_local.spell = vim.tbl_contains(spell_filetypes, event.match)
  end,
})
