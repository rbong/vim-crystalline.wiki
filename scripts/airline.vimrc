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
