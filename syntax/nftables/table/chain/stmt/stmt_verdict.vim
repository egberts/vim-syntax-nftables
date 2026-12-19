" Vim syntax file for stmt_verdict in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-01
" Last Change:  2026-11-01
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         stmt_verdict.vim
" Directory:    syntax/nftables/table/chain/stmt/
" Included by:  syntax/nftables/table/chain/stmt.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables statement verdict semantic element.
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

let s:stmt_verdict_list_filepaths_semantic_early = []
let s:stmt_verdict_list_filepaths_semantic_later = []

if exists('b:did_nftables_stmt_verdict')
  call nftables#syntax#log('INFO', 'Skipped stmt_verdict (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:stmt_verdict_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading stmt_verdict syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "


"******************** BEGIN verdict_stmt ******************************
hi link   nft_verdict_stmt_verdict_map_stmt_keyword_vmap nftHL_Write
syn match nft_verdict_stmt_verdict_map_stmt_keyword_vmap '\vvmap' skipwhite contained
\ nextgroup=
\    nft_verdict_map_expr_block_delimiters

hi link   nft_verdict_map_stmt_keyword_vmap nftHL_Substatement
syn match nft_verdict_map_stmt_keyword_vmap '\vvmap\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_verdict_map_expr_set_ref_expr_set_ref_symbol_expr_at_identifier,
\    nft_verdict_map_expr_set_ref_expr_variable_expr,
\    nft_verdict_map_expr_block_delimiters,
\    nft_Error


hi link   nft_verdict_stmt_verdict_expr_keyword_goto nftHL_VerdictGoto
syn match nft_verdict_stmt_verdict_expr_keyword_goto '\vgoto\ze[ \t\n]' skipwhite contained
\ nextgroup=
\    nft_verdict_expr_chain_expr_variable_expr,
\    nft_verdict_expr_chain_expr_identifier,
\    nft_chain_stmt_block_delimiters,
\    nft_rule_cluster_Error

hi link   nft_verdict_stmt_verdict_expr_keyword_jump nftHL_VerdictJump
syn match nft_verdict_stmt_verdict_expr_keyword_jump '\vjump\ze[ \t]' keepend skipwhite contained
\ nextgroup=
\    nft_verdict_expr_chain_expr_variable_expr,
\    nft_verdict_expr_chain_expr_identifier,
\    nft_chain_stmt_block_delimiters,
\    nft_rule_cluster_Error

" verdict_stmt->stmt
" verdict_stmt covers:
"    'accept'
"    'drop'
"    'continue'
"    'goto <identifier>'  verdict_stmt->verdict_expr->chain_expr->identifier
"    'goto $VARIABLE'  verdict_stmt->verdict_expr->chain_expr->variable_expr
"    'goto' { stmt }
"    'jump' { stmt }
"    'return'
"    concat_expr 'vmap'  verdict_stmt->verdict_map_stmt->'vmap'->verdict_map_expr

syn cluster nft_c_verdict_stmt
\ contains=
\    nft_verdict_expr_keyword_continue,
\    nft_verdict_expr_keyword_accept,
\    nft_verdict_expr_keyword_return,
\    nft_verdict_expr_keyword_drop,
\    nft_verdict_expr_keyword_goto,
\    nft_verdict_expr_keyword_jump
" do not include 'vmap' in 'verdict_stmt' as concat_expr in verdict_map_stmt comes before that

"******************** BEGIN verdict_stmt ******************************

  for s:this_semantic_file in s:stmt_verdict_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded stmt_verdict for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define stmt_verdict.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_stmt_verdict = v:true
