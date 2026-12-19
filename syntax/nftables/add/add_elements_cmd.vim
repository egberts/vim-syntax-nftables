" Vim syntax file for add_elements_cmd in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-01
" Last Change:  2026-06-03
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/add
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         add_elements_cmd.vim
" Directory:    syntax/nftables/add/
" Included by:  syntax/nftables/add_cmd.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables add elements command semantic element.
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

let s:add_elements_cmd_list_filepaths_semantic_early = []
let s:add_elements_cmd_list_filepaths_semantic_later = []

if exists('b:did_nftables_add_elements_cmd')
  call nftables#syntax#log('INFO', 'Skipped add_elements_cmd (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:add_elements_cmd_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading add_elements_cmd syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "



" **************** START add_elements_cmd ***************
" base_cmd add_cmd 'elements' set_block_expr '{' comment_spec 'comment' QUOTED_STRING
hi link    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_comment_spec nftHL_Comment
syn region nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_comment_spec start='"' end='"' skip='\\\"' oneline skipwhite contained
\ nextgroup=
\    nft_String,
\    nft_Error

" base_cmd add_cmd 'elements' set_block_expr '{' A : B comment_spec '}'
hi link   nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_comment_spec nftHL_Comment
syn match nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_comment_spec '\vcomment\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_comment_spec

hi link   nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_verdict_expr_chain_expr_identifier nftHL_Identifier
syn match nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_verdict_expr_chain_expr_identifier '\v[a-zA-Z][a-zA-Z0-9_\-]{0,63}\ze[ \t,\}\n]' skipwhite contained

hi link   nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_verdict_expr_chain_expr_variable_expr nftHL_Variable
syn match nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_verdict_expr_chain_expr_variable_expr '\v\$[a-zA-Z][a-zA-Z0-9_\-]{0,63}\ze[ \t,\}\n]' skipwhite contained

hi link   nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_continue nftHL_Keyword
syn match nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_continue '\vcontinue\ze[ \t,\}]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_comment_spec

hi link   nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_return nftHL_Keyword
syn match nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_return '\vreturn\ze[ \t,\}]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_comment_spec

hi link   nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_accept nftHL_Keyword
syn match nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_accept '\vaccept\ze[ \t,;\}]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_comment_spec

hi link   nft_add_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_drop nftHL_Keyword
syn match nft_add_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_drop '\vdrop\ze[ \t,;\}]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_comment_spec

hi link   nft_add_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_jump nftHL_Keyword
syn match nft_add_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_jump '\vjump\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_verdict_expr_chain_expr_variable_expr,
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_verdict_expr_chain_expr_identifier

" set_rhs_expr is only used by set_list_member_expr
hi link   nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_goto nftHL_Keyword
syn match nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_goto '\vgoto\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_verdict_expr_chain_expr_variable_expr,
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_verdict_expr_chain_expr_identifier
" no chain_stmt block for 'set_rhs_expr'

hi link   nft_add_cmd_keyword_elements_set_block_expr_set_expr_colon_separator nftHL_elements
syn match nft_add_cmd_keyword_elements_set_block_expr_set_expr_colon_separator /:/ skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_continue,
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_return,
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_accept,
\    nft_add_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_drop,
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_goto,
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_rhs_expr_verdict_expr_keyword_jump,


hi link   nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_time_spec nftHL_String
syn match nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_time_spec '\v[0-9]{1,5}(d|h|m|s|ms|us|ns){1,7}\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_colon_separator

hi link   nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option nftHL_Keyword
syn match nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option '\v(timeout|expires)' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option_time_spec,

hi link   nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_unquoted_identifier_IP nftHL_String
syn match nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_unquoted_identifier_IP '\v[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_set_elem_expr_option,
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_colon_separator

hi link    nft_add_cmd_keyword_elements_set_block_expr_set_spec_block nftHL_BlockDelimitersSet
syn region nft_add_cmd_keyword_elements_set_block_expr_set_spec_block start=+{+ end=+}+ skipwhite contained
\ contains=
\    nft_add_cmd_keyword_elements_set_block_expr_set_expr_set_elem_expr_unquoted_identifier_IP,
\    nft_Error
\ nextgroup=
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_add_cmd_keyword_elements_set_block_expr_variable_expr_variable nftHL_Variable
syn match nft_add_cmd_keyword_elements_set_block_expr_variable_expr_variable '\v\$[a-zA-Z][a-zA-Z0-9_\-]{0,63}\ze[ \t;]' skipwhite contained
\ contains=
\    nft_line_stmt_separator

hi link   nft_add_cmd_keyword_elements_set_spec_set_spec_identifier nftHL_Table
syn match nft_add_cmd_keyword_elements_set_spec_set_spec_identifier '\v[a-zA-Z][a-zA-Z0-9_\-]{0,63}' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_block_expr_variable_expr_variable,
\    nft_add_cmd_keyword_elements_set_block_expr_set_spec_block,
\    nft_Error

hi link   nft_add_cmd_keyword_elements_set_spec_table_spec_identifier_string_table nftHL_Table
syn match nft_add_cmd_keyword_elements_set_spec_table_spec_identifier_string_table '\v[a-zA-Z][a-zA-Z0-9_\-]{0,63}\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_spec_set_spec_identifier,
\    nft_Error

hi link   nft_add_cmd_keyword_elements_set_spec_table_spec_family_spec nftHL_Family
syn match nft_add_cmd_keyword_elements_set_spec_table_spec_family_spec '\v(bridge|netdev|inet|arp|ip6|ip)\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_spec_table_spec_identifier_string_table,
\    nft_UnexpectedSemicolon,
\    nft_UnexpectedEOS,
\    nft_Error

hi link nft_base_cmd_add_cmd_keyword_elements nftHL_Command
syn match nft_base_cmd_add_cmd_keyword_elements '\velements\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_keyword_elements_set_spec_table_spec_family_spec,
\    nft_add_cmd_keyword_elements_set_spec_table_spec_identifier_string_table,
\    nft_Error
" **************** END add_elements_cmd ***************

  for s:this_semantic_file in s:add_elements_cmd_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded add_elements_cmd for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define add_elements_cmd.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_add_elements_cmd = v:true
