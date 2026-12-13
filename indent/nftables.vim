" Vim indent file for nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-07-25
" Last Change:  2026-05-08
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/indent
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         nftables.vim
" Directory:    indent/
" Included by:  n/a (Vim runtime)
" Syntime:      n/a
"
" Description:
"   Indent expressions and options for nftables configuration files.
"
" Warnings:
"   - Keep the buffer-local `did_indent` guard.
"
" Vim Developer Notes:
"   - Test with `:setlocal indentexpr?` and `gg=G`.
"

" Only load this indent file when no other was loaded.
if get(g:, 'nft_debug', '') >= 2
  call nftables#syntax#log('OK', 'Begin')
endif

if exists('b:did_indent')
  finish
endif
let b:did_indent = 1

setlocal cindent
setlocal cinoptions=L0,(0,Ws,J1,j1,+N
setlocal cinkeys=0{,0},!^F,o,O,0[,0]
" Don't think cinwords will actually do anything at all... never mind
setlocal cinwords=table,chain

" Some preliminary settings
setlocal nolisp         " Make sure lisp indenting doesn't supersede us
setlocal autoindent     " indentexpr isn't much help otherwise
" Also do indentkeys, otherwise # gets shoved to column 0 :-/
setlocal indentkeys=0{,0},!^F,o,O,0[,0]
if get(g:, 'nft_debug', '') >= 2
  call nftables#syntax#log('OK', 'End')
endif

