This page describes the configuration styles of `lightline.vim`, `vim-airline`, and `vim-crystalline`.

Desire for a different method of configuration from existing statusline plugins was one of the main driving forces behind the creation of `vim-crystalline`.
This page serves as an illustration for how it distinguishes itself from other plugins in this regard.

### vim-airline

`vim-airline` is a fully featured statusline out of the box.
It comes with many extensions, the majority of which are turned on by default.
To accomodate customization, and to allow plugin integration, it provides an API to define new sections of the statusline through functions.

A new section of the statuline can be defined using the following function:

```vim
call airline#parts#define_function('foo', 'GetFooText')
```

This section can then be hidden on windows with less than 50 columns in the following way:

```vim
call airline#parts#define_minwidth('foo', 50)
```

It can also be hidden conditionally:

```vim
call airline#parts#define_condition('foo', 'getcwd() =~ "work_dir"')
```

It can then be added to the statusline in the following way:

```vim
let g:airline_section_y = airline#section#create_right(['ffenc','foo'])
```

For a full description of `vim-airline`'s configuration capabilities, see `:help airline-advanced-customization` if you have it installed.
[The help document can also be read online](https://raw.githubusercontent.com/vim-airline/vim-airline/master/doc/airline.txt).

### lightline.vim

`lightline.vim`, much like airline, provides a full statusline out of the box.
Unlike airline, it does not come with many extensions, electing instead for providing a base for power users and plugin developers to build on top of.
The statusline can be customized through a global object which describes the sections of the statusline and their individual elements.

A new element can be defined by adding it to an object:

```vim
" raw statusline item
let g:lightline.component = { 'foo': '%{GetFooText()}' }
" allows returning statusline elements from the function
let g:lightline.component_function = { 'foo': 'GetFooText' }
" allows returning lightline sections from the function
let g:lightline.component_expand = { 'foo': 'GetFooText' }
" define component_expand element colors
let g:lightline.component_type = { 'foo': 'raw' }
```

The elements can be hidden based on different conditions, depending on how they were defined:

```vim
let g:lightline.component_visible_condition = { 'foo': 'getcwd() =~ "working_dir"' }
let g:lightline.component_function_visible_condition = { 'foo': 'getcwd() =~ "working_dir"' }
" component_expand elements must handle hiding their own elements
```

Elements can be added to the active statusline in the following way:

```vim
let g:lightline.active = { 'right': [['foo', 'syntastic', 'lineinfo'], ['percent'], ['fileformat', 'fileencoding', 'filetype']] }
```

More details on configuring lightline are available throughout `:help lightline` if you have it installed.
You can also [read the help document online](https://raw.githubusercontent.com/itchyny/lightline.vim/master/doc/lightline.txt).

### vim-crystalline

`vim-crystalline` is not a fully featured statusline out of the box, unlike lightline or airline.
It instead contains functions and options for building your own statusline, just as if you were using `:set statusline` in vanilla vim.

Elements do not need to be declared, they only need to be appended to the statusline output:

```vim
" allow the element to return statusline elements
let statusline .= GetFooText()
" alternatively, get the element separately in each window
let statusline .= '%{GetFooText()}'
```

The element can be hidden based on width and conditions:

```vim
if getcwd() =~ 'work_dir' && a:width >= 50
  let statusline .= GetFooText()
endif
```

The statusline function would altogether look something like this:

```vim
function! StatusLine(current, width)
  return ' %f%h%w%m%r %='
        \ . ((getcwd() =~ 'work_dir' && a:width >= 50) ? GetFooText() : '')
        \ . ' %{&ft}[%{&fenc!=#""?&fenc:&enc}][%{&ff}] %l/%L %c%V %P '
endfunction
let g:crystalline_statusline_fn = 'StatusLine'
set laststatus=2
```

More examples are available in the [README](https://github.com/rbong/vim-crystalline).
Full documentation is available through `:help crystalline` if you have it installed, or [online](https://raw.githubusercontent.com/rbong/vim-crystalline/master/doc/crystalline.txt).
Documentation on Vim's builtin statusline elements is availble through `:help statusline`, or it can be read [here](https://vimhelp.org/options.txt.html#%27statusline%27).
