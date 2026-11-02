syntax on

" Base config
set fileformat=unix
set encoding=UTF-8
set lazyredraw
set wildmenu
set autoread
au CursorHold * checktime

" Line formating and indentation
set textwidth=79

set tabstop=4
set softtabstop=4
set shiftwidth=4

set autoindent
set smartindent
set smarttab
set expandtab

set nowrap
set cursorline      " Highlight the line the cursor is on
set number          " Show line numbers
set signcolumn=yes  " Prevents Screen Jitter


" Show extra white space
set list

" Mouse Usability and copy paste
set mouse=a
set clipboard=unnamedplus
" [[ Sync all yanks to both * (primary) and + (system) clipboard registers
augroup yankclip
    autocmd!
    autocmd TextYankPost * let [@*, @+] = [@", @"]
augroup END
" ]]

set scrolloff=8


set showcmd         " Shows the current command being typed in the lower right
set noshowmode      " Hide Modes Due to plugin
set conceallevel=1  " Allows syntax hiding for things like Markdown
set shortmess+=c    " Suppress completetion menu messages
set formatoptions-=cro  " Removes Comment Continuation *Later pluggins do more

" Swap and error files
set noerrorbells visualbell t_vb=
set noswapfile
set nobackup
set undodir=~/.vim/undodir
set undofile

" Searching
set ignorecase
set smartcase
set incsearch
set hlsearch

nnoremap <CR> :noh<CR><CR>:<backspace>

" Plugins
so ~/.vim/plugins.vim
so ~/.vim/plugin-config.vim
so ~/.vim/autoclose.vim

" [[ ── Markdown list indenting: Tab / Shift-Tab ──────────────────────────
" Tab indents, Shift-Tab deindents (normal, visual, insert modes).
augroup markdown_indent
  autocmd!
  " Normal mode: current line
  autocmd FileType markdown nnoremap <buffer> <Tab>   >>
  autocmd FileType markdown nnoremap <buffer> <S-Tab> <<

  " Visual mode: selection, kept selected so you can repeat
  autocmd FileType markdown xnoremap <buffer> <Tab>   >gv
  autocmd FileType markdown xnoremap <buffer> <S-Tab> <gv

  " Insert mode: indent / deindent the current line
  autocmd FileType markdown inoremap <buffer> <Tab>   <C-t>
  autocmd FileType markdown inoremap <buffer> <S-Tab> <C-d>
augroup END
" ]]

