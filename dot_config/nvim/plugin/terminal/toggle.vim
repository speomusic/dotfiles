function! ToggleTerminal()
    if get(b:, 'ToggleTerminal') | return HideTerminal() | endif
    let l:term = get(t:, 'ToggleTerminal', -1)
    if bufexists(l:term)
        execute bufwinnr(l:term) < 0 ? 'sbuffer '..l:term : bufwinnr(l:term)..'wincmd w'
        if mode() == 'n' | normal! i
        endif
    else
        horizontal terminal
        let [b:ToggleTerminal, t:ToggleTerminal] = [v:true, bufnr()]
    endif
    wincmd J
endfunction

function! HideTerminal()
    if winnr('$') > 1
        let l:term = bufnr() | wincmd p | execute bufwinnr(l:term)..'hide'
    elseif buflisted(bufnr('#')) && !getbufvar(bufnr('#'), 'ToggleTerminal')
        hide buffer #
    else
        hide enew
    endif
endfunction
