" Vim test harness for nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-09-21
" Last Change:  2025-11-03
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/test
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         test_nftables_integration.vim
" Directory:    test/
" Included by:  n/a (test harness)
" Syntime:      n/a
"
" Description:
"   Vim test harness: test nftables integration.
"
" Warnings:
"   - This file is a test harness; do not load it as production syntax.
"
" Vim Developer Notes:
"   - Run with `vim -u NONE -S <this file>`.
"

" test_nftables_integration.vim
new
setlocal buftype=nofile
setlocal bufhidden=wipe
"setlocal filetype=nftables
"setlocal syntax=nftables

" Read I&T nftables ruleset file
silent 0read ultimate-chain-map_stmt_expr.nft

setfiletype nftables
runtime! syntax/nftables.vim

syntime on
syntax sync fromstart
redraw!
syntime report

