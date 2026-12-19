=======
" Vim after-load hooks for nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2026-12-11
" Last Change:  2026-12-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/after
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         nftables.vim
" Directory:    after/
" Included by:  n/a (Vim runtime)
" Syntime:      n/a
"
" Description:
"   Post-load color and behavior hooks for the nftables filetype.
"
" Warnings:
"   - Limit this file to post-load hooks.
"
" Vim Developer Notes:
"   - Keep hooks cheap; this runs for every nftables buffer.
"

" autocmd FileType nftables call s:ApplyNftablesColorscheme()
