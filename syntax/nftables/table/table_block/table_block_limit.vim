" Vim syntax file for table_block_limit in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-01
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/table_block
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         table_block_limit.vim
" Directory:    syntax/nftables/table/table_block/
" Included by:  syntax/nftables/table/table_block.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables table block limit semantic element.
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

let s:table_block_limit_list_filepaths_semantic_early = []
let s:table_block_limit_list_filepaths_semantic_later = []

if exists('b:did_nftables_table_block_limit')
  call nftables#syntax#log('INFO', 'Skipped table_block_limit (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:table_block_limit_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading table_block_limit syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "
" *********************  BEGIN 'limit' ***********************


hi link   nft_comment_spec_string_content nftHL_String
syn match nft_comment_spec_string_content '\v\S{1,64}' skipwhite contained


hi link    nft_comment_spec_string_quoted_double nftHL_Comment
syn region nft_comment_spec_string_quoted_double start='\"' end='\"' skip='\\\"' keepend oneline skipwhite contained
\ contains=
\   nft_comment_spec_string_content,
\   nft_Error

" base_cmd add_cmd 'set' set_spec '{' set_block 'comment'
" used only at top-level, never inside 'blocks'
hi link   nft_comment_spec_keyword_comment nftHL_Statement
syn match nft_comment_spec_keyword_comment '\vcomment' skipwhite contained
\ nextgroup=
\   nft_comment_spec_string_quoted_double,
\   nft_Error

" limit_burst_bytes
" 'limit' [ 'over'|'until' ] <NUM> '/' ('second'|'minute'|'hour'|'day'|'week') 'burst' <NUM> ('bytes'|'string')
" 'bytes'->limit_burst_bytes->limit_confi->'limit'->'{'->table_block->'table'->
hi link   nft_add_cmd_table_block_limit_config_limit_burst_pkts_limit_pkts_keyword_pkts nftHL_Unit
syn match nft_add_cmd_table_block_limit_config_limit_burst_pkts_limit_pkts_keyword_pkts "\vpackets" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_block_separator,
\    nft_Error

" 'limit' [ 'over'|'until' ] <NUM> '/' ('second'|'minute'|'hour'|'day'|'week') 'burst' <NUM>
" num->limit_burst_pkts->limit_config->'limit'->'{'->table_block->'table'->(add_cmd|create_cmd|limit_block)
hi link   nft_add_cmd_table_block_limit_config_limit_burst_pkts_limit_pkts_num nftHL_Integer
syn match nft_add_cmd_table_block_limit_config_limit_burst_pkts_limit_pkts_num "\v[0-9]{1,20}\ze[ \t]" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_config_limit_burst_pkts_limit_pkts_keyword_pkts,
\    nft_UnexpectedEOS,
\    nft_Error

" 'limit' [ 'over'|'until' ] <NUM> '/' ('second'|'minute'|'hour'|'day'|'week') 'burst'
" 'burst'->limit_burst_pkts->limit_config->'limit'->'{'->table_block->'table'->(add_cmd|create_cmd|limit_block)
hi link   nft_add_cmd_table_block_limit_config_limit_burst_pkts_keyword_burst nftHL_Substatement
syn match nft_add_cmd_table_block_limit_config_limit_burst_pkts_keyword_burst "\vburst\ze[ \t]" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_config_limit_burst_pkts_limit_pkts_num,
\    nft_Error


hi link   nft_add_cmd_table_block_limit_config_limit_rate_pkts_time_unit nftHL_Unit
syn match nft_add_cmd_table_block_limit_config_limit_rate_pkts_time_unit "\v(second|minute|hour|day|week)[s]?" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_config_limit_burst_pkts_keyword_burst,
\    nft_add_cmd_table_block_limit_block_separator,
\    nft_Error

" limit_rate_bytes
" 'rate' [ 'over'|'until' ] <NUM> 'bytes' '/'
" '/'->limit_rate_bytes->limit_config->'limit'->'{'->table_block->'table'->(add_cmd|create_cmd|limit_block)
hi link   nft_add_cmd_table_block_limit_config_limit_rate_pkts_expression_slash nftHL_Expression
syn match nft_add_cmd_table_block_limit_config_limit_rate_pkts_expression_slash "/" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_config_limit_rate_pkts_time_unit,
\    nft_UnexpectedEOS,
\    nft_Error

" limit_burst_bytes
" 'limit' [ 'over'|'until' ] <NUM> '/' ('second'|'minute'|'hour'|'day'|'week') 'burst' <NUM> ('bytes'|'string')
" 'bytes'->limit_burst_bytes->limit_config->'limit'->'{'->table_block->'table'->
hi link   nft_limit_config_limit_burst_bytes_limit_bytes_keyword_bytes nftHL_Unit
syn match nft_limit_config_limit_burst_bytes_limit_bytes_keyword_bytes "\v(pbyte|gbyte|mbyte|kbyte|byte)s" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_block_separator,
\    nft_Error

