-- Follows the theme that the `theme` shell script sets for Ghostty and Neovim.
--
-- The script writes "<colorscheme> <background>" to the state file. This
-- module applies it at startup, applies it again whenever the file changes,
-- and adds `:Theme [name]`, which runs the script.

local M = {}

local state_dir = (vim.env.XDG_STATE_HOME or vim.fn.expand '~/.local/state') .. '/theme'
local state_file = state_dir .. '/nvim'
local fallback = { scheme = 'rose-pine-main', background = 'dark' }

local function read_state()
  local f = io.open(state_file, 'r')
  if not f then
    return fallback
  end
  local line = f:read '*l' or ''
  f:close()
  local scheme, background = line:match '^(%S+)%s+(%S+)'
  if not scheme then
    return fallback
  end
  return { scheme = scheme, background = background }
end

local function apply()
  local state = read_state()
  if vim.g.colors_name == state.scheme and vim.o.background == state.background then
    return
  end
  -- Some schemes (gruvbox) pick dark or light from 'background', so set it first.
  vim.o.background = state.background
  local ok, err = pcall(vim.cmd.colorscheme, state.scheme)
  if not ok then
    vim.notify('theme: ' .. err, vim.log.levels.WARN)
  end
end

-- Watch the directory, not the file: an editor or script that replaces the
-- file gives it a new inode, and a watch on the old file would stop firing.
local function watch()
  vim.fn.mkdir(state_dir, 'p')
  local handle = vim.uv.new_fs_event()
  if not handle then
    return
  end
  local timer = vim.uv.new_timer()
  handle:start(state_dir, {}, function(err, filename)
    if err or filename ~= 'nvim' then
      return
    end
    -- The script writes several files in a row; wait for it to finish.
    timer:start(50, 0, vim.schedule_wrap(apply))
  end)
end

local function run_script(name)
  vim.system({ 'theme', name }, { text = true }, function(result)
    if result.code ~= 0 then
      vim.schedule(function()
        vim.notify(vim.trim(result.stderr), vim.log.levels.ERROR)
      end)
    end
  end)
end

local function list_themes()
  local result = vim.system({ 'theme', '--list' }, { text = true }):wait()
  if result.code ~= 0 then
    return {}
  end
  return vim.split(vim.trim(result.stdout), '\n')
end

function M.setup()
  apply()
  watch()

  vim.api.nvim_create_user_command('Theme', function(opts)
    if opts.args ~= '' then
      run_script(opts.args)
      return
    end
    vim.ui.select(list_themes(), { prompt = 'Theme' }, function(choice)
      if choice then
        run_script(choice)
      end
    end)
  end, {
    nargs = '?',
    complete = list_themes,
    desc = 'Switch the Ghostty and Neovim theme',
  })
end

return M
