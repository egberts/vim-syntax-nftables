" Vim syntax file for stmt_nat in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-01
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         stmt_nat.vim
" Directory:    syntax/nftables/table/chain/stmt/
" Included by:  syntax/nftables/table/chain/stmt.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables statement nat semantic element.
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

let s:stmt_nat_list_filepaths_semantic_early = []
let s:stmt_nat_list_filepaths_semantic_later = []

if exists('b:did_nftables_stmt_nat')
  call nftables#syntax#log('INFO', 'Skipped stmt_nat (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:stmt_nat_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading stmt_nat syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "



"******************** BEGIN nat_stmt ******************************
" 'to' stmt_expr->map_stmt_expr->concat_stmt_expr->basic_stmt_expr->exclusive_or_stmt_expr->and_stmt_expr->shift_stmt_expr->primary_stmt_expr
hi link   nft_stmt_nat_stmt_keyword_to nftHL_Write
syn match nft_stmt_nat_stmt_keyword_to '\vto\ze[ \t]' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link   nft_stmt_nat_stmt_nf_key_proto_keyword_ip6 nftHL_Define
syn match nft_stmt_nat_stmt_nf_key_proto_keyword_ip6 '\vip6\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_stmt_nat_stmt_keyword_to

hi link   nft_stmt_nat_stmt_nf_key_proto_keyword_ip nftHL_Define
syn match nft_stmt_nat_stmt_nf_key_proto_keyword_ip '\vip\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_stmt_nat_stmt_keyword_to

hi link   nft_stmt_nat_stmt_keyword_prefix nftHL_Keyword
syn match nft_stmt_nat_stmt_keyword_prefix '\vprefix' skipwhite contained

hi link   nft_stmt_nat_stmt_keyword_interval nftHL_Keyword
syn match nft_stmt_nat_stmt_keyword_interval '\vinterval' skipwhite contained

hi link   nft_stmt_nat_stmt_nat_stmt_alloc_keyword_dnat nftHL_Statement
syn match nft_stmt_nat_stmt_nat_stmt_alloc_keyword_dnat '\vdnat\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_stmt_nat_stmt_keyword_interval,
\    nft_stmt_nat_stmt_keyword_prefix,
\    nft_stmt_nat_stmt_nf_key_proto_keyword_ip6,
\    nft_stmt_nat_stmt_nf_key_proto_keyword_ip,
\    nft_stmt_nat_stmt_keyword_to,
\    @nft_c_primary_stmt_expr,
\    nft_Error

hi link   nft_stmt_nat_stmt_nat_stmt_alloc_keyword_snat nftHL_Statement
syn match nft_stmt_nat_stmt_nat_stmt_alloc_keyword_snat '\vsnat\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_stmt_nat_stmt_keyword_interval,
\    nft_stmt_nat_stmt_keyword_prefix,
\    nft_stmt_nat_stmt_nf_key_proto_keyword_ip6,
\    nft_stmt_nat_stmt_nf_key_proto_keyword_ip,
\    nft_stmt_nat_stmt_keyword_to,
\    nft_Error
"******************** END nat_stmt ******************************

  for s:this_semantic_file in s:stmt_nat_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded stmt_nat for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define stmt_nat.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_stmt_nat = v:true
