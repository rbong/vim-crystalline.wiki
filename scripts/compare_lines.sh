#!/usr/bin/env bash

# !!! This script temporarily overwrites your .vimrc, back it up before running this !!!

ITER=${ITER:-100}
VIM=${VIM:-vim}
OUT=${OUT:-line_performance.log}

MEASURE_TIME="function! MeasureTime(iter)
    for l:i in range(a:iter)
      vsplit
      redraw
      quit
      redraw
    endfor
    qa
endfunction"
TIME="/usr/bin/time -f %E -o $OUT -a"

function log() {
  echo $* >> "$OUT"
}

rm "$OUT"
echo logging to "$OUT"

cp ~/.vimrc ~/.vimrc.bkp

cat <<EOF > ~/.vimrc
$MEASURE_TIME

function! StatusLine(current, width)
  return (a:current ? crystalline#mode() . crystalline#right_mode_sep('') : '%#CrystallineInactive#')
        \\ . ' %f%h%w%m%r '
        \\ . (a:current ? crystalline#right_sep('', 'Fill') . ' %{fugitive#head()} ' : '')
        \\ . '%=' . (a:current ? crystalline#left_sep('', 'Fill') . ' %{&paste?"PASTE ":""}%{&spell?"SPELL ":""}' . crystalline#left_mode_sep('') : '')
        \\ . (a:width > 80 ? ' %{&ft}[%{&fenc!=#""?&fenc:&enc}][%{&ff}] %l/%L %c%V %P ' : ' ')
endfunction

function! TabLine()
  let l:vimlabel = has('nvim') ?  ' NVIM ' : ' VIM '
  return crystalline#bufferline(2, len(l:vimlabel), 1) . '%=%#CrystallineTab# ' . l:vimlabel
endfunction

let g:crystalline_statusline_fn = 'StatusLine'
let g:crystalline_tabline_fn = 'TabLine'
let g:crystalline_theme = 'default'

set showtabline=2
set laststatus=2


call plug#begin()
Plug('rbong/vim-crystalline')
Plug('tpope/vim-fugitive')
call plug#end()
EOF

$VIM -c "PlugInstall | PlugUpdate | qa"

log vim-crystalline startup time X${ITER}:
$TIME bash -c "for i in \$(seq '"$ITER"'); do
  $VIM -c q
done"
log

log vim-crystalline redraw time X${ITER}:
$TIME $VIM -c "call MeasureTime(${ITER})"
log

cat <<EOF > ~/.vimrc
$MEASURE_TIME

set showtabline=2
set laststatus=2

call plug#begin()
Plug('itchyny/lightline.vim')
call plug#end()
EOF

$VIM -c "PlugInstall | PlugUpdate | qa"

log lightline.vim startup time X${ITER}:
$TIME bash -c "for i in \$(seq '"$ITER"'); do
  $VIM -c q
done"
log

log lightline.vim redraw time X${ITER}:
$TIME $VIM -c "call MeasureTime(${ITER})"
log

cat <<EOF > ~/.vimrc
$MEASURE_TIME

call plug#begin('~/.vim/plugged')
    Plug 'vim-airline/vim-airline'
call plug#end()
EOF

$VIM -c "PlugInstall | PlugUpdate | qa"

log vim-airline startup time X${ITER}:
$TIME bash -c "for i in \$(seq '"$ITER"'); do
  $VIM -c q
done"
log

log vim-airline redraw time X${ITER}:
$TIME $VIM -c "call MeasureTime(${ITER})"
log

cat <<EOF > ~/.vimrc
$MEASURE_TIME

let g:airline_extensions = []
let g:airline_highlighting_cache = 1

call plug#begin('~/.vim/plugged')
    Plug 'vim-airline/vim-airline'
call plug#end()
EOF

$VIM -c "PlugInstall | PlugUpdate | qa"

log vim-airline optimized startup time X${ITER}:
$TIME bash -c "for i in \$(seq '"$ITER"'); do
  $VIM -c q
done"
log

log vim-airline optimized redraw time X${ITER}:
$TIME $VIM -c "call MeasureTime(${ITER})"
log

cat <<EOF > ~/.vimrc
$MEASURE_TIME
EOF

log vanilla startup time X${ITER}:
$TIME bash -c "for i in \$(seq '"$ITER"'); do
  $VIM -c q
done"
log

log vanilla redraw time X${ITER}:
$TIME $VIM -c "call MeasureTime(${ITER})"
log

log terminal information:
log $TERM
log

log version information:
$VIM --version >> "$OUT"

cp ~/.vimrc.bkp ~/.vimrc

cat "$OUT"
