return {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, { 'pyproject.toml', 'setup.cfg', 'setup.py', 'requirements.txt', '.git' })
    on_dir(root or vim.uv.os_homedir())
  end,
}
