set number
set encoding=UTF-8
set nocompatible

let g:rainbow_active = 1 "set to 0 if you want to enable it later via :RainbowToggle
" let &t_RC = ""   " stop Vim asking the terminal about cursor blinking

let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin()

" List your plugins here
Plug 'tpope/vim-sensible'
" https://vimawesome.com/plugin/nerdtree-red
Plug 'scrooloose/nerdtree'
" https://vimawesome.com/plugin/nerdtree-git-plugin
Plug 'xuyuanp/nerdtree-git-plugin'
" https://vimawesome.com/plugin/vim-airline-superman
Plug 'vim-airline/vim-airline'
" https://vimawesome.com/plugin/vim-airline-themes
Plug 'vim-airline/vim-airline-themes'
" https://cocnvim.com/docs/install-coc.nvim
" remember to install node >= 22.15.0
Plug 'neoclide/coc.nvim', {'branch': 'release'}
" https://vimawesome.com/plugin/undotree-vim
Plug 'mbbill/undotree'
" https://vimawesome.com/plugin/vim-polyglot
Plug 'sheerun/vim-polyglot'
" https://vimawesome.com/plugin/fugitive-vim
Plug 'tpope/vim-fugitive'
" https://vimawesome.com/plugin/rainbow-you-belong-with-me
Plug 'luochen1990/rainbow'
" https://vimawesome.com/plugin/indentline
Plug 'yggdroot/indentline'
" https://vimawesome.com/plugin/vimtex
" Plug 'lervag/vimtex'
" https://vimawesome.com/plugin/vim-test-all-too-well
" Plug 'janko-m/vim-test'
" https://vimawesome.com/plugin/tagbar
" Plug 'majutsushi/tagbar'

" Let this plugin on the very last
" https://vimawesome.com/plugin/vim-devicons
" use UTF-8 encoding with vim
" remember to install a compatible Nerd Font
Plug 'ryanoasis/vim-devicons'

call plug#end()

" 	Plugins custom remaps
" NerdTree
nnoremap <C-S-e> :NERDTreeToggle<CR>
" Undotree
nnoremap <C-S-h> :UndotreeToggle<CR>
