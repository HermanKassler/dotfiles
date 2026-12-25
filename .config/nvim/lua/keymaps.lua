--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set({ 'n', 'v' }, 'ö', ':', { desc = 'Open command' })

vim.keymap.set('i', '<M-BS>', '<c-w>', { desc = 'Delete whole word backwards' })
vim.keymap.set('v', '<leader>n', ':g/.*/norm ', { desc = 'Start norm command' })
vim.keymap.set('n', '<leader>mm', '<cmd>make<cr>', { desc = '[M]ake' })
vim.keymap.set('n', 'g_', 'g^', { desc = 'Go to start of virtual line' })
vim.keymap.set({ 'n', 'v' }, '<leader>p', '"0p', { desc = 'Paste without replacing buffer' })
vim.keymap.set({ 'n', 'v' }, '<leader>cl', '<cmd>s/\\<./\\u&/g<enter><cmd>nohl<enter>', { desc = 'Title [C]apitalize each word in current [L]ine' })

-- Navigation
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
vim.keymap.set('n', '<s-tab>', '<C-6>', { desc = 'Alternate file' })

vim.keymap.set('n', '[c', function()
  require('treesitter-context').go_to_context(vim.v.count1)
end, { silent = true, desc = 'Go to context' })

vim.keymap.set('n', '<leader>cd', '<cmd>cd %:p:h<CR><cmd>pwd<cr>', { desc = '[C][D] to directory of open file' })

-- QoL
vim.keymap.set('n', '<Esc>', function()
  local ns = vim.api.nvim_create_namespace 'nvim.multicursor'
  local has_cursors = #vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, { limit = 1 }) > 0
  if has_cursors then
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
  else
    vim.cmd 'nohlsearch'
  end
end, { desc = 'Clear multicursors (or search highlight)' })

vim.keymap.set('n', '<leader>,', 'A;<Esc>', { desc = 'Add a ; at end of line' })
vim.keymap.set('n', 'z1', '1z=]s', { desc = 'Select best spelling suggestion' })

vim.keymap.set('n', '<leader>w', function()
  vim.cmd.write()
  vim.cmd.echo '"Saved Buffer"'
end, { desc = 'Save buffer' })

vim.keymap.set('n', '<leader>wa', function()
  vim.cmd.wall()
  vim.cmd.echo '"Saved All Buffers"'
end, { desc = 'Save all buffers' })

vim.keymap.set('n', '<leader>cm', function()
  vim.cmd.set 'langmap=qq,ww,fe,pr,bt,jy,lu,ui,yo,öp,åå,aa,rs,sd,tf,gg,mh,nj,ek,il,oö,ää,zz,xx,cc,dv,vb,kn,hm'
end, { desc = 'Change langmap to colemak' })

vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- QUICK FIX LIST
vim.keymap.set('n', '<leader>q', function()
  local is_open = vim.iter(vim.fn.getwininfo()):any(function(wininf)
    return wininf.quickfix == 1
  end)
  if is_open then
    vim.cmd.cclose()
  else
    vim.cmd.copen()
  end
end, { desc = 'Toggle diagnostic [Q]uickfix list' })

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'qf',
  callback = function()
    vim.keymap.set('n', 'k', '<Up><CR><C-w>p', { buffer = true, remap = false, desc = 'Navigate up quickfix' })
    vim.keymap.set('n', 'j', '<Down><CR><C-w>p', { buffer = true, remap = false, desc = 'Navigate down quickfix' })
    vim.keymap.set('n', 'K', '[<C-q><CR><C-w>p', { buffer = true, remap = false, desc = 'Navigate up quickfix' })
    vim.keymap.set('n', 'J', ']<C-q><CR><C-w>p', { buffer = true, remap = false, desc = 'Navigate down quickfix' })
  end,
})

vim.keymap.set('n', '<leader>dq', vim.diagnostic.setqflist, { desc = 'Set [D]iagnostic [Q]uickfix list from buffer' })
