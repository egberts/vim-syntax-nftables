" Vim syntax file for table_block_set in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-01
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/table_block
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         table_block_set.vim
" Directory:    syntax/nftables/table/table_block/
" Included by:  syntax/nftables/table/table_block.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables table block set semantic element.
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
"  this IS the 'set' found inside the table_block
"  this is NOT the 'set' found inside the chain_block
"

let s:table_block_set_list_filepaths_semantic_early = []
let s:table_block_set_list_filepaths_semantic_later = []

if exists('b:did_nftables_table_block_set')
  call nftables#syntax#log('INFO', 'Skipped table_block_set (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:table_block_set_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading table_block_set syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "

" SLE7 end
" ************* BEGIN table_block 'map' map ***************
"  this is NOT the 'map' found inside the chain_block
"  this IS the 'map' found inside the table_block

hi link   nft_add_cmd_table_block_map_block_separator nftHL_Normal
syn match nft_add_cmd_table_block_map_block_separator /;/ skipwhite contained
\ nextgroup=
\    nft_comment_inline

" base_cmd add_cmd 'table' 'map' map_block typeof_key_expr 'type' typeof_expr primary_expr
hi link   nft_add_cmd_table_block_map_block_typeof_key_expr_typeof_expr_primary_expr nftHL_Identifier
syn match nft_add_cmd_table_block_map_block_typeof_key_expr_typeof_expr_primary_expr skipwhite contained
\  "\v[a-zA-Z][a-zA-Z0-9_\-]{0,63}"
" do not use 'skipwhite' here

" base_cmd_add_cmd 'map' map_spec '{' map_block typeof_key_expr 'type'  <family>
hi link   nft_add_cmd_table_block_map_block_typeof_key_expr_type_data_type_expr nftHL_Keyword
syn match nft_add_cmd_table_block_map_block_typeof_key_expr_type_data_type_expr "\v[a-zA-Z][a-zA-Z0-9_\-]{0,63}" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_typeof_key_expr_type_data_type_expr

" base_cmd_add_cmd 'map' map_spec '{' map_block typeof_key_expr 'type'
hi link   nft_add_cmd_table_block_set_block_typeof_key_expr_keyword_type nftHL_Command
syn match nft_add_cmd_table_block_set_block_typeof_key_expr_keyword_type "\v[\n ]type\ze[ \t]" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_typeof_key_expr_type_data_type_expr

" base_cmd_add_cmd 'map' map_spec '{' map_block typeof_key_expr 'typeof' typeof_expr primary_expr
hi link   nft_add_cmd_table_block_map_block_typeof_key_expr_typeof_expr_primary_expr nftHL_Identifier
syn match nft_add_cmd_table_block_map_block_typeof_key_expr_typeof_expr_primary_expr contained
\  "\v[a-zA-Z][a-zA-Z0-9_\-]{0,63}(\.[a-zA-Z][a-zA-Z0-9]{0,63}){0,23}" contained  " do not use 'skipwhite' here
\ nextgroup=
\    nft_add_cmd_table_block_map_block_typeof_key_expr_typeof_expr_primary_expr_with_dot

" base_cmd_add_cmd 'map' map_spec '{' map_block typeof_key_expr 'typeof' typeof_expr
syn cluster nft_c_add_cmd_table_block_map_block_typeof_key_expr_typeof_expr
\ contains=
\    nft_add_cmd_table_block_map_block_typeof_key_expr_typeof_expr_primary_expr

" base_cmd_add_cmd 'map' map_spec '{' map_block typeof_key_expr 'typeof'
hi link   nft_add_cmd_table_block_set_block_typeof_key_expr_keyword_typeof nftHL_Command
syn match nft_add_cmd_table_block_set_block_typeof_key_expr_keyword_typeof "typeof" skipwhite contained
\ nextgroup=
\    nft_set_block_family_ip6_typeof_key_expr_typeof_expr_primary_expr_payload_expr_icmp6_hdr_expr_keyword_icmpv6,
\    nft_set_block_family_ip_typeof_key_expr_typeof_expr_primary_expr_payload_expr_icmp_hdr_expr_keyword_icmp,
\    nft_set_block_family_ip_typeof_key_expr_typeof_expr_primary_expr_meta_expr_meta_key_unqualified_keyword_oifname,
\    nft_set_block_family_ip_typeof_key_expr_typeof_expr_primary_expr_meta_expr_meta_key_unqualified_keyword_iifname,
\    nft_set_block_typeof_key_expr_typeof_expr_primary_expr_meta_expr_meta_key_qualified_keyword_mark,
\    nft_set_block_typeof_key_expr_typeof_expr_primary_expr_meta_expr_keyword_meta,
\    nft_set_block_family_netdev_typeof_key_expr_typeof_expr_primary_expr_payload_expr_eth_hdr_expr_keyword_eth,
\    nft_set_block_family_ip6_typeof_key_expr_typeof_expr_primary_expr_payload_expr_ip6_hdr_expr_keyword_ip6,
\    nft_set_block_family_inet_typeof_key_expr_typeof_expr_primary_expr_payload_expr_tcp_hdr_expr_keyword_tcp,
\    nft_set_block_family_ip_typeof_key_expr_typeof_expr_primary_expr_payload_expr_udp_hdr_expr_keyword_udp,
\    nft_set_block_typeof_key_expr_typeof_expr_primary_expr_ct_expr_keyword_ct,
\    nft_set_block_family_ip_typeof_key_expr_typeof_expr_primary_expr_payload_expr_ip_hdr_expr_keyword_ip

