-- Colorscheme plugins. All of them stay installed and load on demand when
-- `:colorscheme` asks for one. `core.theme` picks which one to apply.
return {
  { import = 'themes.rose-pine' },
  { import = 'themes.tokyonight' },
  { import = 'themes.gruvbox' },
  { import = 'themes.nord' },
}
