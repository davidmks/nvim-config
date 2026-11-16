-- Nord colorscheme
return {
  'gbprod/nord.nvim',
  lazy = true,
  priority = 1000,
  opts = {
    styles = { comments = { italic = false } },
    -- Nord links the groups for diff text (patches, git status signs) to
    -- DiffAdd/DiffDelete, which have solid backgrounds. That suits side-by-side
    -- diff mode but turns every line of a unified diff into a colored block.
    -- Keep the backgrounds for diff mode and color only the text elsewhere.
    on_highlights = function(hl, c)
      local add = { fg = c.aurora.green }
      local change = { fg = c.aurora.yellow }
      local delete = { fg = c.aurora.red }
      hl.diffAdded, hl.Added, hl['@diff.plus'], hl['@text.diff.add'] = add, add, add, add
      hl.diffChanged, hl.Changed, hl['@diff.delta'] = change, change, change
      hl.diffRemoved, hl.Removed, hl['@diff.minus'], hl['@text.diff.delete'] = delete, delete, delete, delete
    end,
  },
}
