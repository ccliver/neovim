syntax on
set tabstop=4
set shiftwidth=4
set noerrorbells
set nomodeline
set incsearch
set hlsearch
set ignorecase
set smartcase
set scrolloff=2
set backspace=indent,eol,start
map <C-a> <C-g>
set mouse=a
set autoindent
set smartindent
set number
set ruler
set rulerformat=%35(..%F,%c/%l..%)
autocmd BufNewFile,BufFilePre,BufRead *.tf set filetype=terraform
autocmd BufNewFile,BufFilePre,BufRead *.tfvars set filetype=terraform
autocmd BufNewFile,BufFilePre,BufRead *.md set filetype=markdown.pandoc
set expandtab
autocmd FileType make setlocal noexpandtab
autocmd FileType yaml setlocal ts=2 sts=2 sw=2 expandtab
autocmd FileType terraform setlocal ts=2 sts=2 sw=2 expandtab
autocmd FileType markdown setlocal ts=2 sts=2 sw=2 expandtab
autocmd FileType python setlocal ts=4 sts=4 sw=4 expandtab
autocmd FileType go setlocal noexpandtab
set t_Co=256
set termguicolors

let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 3   " open files in the previous (right) window
let g:netrw_winsize = 20       " drawer is 20% of window width
let g:netrw_altv = 1
augroup ProjectDrawer
  autocmd!
  autocmd VimEnter * if argc() == 1 && isdirectory(argv(0)) | execute 'cd' fnameescape(argv(0)) | enew | Lexplore | endif
augroup END
