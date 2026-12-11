set number
set encoding=UTF-8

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

" Let this plugin on the very last
" https://vimawesome.com/plugin/vim-devicons
" use UTF-8 encoding with vim
" remember to install a compatible Nerd Font
Plug 'ryanoasis/vim-devicons'

call plug#end()
