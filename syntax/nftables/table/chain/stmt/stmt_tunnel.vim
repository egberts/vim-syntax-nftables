" Vim syntax file for stmt_tunnel in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2026-12-11
" Last Change:  2026-12-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         stmt_tunnel.vim
" Directory:    syntax/nftables/table/chain/stmt/
" Included by:  syntax/nftables/table/chain/stmt.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables statement tunnel semantic element.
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

let s:stmt_tunnel_list_filepaths_semantic_early = []
let s:stmt_tunnel_list_filepaths_semantic_later = []

if exists('b:did_nftables_stmt_tunnel')
  call nftables#syntax#log('INFO', 'Skipped stmt_tunnel (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:stmt_tunnel_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading stmt_tunnel syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "

" ********************* BEGIN 'objref_stmt_tunnel' *******************
" objref_stmt_tunnel: TUNNEL NAME stmt_expr close_scope_tunnel
" 'tunnel' 'name' <stmt_expr>
" objref_stmt_tunnel->objref_stmt->stmt->rule_alloc->rule->add_cmd->base_cmd->line

" stmt_expr symbol_expr variable
hi link   nft_stmt_objref_stmt_objref_stmt_tunnel_stmt_expr_symbol_expr_variable nftHL_Variable
syn match nft_stmt_objref_stmt_objref_stmt_tunnel_stmt_expr_symbol_expr_variable '\v\$[a-zA-Z][a-zA-Z0-9\-_]{0,63}\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_stmt,
\    nft_Error

" stmt_expr symbol_expr string (quoted)
hi link   nft_stmt_objref_stmt_objref_stmt_tunnel_stmt_expr_symbol_expr_string_quoted nftHL_String
syn match nft_stmt_objref_stmt_objref_stmt_tunnel_stmt_expr_symbol_expr_string_quoted '\v\"[a-zA-Z][a-zA-Z0-9\-_]{0,63}\"\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_stmt,
\    nft_Error
syn match nft_stmt_objref_stmt_objref_stmt_tunnel_stmt_expr_symbol_expr_string_quoted '\v\'[a-zA-Z][a-zA-Z0-9\-_]{0,63}\'\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_stmt,
\    nft_Error

" stmt_expr symbol_expr string (raw)
hi link   nft_stmt_objref_stmt_objref_stmt_tunnel_stmt_expr_symbol_expr_string_raw nftHL_Identifier
syn match nft_stmt_objref_stmt_objref_stmt_tunnel_stmt_expr_symbol_expr_string_raw '\v[a-zA-Z][a-zA-Z0-9\-_]{0,63}\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_stmt,
\    nft_Error

" 'name'->'tunnel'->objref_stmt_tunnel->objref_stmt->stmt->rule_alloc->rule->add_cmd->base_cmd->line
hi link   nft_stmt_objref_stmt_objref_stmt_tunnel_keyword_name nftHL_Keyword
syn match nft_stmt_objref_stmt_objref_stmt_tunnel_keyword_name '\vname\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_stmt_objref_stmt_objref_stmt_tunnel_stmt_expr_symbol_expr_variable,
\    nft_stmt_objref_stmt_objref_stmt_tunnel_stmt_expr_symbol_expr_string_quoted,
\    nft_stmt_objref_stmt_objref_stmt_tunnel_stmt_expr_symbol_expr_string_raw,
\    nft_Error

" 'tunnel'->objref_stmt_tunnel->objref_stmt->stmt->rule_alloc->rule->add_cmd->base_cmd->line
" 'tunnel'->tunnel_expr->primary_stmt_expr->...->stmt_expr
hi link   nft_stmt_keyword_tunnel nftHL_Statement
syn match nft_stmt_keyword_tunnel '\vtunnel\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_expr_keyword_path,
\    nft_tunnel_expr_keyword_id,
\    nft_stmt_objref_stmt_objref_stmt_tunnel_keyword_name,
\    nft_Error
" *********************  END 'objref_stmt_tunnel' ********************


  for s:this_semantic_file in s:stmt_tunnel_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded stmt_tunnel for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define stmt_tunnel.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_stmt_tunnel = v:true