" base_cmd_add_cmd 'map' map_spec '{' map_block typeof_key_expr
syn cluster nft_c_add_cmd_table_block_map_block_typeof_key_expr
\ contains=
\    nft_add_cmd_table_block_set_block_typeof_key_expr_keyword_typeof,
\    nft_add_cmd_table_block_set_block_typeof_key_expr_keyword_type

" base_cmd add_cmd 'map' map_spec '{' map_block 'flags' map_flag_list map_flag ','
hi link   nft_add_cmd_table_block_map_block_set_flag_list_comma nftHL_Operator
syn match nft_add_cmd_table_block_map_block_set_flag_list_comma /,/ skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_set_flag_list_item,
\    nft_Error
" base_cmd add_cmd 'map' map_spec '{' map_block 'flags' map_flag_list map_flag
hi link   nft_add_cmd_table_block_map_block_set_flag_list_item nftHL_Define
syn match nft_add_cmd_table_block_map_block_set_flag_list_item '\v(auto\-merge|constant|interval|timeout|dynamic)' skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_set_flag_list_comma,
\    nft_add_cmd_table_block_map_block_separator


" base_cmd add_cmd 'map' map_spec '{' map_block 'flags' map_flag_list
syn cluster nft_c_add_cmd_table_block_map_block_set_flag_list
\ contains=
\    nft_add_cmd_table_block_map_block_set_flag_list_item,
\    nft_Error

" base_cmd add_cmd 'map' map_spec '{' map_block 'flags'
hi link   nft_add_cmd_table_block_map_block_keyword_flags nftHL_Command
syn match nft_add_cmd_table_block_map_block_keyword_flags "flags" skipwhite contained
\ nextgroup=
\    @nft_c_add_cmd_table_block_map_block_set_flag_list,
\    nft_Error


" base_cmd add_cmd 'map' map_spec '{' map_block 'timeout'/'gc-interval' time_spec
hi link   nft_add_cmd_table_block_map_block_time_spec nftHL_Number
syn match nft_add_cmd_table_block_map_block_time_spec "\v[a-zA-Z0-9\\\/_\.\:]{1,31}" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_separator

" base_cmd add_cmd 'map' map_spec '{' map_block 'timeout'
hi link   nft_add_cmd_table_block_map_block_keyword_timeout nftHL_Command
syn match nft_add_cmd_table_block_map_block_keyword_timeout "timeout" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_time_spec

" base_cmd add_cmd 'map' map_spec '{' map_block 'gc-interval'
hi link   nft_add_cmd_table_block_map_block_keyword_gc_interval nftHL_Command
syn match nft_add_cmd_table_block_map_block_keyword_gc_interval "\vgc\-interval" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_time_spec

" unused nft_add_cmd_keyword_map_map_spec_map_block_elements_map_block_semicolon
hi link   nft_add_cmd_table_block_map_block_map_block_expr_map_expr_comma nftHL_Operator
syn match nft_add_cmd_table_block_map_block_map_block_expr_map_expr_comma /,/ skipwhite contained

hi link    nft_add_cmd_table_block_map_block_map_block_expr_map_expr nftHL_BlockDelimitersSet
syn region nft_add_cmd_table_block_map_block_map_block_expr_map_expr start="{" end="}" skipnl skipempty skipwhite contained
\ contains=
\    nft_add_cmd_table_block_map_block_map_block_expr_map_expr_comma,
\    nft_map_expr

hi link   nft_add_cmd_table_block_map_block_map_block_expr_variable_expr nftHL_Variable
syn match nft_add_cmd_table_block_map_block_map_block_expr_variable_expr "\v\$[a-zA-Z][a-zA-Z0-9_\-]{0,63}" skipwhite contained
\ nextgroup=
\    nft_table_block_stmt_separator,
\    nft_EOS

" base_cmd add_cmd 'map' map_spec '{' map_block 'elements' '='
hi link   nft_add_cmd_table_block_map_block_elements_equal nftHL_Operator
syn match nft_add_cmd_table_block_map_block_elements_equal '\v\=' skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_map_block_expr_variable_expr,
\    nft_map_expr

