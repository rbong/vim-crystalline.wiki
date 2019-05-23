This page serves as a comparison for those who are curious about just how much more performant crystalline may be than other statusline plugins.
The script below can also be used to measure performance impacts of any changes to the plugin.

Performance of a statusline is important, since the statusline must be recalculated and redrawn for every window on every change, and slight performance issues can make everything feel laggy.
Statusline plugins can also potentially add slight delay to startup time.

Performance is not the main goal of `vim-crystalline`, but it often is a side effect of its philosophy.
`vim-crystalline` only aims to contain functions which aid in creating your own statusline.

### Test Results

```bash
vim-crystalline startup time X100:
0:03.50

vim-crystalline redraw time X100:
0:00.21

lightline.vim startup time X100:
0:03.68

lightline.vim redraw time X100:
0:00.40

vim-airline startup time X100:
0:06.26

vim-airline redraw time X100:
0:04.82

vim-airline optimized startup time X100:
0:06.71

vim-airline optimized redraw time X100:
0:04.03

vanilla startup time X100:
0:02.28

vanilla redraw time X100:
0:00.06

terminal information:
rxvt-unicode-256color

version information (abbreviated):
VIM - Vi IMproved 8.1 (2018 May 18, compiled Jan 29 2019 17:35:37)
Included patches: 1-842
Compiled by Arch Linux AUR
Huge version with GTK2 GUI.  Features included (+) or not (-):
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

**!!! This script temporarily overwrites your .vimrc, back it up before running this !!!**

[Download the script here](https://github.com/rbong/vim-crystalline/wiki/scripts/compare_lines.sh).

This script is currently intended for Bash on Linux.
You must also have [vim-plug](https://github.com/junegunn/vim-plug) installed.
