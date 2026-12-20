vert terminal klaus
hide

nnoremap <Leader>u :set errorformat=%f <BAR> cexpr system("klaus fetch") <CR>
nnoremap <Leader>a :call ApplyPatchFromCurrentFile() <CR>