" base_cmd add_cmd 'map' map_spec '{' map_block 'elements'
hi link   nft_add_cmd_table_block_map_block_keyword_elements nftHL_Command
syn match nft_add_cmd_table_block_map_block_keyword_elements "elements" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_elements_equal

" base_cmd add_cmd 'map' map_spec '{' map_block 'automerge'
hi link   nft_add_cmd_table_block_map_block_automerge nftHL_Command
syn match nft_add_cmd_table_block_map_block_automerge "\vauto\-merge\ze[ \t\n;]" skipwhite contained

" base_cmd add_cmd 'map' map_spec '{' map_block set_mechanism 'size' <interval>
hi link   nft_add_cmd_table_block_map_block_set_mechanism_size_value nftHL_Number
syn match nft_add_cmd_table_block_map_block_set_mechanism_size_value "\v[0-9]{1,32}" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_separator,
\    nft_comment_inline

" base_cmd add_cmd 'map' map_spec '{' map_block set_mechanism 'size'
hi link   nft_add_cmd_table_block_map_block_set_mechanism_size nftHL_Command
syn match nft_add_cmd_table_block_map_block_set_mechanism_size "size" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_set_mechanism_size_value


" base_cmd add_cmd 'map' map_spec '{' map_block set_mechanism 'policy' 'memory'
hi link   nft_add_cmd_table_block_map_block_set_mechanism_policy_memory nftHL_Keyword
syn match nft_add_cmd_table_block_map_block_set_mechanism_policy_memory "memory" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_separator,
\    nft_comment_inline

" base_cmd add_cmd 'map' map_spec '{' map_block set_mechanism 'policy' 'performance'
hi link   nft_add_cmd_table_block_map_block_set_mechanism_policy_performance nftHL_Keyword
syn match nft_add_cmd_table_block_map_block_set_mechanism_policy_performance "performance" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_separator

" base_cmd add_cmd 'map' map_spec '{' map_block set_mechanism 'policy'
hi link   nft_add_cmd_table_block_map_block_set_mechanism_policy nftHL_Command
syn match nft_add_cmd_table_block_map_block_set_mechanism_policy "policy" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_set_mechanism_policy_performance,
\    nft_add_cmd_table_block_map_block_set_mechanism_policy_memory

" base_cmd add_cmd 'map' map_spec '{' map_block set_mechanism
syn cluster nft_c_add_cmd_table_block_set_block_set_mechanism
\ contains=
\    nft_add_cmd_table_block_map_block_set_mechanism_policy,
\    nft_add_cmd_table_block_map_block_set_mechanism_size

" base_cmd add_cmd 'table' table_block 'map' identifier '{' map_block '}'
hi link    nft_add_cmd_table_block_map_block_delimiters nftHL_BlockDelimitersSet
syn region nft_add_cmd_table_block_map_block_delimiters start="{" end="}" skip="\\{" skipwhite contained
\ contains=
\    nft_set_block_keyword_gc_interval,
\    nft_set_block_keyword_automerge,
\    nft_set_block_keyword_elements,
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_set_block_comment_spec_keyword_comment,
\    nft_set_block_stateful_stmt_list_stmt_stateful_stmt_counter_stmt_keyword_counter,
\    nft_common_block_keyword_include,
\    nft_set_block_keyword_timeout,
\    nft_common_block_keyword_define,
\    nft_set_block_set_mechanism_keyword_policy,
\    nft_add_cmd_table_block_set_block_typeof_key_expr_keyword_typeof,
\    nft_set_block_stateful_stmt_list_stmt_stateful_stmt_limit_stmt_keyword_limit,
\    nft_set_block_stateful_stmt_list_stmt_stateful_stmt_quota_stmt_keyword_quota,
\    nft_set_block_keyword_flags,
\    nft_set_block_set_mechanism_keyword_size,
\    nft_add_cmd_table_block_set_block_typeof_key_expr_keyword_type,
\    nft_set_block_stateful_stmt_list_stmt_stateful_stmt_connlimit_stmt_keyword_ct,
\    nft_comment_inline
\ nextgroup=
\    nft_comment_inline,
\    nft_table_block_stmt_separator

" base_cmd add_cmd 'table' table_block 'map' identifier
hi link   nft_add_cmd_table_block_keyword_map_identifier nftHL_Identifier
syn match nft_add_cmd_table_block_keyword_map_identifier "\v[a-zA-Z][a-zA-Z0-9_\-]{0,63}" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_map_block_delimiters

" base_cmd add_cmd 'table' table_block 'map'
hi link   nft_add_cmd_table_block_keyword_map nftHL_Command
syn match nft_add_cmd_table_block_keyword_map "map" skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_keyword_map_identifier,
" ************* END table_block 'map' map_block ***************


  for s:this_semantic_file in s:table_block_set_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded table_block_set for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define table_block_set.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_table_block_set = v:true
