"*****************************************************************************
"" Visual Settings
"*****************************************************************************
syntax on
set ruler
set rnu

"******
"" side file explorer (ctrl+e) NOTE: requires fzf
"******
let g:netrw_banner = 0
let g:netrw_browse_split = 4
let g:netrw_winsize = 25
let g:netrw_altv = 1
let g:netrw_alto = 1

" side menu (ctrl+e)
let g:fzf_layout = {'left': '25%'}
let g:fzf_files_options = '--no-preview'
map <silent> <C-E> :Files<CR>
