local capabilities = require('blink.cmp').get_lsp_capabilities()

vim.lsp.config('lua_ls', {
  cmd = { 'lua-language-server' },
  capabilities = capabilities,
  filetypes = { 'lua' },
  root_markers = { '.luarc.json', '.luarc.jsonc', 'selene.toml', 'stylua.toml' },
})

vim.lsp.config('typescript-language-server', {
  cmd = { 'typescript-language-server', '--stdio' },
  capabilities = capabilities,
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
  root_markers = { 'tsconfig.json', 'package.json', '.git' },
})

vim.lsp.config('pyright', {
  cmd = { 'pyright-langserver', '--stdio' },
  capabilities = capabilities,
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'setup.py', '.git' },
})

vim.lsp.config('phpactor', {
  cmd = { 'phpactor', 'language-server' },
  capabilities = capabilities,
  filetypes = { 'php' },
  root_markers = { 'composer.json', '.git' },
})

vim.lsp.config('marksman', {
  cmd = { 'marksman', 'server' },
  capabilities = capabilities,
  filetypes = { 'markdown' },
  root_markers = { '.git' },
})

vim.lsp.config('astro', {
  cmd = { 'astro-language-server', '--stdio' },
  capabilities = capabilities,
  filetypes = { 'astro' },
  root_markers = { 'astro.config.mjs', 'astro.config.js', 'astro.config.ts' }, -- updated
})

vim.lsp.config('blade', {
  cmd = { 'blade-formatter', '--write' },
  capabilities = capabilities,
  filetypes = { 'blade' },
  root_markers = { 'composer.json', '.git' },
})

-- Enable all configured language servers
vim.lsp.enable({ 'lua_ls', 'typescript-language-server', 'pyright', 'phpactor', 'marksman', 'astro', 'blade' })
