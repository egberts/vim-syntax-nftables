" Vim syntax file for verdict_expr in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-01
" Last Change:  2026-11-01
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt/expr
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         verdict_expr.vim
" Directory:    syntax/nftables/table/chain/stmt/expr/
" Included by:  syntax/nftables/table/chain/stmt/expr.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables verdict expression semantic element.
"
" Warnings:
"   - Do not use 'containedin=', computationally expensive.
"   - Do not add inline comments using a double-quote, it alters patterns.
"   - Do not use 'keepend' except in the most innermost region blocks.
"   - 'to', 'set', 'name' keywords ALL GOES thru `stmt_expr`
"   - map_stmt_expr is semantic, not the TOKEN/keyword 'map'
"
" Vim Developer Notes:
"   - always add '\v' to any OR-combo list in `syntax match`
"   - place 'contained' keywords at EOL
"   - strongly discourage use '?' in `match` statements, make multiple match statements
"   - 'contains=' ordering MATTERS in `cluster` statements
"   - inner-'region' benefits from 'keepend', not outer-regions.
"   - ordering: between 'contains=' and 'nextgroup=', first one wins
"   - ordering: within 'contains=' and 'nextgroup=', last one wins
"   - no trailing commas allowed in 'contains=' / 'nextgroup=' lists
"   - consider relocating inner_inet_expr to after th_hdr_expr
"   - pair the 'highlight link'/'syntax match' together, in that order for minimal CPU burn and maximum maintainability
"

let s:verdict_expr_list_filepaths_semantic_early = []
let s:verdict_expr_list_filepaths_semantic_later = []

if exists('b:did_nftables_verdict_expr')
  call nftables#syntax#log('INFO', 'Skipped verdict_expr (already loaded for buffer: ' . bufname('%') . ')')
  finish
endif

" save the filespec of this script into a stack for logging purpose
let s:filepath_this_script = resolve(expand('<sfile>:p'))
call nftables#syntax#push(s:filepath_this_script)
" now we can use nftables#syntax#log()

call nftables#syntax#log('OK', 'Begin.')

" BEGIN OF 'syntax' statements
"
try
  " non-terminal semantic action processing
  for s:this_semantic_file in s:verdict_expr_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading verdict_expr syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "

"******************** BEGIN chain_expr ******************************
hi link   nft_verdict_expr_chain_expr_variable_expr nftHL_Chain
syn match nft_verdict_expr_chain_expr_variable_expr '\v\$[a-zA-Z][a-zA-Z0-9_]{0,63}' skipwhite contained
\ nextgroup=
\    @nft_c_stmt

hi link   nft_verdict_expr_chain_expr_identifier nftHL_Chain
syn match nft_verdict_expr_chain_expr_identifier '\v[a-zA-Z][a-zA-Z0-9_]{0,63}' skipwhite contained
\ nextgroup=
\    @nft_c_stmt
"******************** END chain_expr ******************************

"******************** BEGIN verdict_expr ******************************
hi link   nft_verdict_expr_keyword_continue nftHL_Statement
syn match nft_verdict_expr_keyword_continue "\vcontinue\ze[ \t\n;]" skipwhite contained
\ nextgroup=
\    @nft_c_stmt

hi link   nft_verdict_expr_keyword_accept nftHL_VerdictAccept
syn match nft_verdict_expr_keyword_accept '\vaccept\ze[ \t;\n]' skipwhite contained
\ nextgroup=
\    @nft_c_stmt

hi link   nft_verdict_expr_keyword_return nftHL_Statement
syn match nft_verdict_expr_keyword_return '\vreturn\ze[ \t;\n]' skipwhite contained
\ nextgroup=
\    @nft_c_stmt

hi link   nft_verdict_expr_keyword_drop nftHL_VerdictDrop
syn match nft_verdict_expr_keyword_drop '\vdrop\ze[ \t;\n]' skipwhite contained
\ nextgroup=
\    @nft_c_stmt


syn cluster nft_c_verdict_expr
\ contains=
\    nft_verdict_expr_keyword_continue,
\    nft_verdict_expr_keyword_accept,
\    nft_verdict_expr_keyword_return,
\    nft_verdict_expr_keyword_drop,
\    nft_verdict_stmt_verdict_expr_keyword_jump,
\    nft_verdict_stmt_verdict_expr_keyword_goto

"******************** BEGIN verdict_stmt ******************************


  for s:this_semantic_file in s:verdict_expr_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded verdict_expr for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define verdict_expr.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_verdict_expr = v:true
