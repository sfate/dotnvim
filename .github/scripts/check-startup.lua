-- Run after init.lua (nvim --headless -c 'luafile ...'); exits non-zero on any startup error.
local function fail(msg)
  io.stderr:write(msg .. '\n')
  vim.cmd('cquit 1')
end

-- plugins.fzf skips setup without a UI, so load it again with a fake one.
local list_uis = vim.api.nvim_list_uis
vim.api.nvim_list_uis = function() return { {} } end
package.loaded['plugins.fzf'] = nil
local ok, err = pcall(require, 'plugins.fzf')
vim.api.nvim_list_uis = list_uis
if not ok then
  fail('plugins.fzf: ' .. tostring(err))
end

if vim.v.errmsg ~= '' then
  fail('Startup error: ' .. vim.v.errmsg)
end

io.stdout:write('Config loaded without errors\n')
vim.cmd('qall!')
