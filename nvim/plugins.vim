" ======================
" === Neovim Plugins ===
" ======================

" ==================
" === Treesitter ===
" ==================

lua <<EOF
-- treesitter module
local treesitter = require "nvim-treesitter.config"

-- setup treesitter
treesitter.setup {
  ensure_installed = "all",
  highlight = {
    enable = true,
    max_file_lines = 10000,
  },
  indent = {
    enable = true,
  },
  matchup = {
    enable = true,
    disable_virtual_text = true,
  },
}
EOF

" treesitter indent
set indentexpr=nvim_treesitter#indent()

" start treesitter
augroup treesitter
  au!
  au FileType * lua pcall(vim.treesitter.start)
augroup END

" ==============
" === TreeSJ ===
" ==============

" keybinds
nnoremap <silent> gJ :TSJJoin<CR>
nnoremap <silent> gS :TSJSplit<CR>

lua <<EOF
-- treesj module
local treesj = require "treesj"

-- setup treesj
treesj.setup {
  use_default_keymaps = false,
}
EOF
