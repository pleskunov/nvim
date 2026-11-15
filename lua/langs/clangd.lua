return {
  cmd = {
    --'clangd',
    '/opt/homebrew/opt/llvm/bin/clangd',
    -- '--background-index',
    -- '--clang-tidy',
    -- '--header-insertion=never',
    -- '--completion-style=detailed',
    '--query-driver=/opt/homebrew/opt/llvm/bin/clang++'
  },
  filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
  root_markers = { 'compile_commands.json', '.clangd', 'configure.ac', 'Makefile', '.git' },
  -- init_options = {
  --     fallbackFlags = { '-std=c23' }, -- Default to C23
  -- },
}
