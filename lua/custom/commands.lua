local function fill_scratch_buffer(lines, filetype)
  local buf = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].buftype = 'nofile'
  vim.bo[buf].bufhidden = 'wipe'
  vim.bo[buf].swapfile = false
  vim.bo[buf].filetype = filetype
  vim.bo[buf].modifiable = false
  vim.cmd 'diffthis'
end

vim.api.nvim_create_user_command('DiffClipboard', function(opts)
  local source_buf = vim.api.nvim_get_current_buf()
  local filetype = vim.bo[source_buf].filetype
  local first_line = opts.range > 0 and opts.line1 or 1
  local last_line = opts.range > 0 and opts.line2 or vim.api.nvim_buf_line_count(source_buf)
  local source_lines = vim.api.nvim_buf_get_lines(source_buf, first_line - 1, last_line, false)
  local clipboard_lines = vim.split(vim.fn.getreg '+', '\n')

  -- Compare scratch copies in a new tab, leaving the original buffer untouched.
  vim.cmd 'tabnew'
  fill_scratch_buffer(source_lines, filetype)
  vim.cmd 'vertical new'
  fill_scratch_buffer(clipboard_lines, filetype)
end, { range = true, desc = 'Compare the buffer or selected lines with the clipboard' })

vim.api.nvim_create_user_command('ClearRegisters', function()
  local registers = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789/-="*+'
  for register in registers:gmatch '.' do
    vim.fn.setreg(register, '')
  end
end, { desc = 'Clear common Vim registers' })
