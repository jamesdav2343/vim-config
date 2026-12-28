call plug#begin()
Plug 'preservim/NERDTree'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
Plug 'tpope/vim-surround'
Plug 'terryma/vim-smooth-scroll'
Plug 'preservim/vim-indent-guides'
Plug 'simeji/winresizer'
Plug 'tpope/vim-sleuth'
Plug 'embark-theme/vim', { 'as': 'embark' }
Plug 'sheerun/vim-polyglot'
Plug 'ryanoasis/vim-devicons'
Plug 'stevearc/vim-arduino'
Plug 'sudar/vim-arduino-syntax'
Plug 'morhetz/gruvbox'
call plug#end()

" Save modified buffer during idle after 'updatetime' has elapsed (default 4 sec)
autocmd CursorHoldI,CursorHold * silent! update

" Source the coc.nvim configuration from a separate file
if filereadable(expand('~/.vim/coc-settings.vim'))
  source ~/.vim/coc-settings.vim
elseif filereadable(expand('~/.config/nvim/coc-settings.vim'))
  source ~/.config/nvim/coc-settings.vim
endif

" General settings
set number
set relativenumber
set mouse=a
set termguicolors
set signcolumn=no
set encoding=utf8
let g:airline_powerline_fonts = 1

" NERDTree shortcuts
nnoremap <leader>n :NERDTreeFocus<CR>
nnoremap <C-n> :NERDTree<CR>
nnoremap <C-t> :NERDTreeToggle<CR>
nnoremap <C-f> :NERDTreeFind<CR>

let NERDTreeWinPos="left"

" Theme
colorscheme gruvbox
set background=dark    " Setting dark mode

" Enable indent guides
set ts=4 sw=4 et
let g:indent_guides_start_level = 2
let g:indent_guides_guide_size = 1
let g:indent_guides_enable_on_vim_startup = 1

" Settings to alter appearance of vertical bars between windows
set fillchars+=vert:\
hi VertSplit guibg=bg guifg=bg

" For pane navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Sets scroll off to 4 lines
set so=4

" Map Ctrl+c to yank to system clipboard
nnoremap <C-c> "+y
vnoremap <C-c> "+y

" Activate highlight search
set hlsearch

" Shortbut to clear highlight search
nnoremap <CR> :noh<CR>

" Stops text moving to begining of line when typing :
set cino+=L0

" Stops whitespace being marked as red in python files
let g:python_highlight_space_errors = 0
