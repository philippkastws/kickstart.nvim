local M = {}

function M.on_attach(event)
  local function map(mode, keys, func, desc) vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc }) end

  map('n', '<leader>kD', vim.lsp.buf.declaration, 'Declaration')
  map('n', '<leader>kd', vim.lsp.buf.definition, 'Definition')
  map('n', '<leader>kk', vim.lsp.buf.hover, 'Hover')
  map('n', '<leader>ki', vim.lsp.buf.implementation, 'Implementation')
  map('n', '<leader>ks', vim.lsp.buf.signature_help, 'Signature Help')
  map('n', '<leader>kt', vim.lsp.buf.type_definition, 'Type Definition')
  map('n', '<leader>kn', vim.lsp.buf.rename, 'Rename')
  map({ 'n', 'x' }, '<leader>ka', vim.lsp.buf.code_action, 'Code Action')
  map('n', '<leader>kr', vim.lsp.buf.references, 'References')

  map('n', 'gd', vim.lsp.buf.definition, 'Definition')
  map('n', 'gD', vim.lsp.buf.declaration, 'Declaration')
  map('n', 'gi', vim.lsp.buf.implementation, 'Implementation')
  map('n', 'go', vim.lsp.buf.type_definition, 'Type Definition')
  map('n', 'gr', vim.lsp.buf.references, 'References')
  map('n', '<F2>', vim.lsp.buf.rename, 'Rename')
  map({ 'n', 'x' }, '<F4>', vim.lsp.buf.code_action, 'Code Action')
  map('n', '<A-k>', vim.lsp.buf.hover, 'Hover')

  map('n', 'gO', function() require('telescope.builtin').lsp_document_symbols() end, 'Document Symbols')
  map('n', 'gW', function() require('telescope.builtin').lsp_dynamic_workspace_symbols() end, 'Workspace Symbols')

  local client = vim.lsp.get_client_by_id(event.data.client_id)
  if client and client:supports_method('textDocument/inlayHint', event.buf) then
    map('n', '<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, 'Toggle Inlay Hints')
  end
end

return M
