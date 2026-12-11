local treesitter = require('nvim-treesitter')

-- A checkout upgraded from master can still contain parsers built for its old queries.
local plugin_file = vim.api.nvim_get_runtime_file('lua/nvim-treesitter/init.lua', false)[1]
local plugin_dir = vim.fs.dirname(vim.fs.dirname(vim.fs.dirname(plugin_file)))
if vim.fn.isdirectory(plugin_dir .. '/parser') == 1 then
  vim.opt.runtimepath:remove(plugin_dir)
  vim.opt.runtimepath:append(plugin_dir)
end

treesitter.setup({
  install_dir = vim.fn.stdpath('data') .. '/site',
})

if vim.fn.executable('tree-sitter') == 1 then
  treesitter.install({ 'go', 'ruby', 'lua', 'vim', 'bash', 'python', 'json', 'yaml', 'markdown' })
end

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('TreesitterHighlight', { clear = true }),
  callback = function(event)
    if not vim.treesitter.highlighter.active[event.buf] and vim.treesitter.get_parser(event.buf) then
      vim.treesitter.start(event.buf)
    end
  end,
})
