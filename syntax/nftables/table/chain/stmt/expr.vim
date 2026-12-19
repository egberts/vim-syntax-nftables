" Vim syntax file for expr in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-09-30
" Last Change:  2026-12-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         expr.vim
" Directory:    syntax/nftables/table/chain/stmt/
" Included by:  syntax/nftables/table/chain/stmt.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables expression semantic element.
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
" Additional Notes:
" set_expr before verdict_map_expr
"

let s:expr_list_filepaths_semantic_early = [
\    'table/chain/stmt/expr/integer_expr.vim',
\    'table/chain/stmt/expr/boolean_expr.vim',
\    'table/chain/stmt/expr/hash_expr.vim',
\    'table/chain/stmt/expr/eth_hdr_expr.vim',
\    'table/chain/stmt/expr/arp_hdr_expr.vim',
\    'table/chain/stmt/expr/vlan_hdr_expr.vim',
\    'table/chain/stmt/expr/xfrm_expr.vim',
\    'table/chain/stmt/expr/meta_expr.vim',
\    'table/chain/stmt/expr/ip_hdr_expr.vim',
\    'table/chain/stmt/expr/tcp_hdr_expr.vim',
\    'table/chain/stmt/expr/udp_hdr_expr.vim',
\    'table/chain/stmt/expr/ct_expr.vim',
\    'table/chain/stmt/expr/rt_expr.vim',
\    'table/chain/stmt/expr/icmp_hdr_expr.vim',
\    'table/chain/stmt/expr/icmp6_hdr_expr.vim',
\    'table/chain/stmt/expr/map_expr.vim',
\    'table/chain/stmt/expr/socket_expr.vim',
\    'table/chain/stmt/expr/numgen_expr.vim',
\    'table/chain/stmt/expr/set_expr.vim',
\    'table/chain/stmt/expr/verdict_expr.vim',
\    'table/chain/stmt/expr/verdict_map_expr.vim',
\    'table/chain/stmt/expr/keyword_expr.vim',
\    'table/chain/stmt/expr/payload_raw_expr.vim',
\    'table/chain/stmt/expr/payload_expr.vim',
\    'table/chain/stmt/expr/tunnel_expr.vim',
\    'table/chain/stmt/expr/primary_expr.vim'
\    ]
" 'meta_expr' before 'ip_hdr_expr', so that 'ip length' is done by 'ip_hdr_expr'

let s:expr_list_filepaths_semantic_later = []

if exists('b:did_nftables_expr')
  call nftables#syntax#log('INFO', 'Skipped expr (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:expr_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading expr syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "

  for s:this_semantic_file in s:expr_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded expr for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define expr.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_expr = v:true
