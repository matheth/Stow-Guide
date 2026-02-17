" make vim more usable.
set nocompatible

" Use the OS clipboard by default (on versions compiled with `+clipboard`)
set clipboard=unnamedplus

" Turn on syntax highlighting.
syntax on

" Enhance command-line completion
set wildmenu

" Allow backspace in insert mode
set backspace=indent,eol,start

" Optimize for fast terminal connections
set ttyfast

" Add the g flag to search/replace by default
set gdefault

" Respect modeline in files
set modeline
set modelines=4

" Disable the default Vim startup message.
set shortmess+=I

" Show line numbers.
set number


" This enables relative line numbering mode. With both number and
" relativenumber enabled, the current line shows the true line number, while
" all other lines (above and below) are numbered relative to the current line.
" This is useful because you can tell, at a glance, what count is needed to
" jump up or down to a particular line, by {count}k to go up or {count}j to go
" down.
set relativenumber

" Always show the status line at the bottom, even if you only have one window open.
set laststatus=2

" The backspace key has slightly unintuitive behavior by default. For example,
" by default, you can't backspace before the insertion point set with 'i'.
" This configuration makes backspace behave more reasonably, in that you can
" backspace over anything.
set backspace=indent,eol,start

" By default, Vim doesn't let you hide a buffer (i.e. have a buffer that isn't
" shown in any window) that has unsaved changes. This is to prevent you from "
" forgetting about unsaved changes and then quitting e.g. via `:qa!`. We find
" hidden buffers helpful enough to disable this protection. See `:help hidden`
" for more information on this.
set hidden

" Highlight searches
set hlsearch

" Ignore case of searches
set ignorecase
set smartcase

" Always show status line
set laststatus=2

" Enable searching as you type, rather than waiting till you press enter.
set incsearch

" Enable mouse in all modes
set mouse=a

" Unbind some useless/annoying default key bindings.
nmap Q <Nop> " 'Q' in normal mode enters Ex mode. You almost never want this.

" Disable audible bell because it's annoying.
set noerrorbells visualbell t_vb=

" Don’t reset cursor to start of line when moving around.
set nostartofline

" Show the (partial) command as it’s being typed
set showcmd


" normal copy/paste
vmap <C-c> "+yi
vmap <C-x> "+c
vmap <C-v> c<ESC>"+p
imap <C-v> <ESC>"+pa

" shift+arrow selection
nmap <S-Up> v<Up>
nmap <S-Down> v<Down>
nmap <S-Left> v<Left>
nmap <S-Right> v<Right>
vmap <S-Up> <Up>
vmap <S-Down> <Down>
vmap <S-Left> <Left>
vmap <S-Right> <Right>
imap <S-Up> <Esc>v<Up>
imap <S-Down> <Esc>v<Down>
imap <S-Left> <Esc>v<Left>
imap <S-Right> <Esc>v<Right>

" wrap cursor
set whichwrap+=<,>,h,l

" enable maths
ino <C-A> <C-O>yiW<End>=<C-R>=<C-R>0<CR><ESC>9bd6w

" Use spaces instead of tabs with 4 spaces for Python
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4

" Enable auto-indentation for new lines
set autoindent
set smartindent

" Set background to dark and enable 256 colors
set background=dark
set t_Co=256


" Initialize vim-plug for managing plugins
call plug#begin('~/.vim/plugged')

" Gruvbox color theme for a dark background
Plug 'ellisonleao/gruvbox.nvim'

" Python syntax highlighting enhancement
Plug 'vim-python/python-syntax'

" Auto-completion plugin
Plug 'neoclide/coc.nvim', {'branch': 'release'}

" Code linting and formatting for Python
Plug 'dense-analysis/ale'

" File explorer
Plug 'preservim/nerdtree'

" Status line
Plug 'vim-airline/vim-airline'


" Indentation visualization
Plug 'Yggdroot/indentLine'

call plug#end()

" Configure CoC for autocompletion
" Make sure you have Node.js installed to use CoC
let g:coc_global_extensions = ['coc-pyright']

" Configure ALE for linting and formatting
let g:ale_python_flake8_executable = 'flake8'
let g:ale_python_autopep8_executable = 'autopep8'
let g:ale_fix_on_save = 1          " Fix issues on save (e.g., auto-format)
let g:ale_linters = {'python': ['flake8', 'mypy']}

" NERDTree configuration
map <C-n> :NERDTreeToggle<CR>       " Toggle file explorer with Ctrl+n
let NERDTreeShowHidden=1            " Show hidden files

" Configure Airline status line
let g:airline#extensions#tabline#enabled = 1

" Configure indentLine for clear visual indentation guides
let g:indentLine_char = '┆'

set guicursor=n-v-c-i:block-Cursor