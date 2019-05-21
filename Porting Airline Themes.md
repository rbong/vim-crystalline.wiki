To port themes from Airline, use the following `.vimrc`.
It will take airline highlight groups and translate them into approximately equivalent `vim-crystalline` highlight groups.

After copying the `.vimrc` below, use `:set background=[light|dark]` to the desired value.
For some themes, you will want to perform the steps with both `light` and `dark`.
Then, use `AirlineTheme [theme]` to set the theme.
You can then use `call StealAirlineTheme()` and the appropriate highlight groups will be copied to your clipboard.

After it is copied, put the highlight groups in a function named `crystalline#theme#theme_name#set_theme`.
Put the function in your Vim folder or the appropriate plugin directory under `autoload/crystalline/theme/theme_name.vim`.

Example: [the solarized vim-crystalline theme](https://github.com/rbong/vim-crystalline/blob/master/autoload/crystalline/theme/solarized.vim).

Note that some airline themes require launching in both the terminal and in gvim to get both `cterm` and `gui` styles.
You can tell that if it is terminal-only or gvim-only if all highlight groups only have `guifg` and `guibg` attributes or only `ctermfg` and `ctermbg` attributes.

If you have a theme you would like to submit, please [make a pull request](https://help.github.com/en/articles/creating-a-pull-request).
If you need help porting a theme, please [submit an issue](https://github.com/rbong/vim-crystalline/issues/new).

```vim
function! StealAirlineTheme()
  let l:c = ''

  call airline#highlighter#highlight(['normal'], bufnr('%'))
  redir @a | hi airline_a | redir END

  let l:c .= substitute(@a, '.*xxx', '  hi CrystallineNormalMode ', '')
  let l:c .= "\n"

  call airline#highlighter#highlight(['insert'], bufnr('%'))
  redir @a | hi airline_a | redir END

  let l:c .= substitute(@a, '.*xxx', '  hi CrystallineInsertMode ', '')
  let l:c .= "\n"

  call airline#highlighter#highlight(['visual'], bufnr('%'))
  redir @a | hi airline_a | redir END

  let l:c .= substitute(@a, '.*xxx', '  hi CrystallineVisualMode ', '')
  let l:c .= "\n"

  call airline#highlighter#highlight(['replace'], bufnr('%'))
  redir @a | hi airline_a | redir END

  let l:c .= substitute(@a, '.*xxx', '  hi CrystallineReplaceMode', '')
  let l:c .= "\n"

  call airline#highlighter#highlight(['normal'], bufnr('%'))

  redir @a | hi airline_b | redir END

  let l:c .= substitute(@a, '.*xxx', '  hi Crystalline           ', '')
  let l:c .= "\n"

  redir @a | hi airline_a_inactive | redir END

  let l:c .= substitute(@a, '.*xxx', '  hi CrystallineInactive   ', '')
  let l:c .= "\n"

  redir @a | hi airline_c | redir END

  let l:c .= substitute(@a, '.*xxx', '  hi CrystallineFill       ', '')
  let l:c .= "\n"

  redir @a | hi airline_tab | redir END

  let l:c .= substitute(@a, '.*xxx', '  hi CrystallineTab        ', '')
  let l:c .= "\n"

  redir @a | hi airline_tablabel | redir END

  let l:c .= substitute(@a, '.*xxx', '  hi CrystallineTabType    ', '')
  let l:c .= "\n"

  redir @a | hi airline_tabsel | redir END

  let l:c .= substitute(@a, '.*xxx', '  hi CrystallineTabSel     ', '')
  let l:c .= "\n"

  redir @a | hi airline_tabfill | redir END

  let l:c .= substitute(@a, '.*xxx', '  hi CrystallineTabFill    ', '')

  let @+ = l:c
endfunction

call plug#begin('~/.vim/plugged')
    Plug 'vim-airline/vim-airline'
    Plug 'vim-airline/vim-airline-themes'
    let g:airline#extensions#tabline#enabled = 1
call plug#end()
```