" [[ ── Wrap visual selection in delimiters (all filetypes) ───────────────
" Visually select text, then press the delimiter to surround it.
xnoremap ( <Esc>`>a)<Esc>`<i(<Esc>
xnoremap [ <Esc>`>a]<Esc>`<i[<Esc>
xnoremap { <Esc>`>a}<Esc>`<i{<Esc>
xnoremap ' <Esc>`>a'<Esc>`<i'<Esc>
xnoremap " <Esc>`>a"<Esc>`<i"<Esc>

" Markdown emphasis (leader = \ by default):  \i = *italic*,  \b = **bold**
xnoremap <leader>i <Esc>`>a*<Esc>`<i*<Esc>
xnoremap <leader>b <Esc>`>a**<Esc>`<i**<Esc>

" ]]

" Folding
set foldenable          " enable FOLDING
set foldlevelstart=0    " 0-99 ; 0 = all closed , 99 all open ;
set foldnestmax=5       " maximum of 5 nested folds ; increase as needed
set foldmethod=marker   " set folding to marker. could also be tab
set foldmarker=[[,]]    " set fold markers to double brackets [[ <data> ]]
set foldopen-=block

" open/close folds with SPACE
nnoremap <space> za

" [[ Highlights
    " [[ Highlight IP addresses
        syntax match ipaddr /\(\(25[0-5]\|2[0-4][0-9]\|[1]\?[0-9]\?[0-9]\|[0]\)\.\)\{3\}\(25[0-5]\|2[0-4][0-9]\|[1]\?[0-9]\?[0-9]\|[0]\)/
        highlight IPformat term=bold cterm=bold ctermfg=196 ctermbg=NONE gui=bold guifg=#ff0000 guibg=NONE
        highlight link ipaddr IPformat
    " ]]

    " [[ Highlight MAC addresses
        syntax match macaddr /\([0-9a-fA-F]\{2\}[:-]\)\{5\}[0-9a-fA-F]\{2\}/
        highlight MACformat term=bold cterm=bold ctermfg=DarkBlue ctermbg=NONE gui=bold guifg=Green guibg=NONE
        highlight link macaddr MACformat
    " ]]

    " [[ Highlight IPv6 Address with Compression
        syntax match ip6addr /\<\(\([A-Fa-f0-9]\{1,4\}:\)\{7\}[A-Fa-f0-9]\{1,4\}\)\>/
        syntax match ip6addr /\<\(\([A-Fa-f0-9]\{1,4\}:\)\{0,7\}\(:[A-Fa-f0-9]\{1,4\}\)\{0,7\}\)\>/
        syntax match ip6addr /\<\(\([A-Fa-f0-9]\{1,4\}:\)\{1,7\}\|:\):\>/
        syntax match ip6addr /\<\(:\(:[A-Fa-f0-9]\{1,4\}\)\{1,7\}\)\>/
        highlight IP6format term=bold cterm=bold ctermfg=220 ctermbg=NONE gui=bold guifg=#ffd700 guibg=NONE
        highlight link ip6addr IP6format
    " ]]

    " [[ Highlight TimeStamp - format: YYYY-MM-DD hh:mm:ss
        syntax match timestamp /\v<\d{4}-\d{2}-\d{2}\s+\d{2}:\d{2}:\d{2}>/
        highlight Timeformat cterm=bold ctermfg=0 ctermbg=3 gui=bold guifg=black guibg=yellow
        highlight link timestamp Timeformat
    "]]

    " [[ Highlight text encased in ###
        augroup myheader_highlight
            autocmd!
            autocmd BufEnter,FileType * syntax match myheader /###[^#]\+###/
            autocmd BufEnter,FileType * highlight myheader term=bold cterm=bold ctermfg=226 ctermbg=NONE gui=bold guifg=#ffff00 guibg=NONE
        augroup END
    " ]]

" ]]

"[[ Extra Commands 

    " copy using Ctrl + C in Visual Mode
    vnoremap <C-c> "*yy
    vnoremap <C-y> "+yy

    "Page Up
    nnoremap <PageUp> gt
    inoremap <PageUp> <Esc>gt

    "Page Down
    nnoremap <PageDown> gT
    inoremap <PageDown> <Esc>gT


    " swap lines up and down
    nnoremap <C-Up> :m-2<CR>
    nnoremap <C-Down> :m+<CR>

    " insert empty lines
    nnoremap <leader>o i<CR><CR><CR><Up><Up><Up><Esc>
    inoremap <leader>o <Esc>i<CR><CR><CR><Up><Up><Up>

    " duplicate current line
    nnoremap <leader>d :co .<CR>
    inoremap <leader>d <Esc>:co .<CR>i

" ]]


"-- COLOR & THEME CONFIG

set termguicolors
let g:deepspace_italics=1
set background=dark
hi Normal guibg=NONE ctermbg=NONE

" [[ Yeti LAMP Reports
    " [[ F1 = MC Malware Report
        nnoremap <F1> i[[[ ### Malware Report ###<CR><CR>Target: <T# and IP ><CR><CR>Name - <><CR><CR>Hash - <><CR><CR>PID - <><CR><CR>PPID - <><CR><CR>User - <><CR><CR>File type - <><CR><CR>Supporting files - <><CR><CR>Associated Logs - <><CR><CR>Persistence - <><CR><CR>Documentation - <><CR><CR>Description - <><CR><CR>Recommendation - <><CR><CR>### Malware Report ###<CR>]] <CR><CR><ESC>
        inoremap <F1> [[[ ### Malware Report ###<CR><CR>Target: <T# and IP ><CR><CR>Name - <><CR><CR>Hash - <><CR><CR>PID - <><CR><CR>PPID - <><CR><CR>User - <><CR><CR>File type - <><CR><CR>Supporting files - <><CR><CR>Associated Logs - <><CR><CR>Persistence - <><CR><CR>Documentation - <><CR><CR>Description - <><CR><CR>Recommendation - <><CR><CR>### Malware Report ###<CR>]] <CR><CR>
    " ]]

    " [[ F2 = MC Security Product
        nnoremap <F2> i[[[ ### Security Product ###<CR><CR>Target: <T# and IP ><CR><CR>Name - <><CR><CR>Version - <><CR><CR>(WIN) Primary registry key - <><CR><CR>(NIX) Config file or install directory<CR><CR>Documentation - <><CR><CR>Recommendation - <><CR><CR>###Security Product###<CR>]]<CR><CR><ESC>
        inoremap <F2> [[[ ### Security Product ###<CR><CR>Target: <T# and IP ><CR><CR>Name - <><CR><CR>Version - <><CR><CR>(WIN) Primary registry key - <><CR><CR>(NIX) Config file or install directory<CR><CR>Documentation - <><CR><CR>Recommendation - <><CR><CR>###Security Product###<CR>]]<CR><CR>
    " ]]

    " [[ F3 = MC Abnormal Logging
        nnoremap <F3> i[[[ ### Abnormal Logging ###<CR><CR>Target: <T# and IP ><CR><CR>Name - <><CR><CR>PID - <><CR><CR>PPID - <><CR><CR>User - <><CR><CR>Location of config file - <><CR><CR>Remote IP (hostname if IP cannot be identified) - <><CR><CR>Network connections - <><CR><CR>Documentation - <><CR><CR>Description - <><CR><CR>Recommendation - <><CR><CR> ### Abnormal Logging ###<CR><CR>]]<CR><ESC>
        inoremap <F3> [[[ ### Abnormal Logging ###<CR><CR>Target: <T# and IP ><CR><CR>Name - <><CR><CR>PID - <><CR><CR>PPID - <><CR><CR>User - <><CR><CR>Location of config file - <><CR><CR>Remote IP (hostname if IP cannot be identified) - <><CR><CR>Network connections - <><CR><CR>Documentation - <><CR><CR>Description - <><CR><CR>Recommendation - <><CR><CR> ### Abnormal Logging ###<CR><CR>]]<CR>
    "]]

    " [[ F4 = MC Privileged User
        nnoremap <F4> i[[[ ### Privileged User ### <CR><CR>Target: <T# and IP ><CR><CR>User - <><CR><CR>Access Time - <><CR><CR>Access Method - <><CR><CR>Privileges - <><CR><CR>Activity - <><CR><CR>Description - <><CR><CR>Recommendation - <><CR><CR>### Privileged User ###<CR>]]<CR><CR><ESC>
        inoremap <F4> [[[ ### Privileged User ### <CR><CR>Target: <T# and IP ><CR><CR>User - <><CR><CR>Access Time - <><CR><CR>Access Method - <><CR><CR>Privileges - <><CR><CR>Activity - <><CR><CR>Description - <><CR><CR>Recommendation - <><CR><CR>### Privileged User ###<CR>]]<CR><CR>
    " ]]

    " [[ F5 = Insert full timestamp (YYYY-MM-DD HH:MM:SS) at cursor
        nnoremap <F5> i<C-R>=strftime("%Y-%m-%d %H:%M:%S")<CR><Esc>
        inoremap <F5> <C-R>=strftime("%Y-%m-%d %H:%M:%S")<CR>
    " ]]

    " [[ F6 = NSDB Malware Report
        nnoremap <F6> i[[### Malware Report ### <CR><CR>Process name/options, PID, Parent ID, user, and hash <CR><CR>File type of malware binary and supporting files <CR><CR>Any associated logs generated by malware <CR><CR>Location and lines of any persistence mechanisms <CR><CR>Full path of malware files or support files <CR><CR>Any network connections opened/established by malware <CR><CR>Any identifiable text <CR><CR>Any/all modules/.dlls/etc loaded by malware <CR><CR>Brief description of malware purpose/actions and capabilities <CR><CR>Open source documentation <CR><CR>Recommendation <CR><CR>### END NSDB Malware Report ### <CR>]]<CR><CR><ESC>
        inoremap <F6> [[### Malware Report ### <CR><CR>Process name/options, PID, Parent ID, user, and hash <CR><CR>File type of malware binary and supporting files <CR><CR>Any associated logs generated by malware <CR><CR>Location and lines of any persistence mechanisms <CR><CR>Full path of malware files or support files <CR><CR>Any network connections opened/established by malware <CR><CR>Any identifiable text <CR><CR>Any/all modules/.dlls/etc loaded by malware <CR><CR>Brief description of malware purpose/actions and capabilities <CR><CR>Open source documentation <CR><CR>Recommendation <CR><CR>### END NSDB Malware Report ### <CR>]]<CR><CR>
    " ]]

    " [[ F7 = NSDB Security Product Report
        nnoremap <F7> i[[[ ### Security Product Report ###<CR><CR>Name and version of the product<CR><CR>Installation folder<CR><CR>Directory location of associated logs<CR><CR>Timestamp of all associated log files<CR><CR>Cloud based?; yes or no<CR><CR>Can we read the logs?; yes or no<CR><CR>If Yes, put the most recent 5 lines of logs in your NSDB File. If No, why?<CR><CR>Recommendation<CR><CR>### END NSDB Security Product Report ###<CR>]]<CR><ESC>
        inoremap <F7> [[[ ### Security Product Report ###<CR><CR>Name and version of the product<CR><CR>Installation folder<CR><CR>Directory location of associated logs<CR><CR>Timestamp of all associated log files<CR><CR>Cloud based?; yes or no<CR><CR>Can we read the logs?; yes or no<CR><CR>If Yes, put the most recent 5 lines of logs in your NSDB File. If No, why?<CR><CR>Recommendation<CR><CR>### END NSDB Security Product Report ###<CR>]]<CR><ESC><CR>
    " ]]

    " [[ F8 = NSDB Abnormal Logging Report
        nnoremap <F8> i[[[ ### Abnormal Logging Report ###<CR><CR>Process name/options, PID, Parent ID, user<CR><CR>Location of configuration file and it's abnormal or irregular contents<CR><CR>Hostname or IP of where logs are being sent<CR><CR>Any network connections opened/established by abnormal logging<CR><CR>Brief description of the abnormal, irregular or remote logging and a link to open source documentation if available.<CR><CR>Recommendation<CR><CR>### End NSDB Abnormal Logging Report ###<CR> ]]<CR><ESC>
        inoremap <F8> [[[ ### Abnormal Logging Report ###<CR><CR>Process name/options, PID, Parent ID, user<CR><CR>Location of configuration file and it's abnormal or irregular contents<CR><CR>Hostname or IP of where logs are being sent<CR><CR>Any network connections opened/established by abnormal logging<CR><CR>Brief description of the abnormal, irregular or remote logging and a link to open source documentation if available.<CR><CR>Recommendation<CR><CR>### End NSDB Abnormal Logging Report ###<CR> ]]<CR>
    " ]]

    " [[ F9 = NSDB Privileged User Report
        nnoremap <F9> a<C-R>[[[ ### Privileged User Report ###<CR><CR>Target - Where did you see this user?<CR><CR>User - What is their username?<CR><CR>Access time - How long have they been on?<CR><CR>Access method - Did they access locally? Remotely?<CR><CR>Provide all relevant details<CR><CR>Privileges - What are they capable of doing?<CR><CR>Activity - What are they currently doing?<CR><CR>Recommendation <CR><CR>### End NSDB Privileged User Report ###<CR>]]<CR><ESC>
        inoremap <F9> <C-R>[[[ ### Privileged User Report ###<CR><CR>Target - Where did you see this user?<CR><CR>User - What is their username?<CR><CR>Access time - How long have they been on?<CR><CR>Access method - Did they access locally? Remotely?<CR><CR>Provide all relevant details<CR><CR>Privileges - What are they capable of doing?<CR><CR>Activity - What are they currently doing?<CR><CR>Recommendation <CR><CR>### End NSDB Privileged User Report ###<CR>]] <CR>
    " ]]

    " [[ F10 = Menu
        nnoremap <F10> i [[ Help Menu<CR>F1 - MC Malware Report<CR>F2 - MC Security Report<CR>F3 - MC Abnormal Logging<CR>F4 - MC Privileged User<CR>F5 - Timestamp<CR>F6 - NSDB Malware Report<CR>F7 - NSDB Security Product Report<CR>F8 - NSDB Abnormal Logging Report<CR>F9 - NSDB Privileged User Report<CR>F10 - Help (You are here!)<CR>]]<ESC>
        inoremap <F10> [[Help Menu<CR>F1 - MC Malware Report<CR>F2 - MC Security Report<CR>F3 - MC Abnormal Logging<CR>F4 - MC Privileged User<CR>F5 - Timestamp<CR>F6 - NSDB Malware Report<CR>F7 - NSDB Security Product Report<CR>F8 - NSDB Abnormal Logging Report<CR>F9 - NSDB Privileged User Report<CR>F10 - Help (You are here!)<CR>]] <CR>
    " ]]

" ]]

