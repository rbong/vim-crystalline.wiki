This page serves as a comparison for those who are curious about just how much more performant crystalline may be than other statusline plugins.
The script below can also be used to measure performance impacts of any changes to the plugin.

Performance of a statusline is important, since the statusline must be recalculated and redrawn for every window on every change, and slight performance issues can make everything feel laggy.
Statusline plugins can also potentially add slight delay to startup time.

Performance is not the main goal of `vim-crystalline`, but it often is a side effect of its philosophy.
`vim-crystalline` only aims to contain functions which aid in creating your own statusline.

### Test Results

```bash
vim-crystalline startup time X100:
0:03.32

vim-crystalline redraw time X100:
0:00.18

lightline.vim startup time X100:
0:03.74

lightline.vim redraw time X100:
0:00.42

vim-airline startup time X100:
0:06.38

vim-airline redraw time X100:
0:04.52

vim-airline optimized startup time X100:
0:06.62

vim-airline optimized redraw time X100:
0:04.15

vanilla startup time X100:
0:02.11

vim-airline redraw time X100:
0:00.06

terminal information:
rxvt-unicode-256color

version information (abbreviated):
VIM - Vi IMproved 8.1 (2018 May 18, compiled Jan 29 2019 17:35:37)
Included patches: 1-842
Compiled by Arch Linux AUR
Huge version with GTK2 GUI.
```

### Meaning of the Test Results

I have tested several statusline setups and shared the results above.
The setups include instances of Vim with `vim-crystalline`, `lightline.vim`, different setups of `vim-airline`, and no statusline configuration.

Keep in mind that these are rough tests, since it's nearly impossible to measure the exact performance of a statusline in every situation where it might change.
If you know of a way to make these tests more accurate, or you can spot any other problems with them, please [post an issue](https://github.com/rbong/vim-crystalline/issues/new).

Because of the inaccurate nature of these tests, I try to be as fair as possible to the other plugins.
As such, the `vim-crystalline` instance is set up with the most extensive statusline example I have made available, including an instance of fugitive and the bufferline.

`lightline.vim`, in comparison with `vim-crystalline`, comes with no configuration, since it is minimal by default.

One `vim-airline` setup is with defaults, which has many plugins installed by default.
The other setup is optimized for performance, as described [here](https://github.com/vim-airline/vim-airline#performance).
I have done my best to include the most performant setup of `vim-airline` I could find using the instructions, but it can likely be optimized further.

The tests are run 100 times each to round out any variation.
The first test just measures vim startup time, and the second test measures creating a window split, redrawing the window, closing the window split, and redrawing again.
This forces the statusline to be re-set and redrawn at least 3 times.

The interpretation of the effectiveness of these tests is up to you.

I have included the script I used to generate these performance measurements below.

### The Test Script

This script is currently intended for Bash on Linux.
You must also have [vim-plug](https://github.com/junegunn/vim-plug) installed.

**!!! This script temporarily overwrites your .vimrc, back it up before running this !!!**

```bash
#!/usr/bin/env bash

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
  return (a:current ? crystalline#mode() . '%#Crystalline#' : '%#CrystallineInactive#')
        \\ . ' %f%h%w%m%r '
        \\ . (a:current ? '%#CrystallineFill# %{fugitive#head()} ' : '')
        \\ . '%=' . (a:current ? '%#Crystalline# %{&paste?"PASTE ":""}%{&spell?"SPELL ":""}' . crystalline#mode_color() : '')
        \\ . (a:width > 80 ? ' %{&ft}[%{&enc}][%{&ffs}] %l/%L %c%V %P ' : ' ')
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

log vim-airline redraw time X${ITER}:
$TIME $VIM -c "call MeasureTime(${ITER})"
log

log terminal information:
log $TERM
log

log version information:
$VIM --version >> "$OUT"

cp ~/.vimrc.bkp ~/.vimrc

cat "$OUT"
```
