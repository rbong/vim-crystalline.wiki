All current screenshots are available in the [vim-crystalline README](https://github.com/rbong/vim-crystalline).
To update the screenshots, clone this wiki and update the `screenshots/` directory.

### Screenshot Script

To take screenshots like the ones in the README, use this script.

It requires
[xdotool](https://github.com/jordansissel/xdotool),
[shotgun](https://github.com/neXromancers/shotgun),
[ImageMagick](https://imagemagick.org/index.php),
[the Inconsolata font](https://fonts.google.com/specimen/Inconsolata),
and gvim.

Save the script to a file and set it up using `source script.sh`.

You can take screenshots of all the themes with `take_all_screenshots`.
You can take a screenshot of a single mode with `take_screenshots [theme] [background]`.
Screenshots will be saved to `~/crystalline_screenshots`.

Set the environment variables `WIN_W`, `WIN_H`, and `WIN_X` to adjust the position of the window so it fits into the captured area.
If you are using a tiling window manager, you may have to set it to floating mode so the window will be resized properly.
The captured area is hardcoded to keep all screenshots the same size.

If the window is not captured in time, set the `WAIT_TIME` environment variable.

```bash
WIN_W=${WIN_W:-640}
WIN_H=${WIN_H:-480}
WIN_X=${WIN_X:-10}
WIN_Y=${WIN_Y:-10}
WAIT_TIME=${WAIT_TIME:-0.1}

SCREENSHOT_DIR=~/crystalline_screenshots

rm -rf "$SCREENSHOT_DIR"
mkdir -p "$SCREENSHOT_DIR"

function take_screenshot() {
    THEME=${1:-default}
    BACKGROUND=${2:-dark}
    MODE=${3:-n}

    if [[ "$BACKGROUND" == "dark" ]]; then
        COLORSCHEME="elflord"
    else
        COLORSCHEME="default"
    fi

    cp ~/.vimrc ~/.vimrc.bkp
    cat <<EOF > ~/.vimrc
set guifont=Inconsolata\\ 13
set background=$BACKGROUND

set showtabline=2
set laststatus=2

call plug#begin('~/.vim/plugged')
    Plug 'rbong/vim-crystalline'
    function! StatusLine(current) abort
        let l:mode = '$MODE'
        let l:mode_color = g:crystalline_mode_colors[l:mode]
        let l:mode_label = g:crystalline_mode_labels[l:mode]
        return l:mode_color . l:mode_label . '%#Crystalline# [No Name] '
                    \\ . '%#CrystallineFill# master %=' 
                    \\ . '%#Crystalline# SPELL ' . l:mode_color
                    \\ . ' [utf-8][unix,dos] 0/1 0-1 All '
    endfunction
    function! TabLine() abort
        return crystalline#bufferline(0, 0, 0)
    endfunction
    let g:crystalline_statusline_fn = 'StatusLine'
    let g:crystalline_tabline_fn = 'TabLine'
    let g:crystalline_theme = '$THEME'
call plug#end()

colorscheme $COLORSCHEME
EOF

    gvim &
    disown

    sleep $WAIT_TIME
    cp ~/.vimrc.bkp ~/.vimrc

    sleep $WAIT_TIME
    xdotool search --name gvim windowsize 640 480
    xdotool search --name gvim windowmove 10 10

    sleep $WAIT_TIME
    shotgun -g "614x21+12+433" "$SCREENSHOT_DIR/${THEME}_${BACKGROUND}_${MODE}.png"

    pkill -9 gvim
}

function take_screenshots() {
    THEME=${1:-default}
    BACKGROUND=${2:-dark}

    take_screenshot "${THEME}" "${BACKGROUND}" n
    take_screenshot "${THEME}" "${BACKGROUND}" i
    take_screenshot "${THEME}" "${BACKGROUND}" v
    take_screenshot "${THEME}" "${BACKGROUND}" R

    NAME="$HOME/crystalline_screenshots/${THEME}_${BACKGROUND}"
    convert "${NAME}_n.png" "${NAME}_i.png" "${NAME}_v.png" "${NAME}_R.png" -append "${NAME}.png"

    rm -f "${NAME}_n.png" "${NAME}_i.png" "${NAME}_v.png" "${NAME}_R.png"
}

function take_all_screenshots() {
    take_screenshots "badwolf"
    take_screenshots "default"
    take_screenshots "dracula"
    take_screenshots "gruvbox"
    take_screenshots "gruvbox" "light"
    take_screenshots "hybrid"
    take_screenshots "hybrid" "light"
    take_screenshots "jellybeans"
    take_screenshots "molokai"
    take_screenshots "onedark"
    take_screenshots "papercolor" "light"
    take_screenshots "solarized"
    take_screenshots "solarized" "light"
}
```
