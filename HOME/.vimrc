syntax on
set nu
set tabstop=4        " The width of a TAB is set to 4.
                     " Still it is a \t. It is just that
                     " Vim will interpret it to be having
                     " a width of 4.

set shiftwidth=4     " Indents will have a width of 4
set softtabstop=4    " Sets the number of columns for a TAB
set expandtab        " Expand TABs to spaces

" QoL options (LazyVim-style)
set ignorecase smartcase
set splitbelow splitright
set undofile
set path+=**         " gf/:find can resolve files under cwd
set wildmenu

" leader
let mapleader = " "

" netrw
let g:netrw_winsize=25  " Set the netrw window size to 25% of the screen width
let g:netrw_preview=1   " Enable preview of files in netrw
let g:netrw_liststyle=3 " The usual style for newer editors

" Use ripgrep if available
if executable('rg') | set grepformat+=%f:%l:%c:%m grepprg=rg\ --vimgrep\ --no-heading\ --smart-case | endif

" global + fuzzy
command -nargs=* CustomGrep grep <args> | copen
" Browse oldfiles with a filter
command! -nargs=? BrowseOldfiles call s:browse_oldfiles(<q-args>)

function! s:browse_oldfiles(arg)
  if empty(a:arg)
    browse oldfiles
  else
    execute 'browse filter /' . a:arg . '/ oldfiles'
  endif
endfunction

" --- macros (from LazyVim lua/config/keymaps.lua)
" [m]acro [y]ank [r]elative [p]ath to clipboard
nnoremap <silent> <leader>myrp :call <SID>YankRelPath()<CR>
function! s:YankRelPath()
  let @+ = expand('%:~:.')
  echo 'Copied to clipboard: ' . @+
endfunction

" [m]acro [y]ank [s]election [r]eference to clipboard
vnoremap <silent> <leader>mysr :call <SID>YankSelRef()<CR>
function! s:YankSelRef()
  let l:start = line("'<")
  let l:last = line("'>")
  if l:start > l:last
    let [l:start, l:last] = [l:last, l:start]
  endif
  let l:ref = expand('%:~:.') . ':' . (l:start == l:last ? string(l:start) : l:start . '-' . l:last)
  let @+ = l:ref
  echo 'Copied to clipboard: ' . l:ref
endfunction

" --- windows (LazyVim)
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
nnoremap <leader>- <C-w>s
nnoremap <leader><bar> <C-w>v
nnoremap <leader>wd <C-w>c
nnoremap <leader>wo <C-w>o

" --- buffers (LazyVim)
nnoremap <silent> [b :bprevious<CR>
nnoremap <silent> ]b :bnext<CR>
nnoremap <silent> <S-h> :bprevious<CR>
nnoremap <silent> <S-l> :bnext<CR>
nnoremap <leader>bb <C-^>
nnoremap <silent> <leader>bd :bdelete<CR>
nnoremap <silent> <leader>bo :call <SID>bd_others()<CR>
function! s:bd_others()
  let l:cur = bufnr('%')
  for l:b in range(1, bufnr('$'))
    if buflisted(l:b) && l:b != l:cur && !getbufvar(l:b, '&modified')
      silent execute 'bdelete' l:b
    endif
  endfor
endfunction

" --- files (LazyVim)
" fuzzy file finder in pure vimscript: type letters in any order, <Tab> to
" complete, <CR> to open. candidates come from rg --files (or fd/find).
command! -nargs=0 FuzzyFile call s:FuzzyFile()
function! s:FuzzyFile() abort
  let s:fuzzy_cache = s:ListProjectFiles()
  let l:sel = input('Fuzzy file: ', '', 'customlist,s:FuzzyFileComplete')
  redraw
  call s:FuzzyFileOpen(l:sel)
endfunction

function! s:FuzzyFileOpen(sel) abort
  if empty(a:sel)
    return
  endif
  let l:path = a:sel
  if !filereadable(l:path)
    " <CR> without Tab-completing: take the best fuzzy match
    let l:matches = s:FuzzyFileComplete(a:sel, '', 0)
    if !empty(l:matches)
      let l:path = l:matches[0]
    endif
  endif
  if filereadable(l:path)
    execute 'edit' fnameescape(l:path)
  else
    echoerr 'Not readable: ' . l:path
  endif
endfunction

function! s:FuzzyFileComplete(arg, cmdline, cursor) abort
  if empty(a:arg)
    return s:fuzzy_cache[:49]
  endif
  " chars in order, anywhere in the path (ignorecase)
  let l:re = join(map(split(a:arg, '\zs'), { _, c -> escape(c, '\^$.*[]~') }), '.*')
  let l:hits = filter(copy(s:fuzzy_cache), { _, f -> f =~? l:re })
  " rank: shorter paths first
  return sort(l:hits, { a, b -> len(a) - len(b) })[:49]
endfunction

function! s:ListProjectFiles() abort
  if executable('rg')
    return systemlist('rg --files --hidden --glob "!.git" 2>/dev/null')
  endif
  if executable('fd')
    return systemlist('fd --type f --hidden --exclude .git --exclude node_modules 2>/dev/null')
  endif
  return systemlist('find . -type f -not -path "*/.git/*" 2>/dev/null')
endfunction

nnoremap <silent> <leader><space> :FuzzyFile<CR>
nnoremap <silent> <leader>ff :FuzzyFile<CR>
nnoremap <leader>fr :BrowseOldfiles<Space>
nnoremap <leader>e :Lexplore<CR>
nnoremap <leader>fe :Lexplore<CR>

" --- search/grep (LazyVim)
nnoremap <leader>/ :silent CustomGrep<Space>
nnoremap <leader>sg :silent CustomGrep<Space>
nnoremap <silent> <leader>sw :silent grep! <cword><Bar>copen<CR>

" --- quickfix / tabs (LazyVim)
nnoremap <silent> [q :cprevious<CR>
nnoremap <silent> ]q :cnext<CR>
nnoremap <silent> [t :tabprevious<CR>
nnoremap <silent> ]t :tabnext<CR>

" --- quit / session (LazyVim)
nnoremap <leader>qq :qa<CR>
nnoremap <leader>qd :qa!<CR>
nnoremap <leader>qS :mksession! Session.vim<CR>
nnoremap <leader>qs :silent! source Session.vim<CR>

" --- toggles (LazyVim <leader>u…)
nnoremap <leader>uw :setl wrap!<CR>
nnoremap <leader>us :setl spell!<CR>
nnoremap <leader>ul :setl rnu!<CR>
nnoremap <leader>ub :let &background = &background ==# 'dark' ? 'light' : 'dark'<CR>
nnoremap <leader>ug :let &signcolumn = &signcolumn ==# 'yes' ? 'auto' : 'yes'<CR>

" --- misc
" [t][h]eme
nnoremap <Leader>th :colorscheme 
" [y]ank to system clipboard
vnoremap <leader>y "+y

" --- QoL
nnoremap <silent> <Esc> :nohlsearch<CR>
vnoremap < <gv
vnoremap > >gv

" 'nvim' specific, not applicable to 'vim'
if has('nvim')
    " background transparent
    hi Normal guibg=NONE ctermbg=NONE
endif
