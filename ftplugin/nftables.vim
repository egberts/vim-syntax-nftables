" Vim filetype plugin for nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-07-25
" Last Change:  2025-10-24
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/ftplugin
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         nftables.vim
" Directory:    ftplugin/
" Included by:  n/a (Vim runtime)
" Syntime:      n/a
"
" Description:
"   Buffer-local options and mappings for the nftables filetype.
"
" Warnings:
"   - Do not enable syntax or set `syntax` options here.
"
" Vim Developer Notes:
"   - Respect `b:did_ftplugin` and `b:undo_ftplugin`.
"

" ~/.vim/ftplugin/nftables.vim
"echom '[~/.vim/ftplugin/nftables][OK] Begin'
if exists('b:did_ftplugin')
  echomsg 'ftplugin/nftables.vim: Skipped (already loaded for buffer: ' . bufname('%') . ')'
  finish
endif

" don't put 'syntax enable'/'syntax sync fromstart' here, put it in syntax/nftables.vim
" echomsg 'ftplugin/nftables.vim: Applied for buffer: ' . bufname('%')

setlocal smartindent nocindent
setlocal commentstring=#%s
setlocal formatoptions-=t formatoptions+=croqnlj
setlocal comments=b:#
setlocal tabstop=4 shiftwidth=4 softtabstop=4 expandtab
setlocal textwidth=99

let b:undo_ftplugin = '
    \ setlocal formatoptions< comments< commentstring<
    \|setlocal tabstop< shiftwidth< softtabstop< expandtab< textwidth<
    \'

nnoremap <silent> <F12> :call nftables#syntax#reload()<CR>



" Faster response time for errors
set updatetime=500


let b:did_ftplugin = 1
"echom '[~/.vim/ftplugin/nftables][OK] End'
" vim: et ts=2 sts=2 sw=2
