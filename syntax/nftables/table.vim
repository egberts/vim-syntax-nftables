" Vim syntax file for table in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-09-27
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         table.vim
" Directory:    syntax/nftables/
" Included by:  syntax/nftables.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables table semantic element.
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

let s:list_filepaths_semantic_early = [
\    'table/chain.vim',
\    'table/table_block.vim'
\ ]
let s:list_filepaths_semantic_later = []

if exists('b:did_nftables_table')
  call nftables#syntax#log('INFO', 'Skipped table (already loaded for buffer: ' . bufname('%') . ')')
  finish
endif

" save the filespec of this script into a stack for logging purpose
let s:filepath_this_script = resolve(expand('<sfile>:p'))
call nftables#syntax#push(s:filepath_this_script)
" now we can use nftables#syntax#log()

call nftables#syntax#log('OK', 'Begin.')

" BEGIN OF 'syntax' statements

try
  " Load companion syntax files to extend the LL(1) syntax tree.
  call nftables#syntax#log('OK', 'List of semantic files: ' . string(s:list_filepaths_semantic_early))
  for s:this_semantic_file in s:list_filepaths_semantic_early
    try
      call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
      call nftables#syntax#load(s:this_semantic_file)
      call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
    catch
      call nftables#syntax#log('ERROR', 'Error loading: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
    endtry
  endfor
catch
  call nftables#syntax#log('ERROR', 'Failed to define table.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry

call nftables#syntax#log('INFO', 'Loaded table for buffer: ' . bufname('%'))



" base_cmd add_cmd 'table' table_spec family_spec identifier
hi link   nft_table_spec_identifier nftHL_Identifier
syn match nft_table_spec_identifier '\v[a-zA-Z][A-Za-z0-9_\-]{0,63}' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_table_table_block_delimiters,
\    nft_comment_inline,
\    nft_EOS,
\    nft_line_nonidentifier_error,
\    nft_line_separator

" base_cmd add_cmd 'table' table_spec family_spec family_spec_explicit
hi link   nft_table_spec_family_spec_valid nftHL_Family
syn match nft_table_spec_family_spec_valid '\v(bridge|netdev|inet|ip6|arp|ip)' skipwhite skipnl skipempty contained
\ nextgroup=
\    nft_table_spec_identifier,
\    nft_UnexpectedVariableName,
\    nft_UnexpectedAtSymbol,
\    nft_UnexpectedCurlyBrace,
\    nft_UnexpectedSemicolon,
\    nft_UnexpectedHash,
\    nft_UnexpectedEOS,
\    nft_Error

" base_cmd add_cmd 'table' table_spec family_spec identifier
hi link   nft_table_spec_variable_expr nftHL_Variable
syn match nft_table_spec_variable_expr "\v\$[a-zA-Z][A-Za-z0-9_\-]{0,63}" skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_table_table_block_delimiters,
\    nft_comment_inline,
\    nft_EOS,
\    nft_line_separator,
\    nft_line_nonidentifier_error,

" base_cmd add_cmd 'add' 'table' table_spec family_spec identifier
hi link   nft_add_table_spec_identifier nftHL_Identifier
syn match nft_add_table_spec_identifier '\v[a-zA-Z][A-Za-z0-9_\-]{0,63}\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    nft_comment_inline,
\    nft_line_separator,
\    nft_EOS,
\    nft_line_nonidentifier_error,

" base_cmd add_cmd 'add' 'table' table_spec family_spec family_spec_explicit
hi link   nft_add_table_spec_family_spec_valid nftHL_Family
syn match nft_add_table_spec_family_spec_valid '\v(bridge|netdev|inet|arp|ip6|ip)' skipwhite skipnl skipempty contained
\ nextgroup=
\    nft_add_table_spec_identifier,
\    nft_UnexpectedSemicolon,
\    nft_UnexpectedEOS,
\    nft_Error

" IMPERATIVE: nft> add table <table_id>
" 'table'->add_cmd->'add'->base_cmd->line
hi link   nft_base_cmd_add_cmd_keyword_table_imperative nftHL_Command
syn match nft_base_cmd_add_cmd_keyword_table_imperative '\vtable\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_add_table_spec_family_spec_valid,
\    nft_add_table_spec_identifier,
\    nft_comment_inline,
\    nft_line_nonidentifier_error

" DECLARATIVE: nft> table <table_id> ;
" 'table'->add_cmd->base_cmd->line
hi link   nft_base_cmd_keyword_table_declarative nftHL_Command
syn match nft_base_cmd_keyword_table_declarative '\vtable\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_table_spec_family_spec_valid,
\    nft_table_spec_variable_expr,
\    nft_table_spec_identifier,
\    nft_line_nonvariable_error,
\    nft_UnexpectedNonIdentifier,
\    nft_UnexpectedQuote,
\    nft_UnexpectedAtSymbol,
\    nft_UnexpectedCurlyBrace,
\    nft_UnexpectedVariableName,
\    nft_UnexpectedSemicolon,
\    nft_UnexpectedEOS,
\    nft_Error


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_table = v:true
