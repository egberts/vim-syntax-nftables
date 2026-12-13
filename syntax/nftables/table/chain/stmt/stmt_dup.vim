" Vim syntax file for stmt_dup in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2026-11-01
" Last Change:  2026-11-01
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         stmt_dup.vim
" Directory:    syntax/nftables/table/chain/stmt/
" Included by:  syntax/nftables/table/chain/stmt.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables statement dup semantic element.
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

let s:stmt_dup_list_filepaths_semantic_early = []
let s:stmt_dup_list_filepaths_semantic_later = []

if exists('b:did_nftables_stmt_dup')
  call nftables#syntax#log('INFO', 'Skipped stmt_dup (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:stmt_dup_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading stmt_dup syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "
"******************** BEGIN dup_stmt ******************************
hi link   nft_dup_stmt_keyword_to nftHL_Write
syn match nft_dup_stmt_keyword_to '\vto' skipwhite contained
\ nextgroup=
\    @nft_c_stmt_expr

hi link   nft_dup_stmt_nf_key_proto_keyword_ip nftHL_Define
syn match nft_dup_stmt_nf_key_proto_keyword_ip '\vip' skipwhite contained
\ nextgroup=
\    nft_dup_stmt_keyword_to

hi link   nft_dup_stmt_nf_key_proto_keyword_ip6 nftHL_Define
syn match nft_dup_stmt_nf_key_proto_keyword_ip6 '\vip6' skipwhite contained
\ nextgroup=
\    nft_dup_stmt_keyword_to

hi link   nft_stmt_dup_stmt_keyword_dup nftHL_Statement
syn match nft_stmt_dup_stmt_keyword_dup '^\v[\t ]{0,16}\zsdup' skipwhite contained
\ nextgroup=
\    nft_dup_stmt_nf_key_proto_keyword_ip6,
\    nft_dup_stmt_nf_key_proto_keyword_ip,
\    nft_dup_stmt_keyword_to,
\    nft_Error
"******************** END dup_stmt ******************************
"******************** BEGIN dup_stmt ******************************
hi link   nft_dup_stmt_expr_keyword_to nftHL_Write
syn match nft_dup_stmt_expr_keyword_to '\vto' skipwhite contained
\ nextgroup=
\    @nft_c_stmt_expr

hi link   nft_dup_stmt_expr_nf_key_proto_keyword_ip nftHL_Define
syn match nft_dup_stmt_expr_nf_key_proto_keyword_ip '\vip' skipwhite contained
\ nextgroup=
\    nft_dup_stmt_expr_keyword_to

hi link   nft_dup_stmt_expr_nf_key_proto_keyword_ip6 nftHL_Define
syn match nft_dup_stmt_expr_nf_key_proto_keyword_ip6 '\vip6' skipwhite contained
\ nextgroup=
\    nft_dup_stmt_expr_keyword_to

hi link   nft_stmt_dup_expr_keyword_dup nftHL_Statement
syn match nft_stmt_dup_expr_keyword_dup '\vdup' skipwhite contained
\ nextgroup=
\    nft_dup_stmt_expr_nf_key_proto_keyword_ip6,
\    nft_dup_stmt_expr_nf_key_proto_keyword_ip,
\    nft_dup_stmt_expr_keyword_to,
\    nft_Error
"******************** END dup_stmt_expr ******************************




  for s:this_semantic_file in s:stmt_dup_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded stmt_dup for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define stmt_dup.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_stmt_dup = v:true