" 'limit' [ 'over'|'until' ] <NUM> '/' ('second'|'minute'|'hour'|'day'|'week') 'burst' <NUM>
" num->limit_burst_bytes->limit_config->'limit'->'{'->table_block->'table'->(add_cmd|create_cmd|limit_block)
hi link   nft_limit_config_limit_burst_bytes_limit_bytes_num nftHL_Integer
syn match nft_limit_config_limit_burst_bytes_limit_bytes_num "\v[0-9]{1,10}\ze[ \t]" skipwhite contained
\ nextgroup=
\    nft_limit_config_limit_burst_bytes_limit_bytes_keyword_bytes,
\    nft_Error

" 'limit' [ 'over'|'until' ] <NUM> '/' ('second'|'minute'|'hour'|'day'|'week') 'burst'
" 'burst'->limit_burst_bytes->limit_config->'limit'->'{'->table_block->'table'->(add_cmd|create_cmd|limit_block)
hi link   nft_limit_config_limit_burst_bytes_keyword_burst nftHL_Substatement
syn match nft_limit_config_limit_burst_bytes_keyword_burst "\vburst\ze[ \t]" skipwhite contained
\ nextgroup=
\    nft_limit_config_limit_burst_bytes_limit_bytes_num,
\    nft_Error

hi link   nft_add_cmd_table_block_limit_config_limit_rate_bytes_time_unit nftHL_Unit
syn match nft_add_cmd_table_block_limit_config_limit_rate_bytes_time_unit "\v(second|minute|hour|day|week)[s]?" skipwhite contained
\ nextgroup=
\    nft_limit_config_limit_burst_bytes_keyword_burst,
\    nft_add_cmd_table_block_limit_block_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_add_cmd_table_block_limit_config_limit_rate_bytes_expression_slash nftHL_Expression
syn match nft_add_cmd_table_block_limit_config_limit_rate_bytes_expression_slash "/" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_config_limit_rate_bytes_time_unit

" 'limit' 'rate' [ 'over'|'until' ] <NUM> 'string'
" 'string'->limit_rate_bytes->limit_config->'limit'->'{'->table_block->'table'->(add_cmd|create_cmd|limit_block)
hi link   nft_add_cmd_table_block_limit_config_limit_rate_bytes_keyword_string nftHL_Unit
syn match nft_add_cmd_table_block_limit_config_limit_rate_bytes_keyword_string "\v(kbyte|mbyte|gbyte|pbyte|byte)s" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_config_limit_rate_bytes_expression_slash,
\    nft_EOS

" 'limit' 'rate' [ 'over'|'until' ] <NUM>
" <num>->*->limit_config->'limit'->'{'->table_block->'table'->(add_cmd|create_cmd|limit_block)
hi link   nft_add_cmd_table_block_limit_config_limit_rate_pktsbytes_num nftHL_Integer
syn match nft_add_cmd_table_block_limit_config_limit_rate_pktsbytes_num "\v[0-9]{1,10}\ze[ \t\/]" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_config_limit_rate_bytes_keyword_string,
\    nft_add_cmd_table_block_limit_config_limit_rate_pkts_expression_slash,,
\    nft_UnexpectedEOS,
\    nft_Error

" 'rate' [ 'over'|'until' ]
" limit_mode->limit_config->'limit'->'{'->table_block->'table'->(add_cmd|create_cmd|limit_block)
hi link   nft_add_cmd_table_block_limit_config_limit_mode nftHL_Keyword
syn match nft_add_cmd_table_block_limit_config_limit_mode "\v(over|until)\ze[ \t]" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_config_limit_rate_pktsbytes_num,
\    nft_Error

hi link   nft_add_cmd_table_block_limit_block_keyword_rate nftHL_Statement
syn match nft_add_cmd_table_block_limit_block_keyword_rate "\vrate\ze[ \t]" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_config_limit_mode,
\    nft_add_cmd_table_block_limit_config_limit_rate_pktsbytes_num,
\    nft_Error

" base_cmd add_cmd 'table' '{' 'limit' <limit_id> '{'
hi link    nft_add_cmd_table_block_limit_block_delimiters nftHL_Identifier
syn region nft_add_cmd_table_block_limit_block_delimiters start=+{+ end=+}+ skipwhite contained
\ contains=
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_comment_spec_keyword_comment,
\    nft_common_block_keyword_include,
\    nft_common_block_keyword_define,
\    nft_common_block_keyword_error,
\    nft_add_cmd_table_block_limit_block_keyword_rate,
\    nft_comment_inline,
\    nft_add_cmd_table_block_limit_block_separator,
\    nft_Error

" base_cmd add_cmd 'table' '{' 'limit' <limit_id>
hi link   nft_add_cmd_table_block_keyword_limit_obj_spec_identifier nftHL_Identifier
syn match nft_add_cmd_table_block_keyword_limit_obj_spec_identifier "\v[A-Za-z][A-Za-z0-9_\-]{0,63}" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_limit_block_delimiters,
\    nft_Error

" base_cmd 'add' add_cmd 'table' '{' 'limit'
hi link   nft_add_cmd_table_block_keyword_limit nftHL_Statement
syn match nft_add_cmd_table_block_keyword_limit "\vlimit\ze[ \t]" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_keyword_limit_obj_spec_identifier,
\    nft_Error
" ***********  END 'limit' ***********************


  for s:this_semantic_file in s:table_block_limit_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded table_block_limit for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define table_block_limit.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_table_block_limit = v:true

