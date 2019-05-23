To port themes from Airline, use the following `.vimrc`.
It will take airline highlight groups and translate them into approximately equivalent `vim-crystalline` highlight groups.

[Download the .vimrc here](https://github.com/rbong/vim-crystalline/wiki/scripts/airline.vimrc).

After downloading the `.vimrc`, run `:PlugInstall` to download airline.
You can use `:set background=[light|dark]` to set the background the desired value.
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
