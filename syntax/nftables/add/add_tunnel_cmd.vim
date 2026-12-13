" Vim syntax file for add_tunnel_cmd in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2026-12-11
" Last Change:  2026-12-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/add
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         add_tunnel_cmd.vim
" Directory:    syntax/nftables/add/
" Included by:  syntax/nftables/add_cmd.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables add tunnel command semantic element.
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

let s:add_tunnel_cmd_list_filepaths_semantic_early = []
let s:add_tunnel_cmd_list_filepaths_semantic_later = []

if exists('b:did_nftables_add_tunnel_cmd')
  call nftables#syntax#log('INFO', 'Skipped add_tunnel_cmd (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:add_tunnel_cmd_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading add_tunnel_cmd syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "


" ************************* BEGIN tunnel_cmd *************************
" These commonly-named groups are shared by 'add tunnel', 'create tunnel',
" declarative 'tunnel' in table_block, and the tunnel object reference.

" tunnel_block/tunnel_config statement separator
hi link   nft_tunnel_config_stmt_separator nftHL_Separator
syn match nft_tunnel_config_stmt_separator /;/ skipwhite contained

" curly-brace lookahead for closing tunnel/erspan/vxlan/geneve block
hi link   nft_tunnel_config_curly_brace_ahead nftHL_Separator
syn match nft_tunnel_config_curly_brace_ahead '\v\ze\}' skipwhite contained

" tunnel_config 'id' <NUM>
hi link   nft_tunnel_config_keyword_id_num nftHL_Integer
syn match nft_tunnel_config_keyword_id_num '\v(0[xX][0-9a-fA-F]{1,8})|([0-9]{1,10})\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_keyword_id nftHL_Statement
syn match nft_tunnel_config_keyword_id '\vid\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_keyword_id_num,
\    nft_Error

" tunnel_config 'ip' 'saddr'/'daddr' symbol_expr
hi link   nft_tunnel_config_ip_symbol_expr_variable nftHL_Variable
syn match nft_tunnel_config_ip_symbol_expr_variable '\v\$[a-zA-Z][a-zA-Z0-9\-_]{0,63}\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_ip_symbol_expr_set_ref nftHL_AtSetname
syn match nft_tunnel_config_ip_symbol_expr_set_ref '\v\@[a-zA-Z][a-zA-Z0-9\-_]{0,63}\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_ip_symbol_expr_value nftHL_String
syn match nft_tunnel_config_ip_symbol_expr_value '\v([0-9A-Fa-f:.]{2,45}(/[0-9]{1,3})?|[a-zA-Z][a-zA-Z0-9\-_]{0,63})\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_ip_keyword_daddr nftHL_Keyword
syn match nft_tunnel_config_ip_keyword_daddr '\vdaddr\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_ip_symbol_expr_variable,
\    nft_tunnel_config_ip_symbol_expr_set_ref,
\    nft_tunnel_config_ip_symbol_expr_value,
\    nft_Error

hi link   nft_tunnel_config_ip_keyword_saddr nftHL_Keyword
syn match nft_tunnel_config_ip_keyword_saddr '\vsaddr\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_ip_symbol_expr_variable,
\    nft_tunnel_config_ip_symbol_expr_set_ref,
\    nft_tunnel_config_ip_symbol_expr_value,
\    nft_Error

hi link   nft_tunnel_config_keyword_ip nftHL_Statement
syn match nft_tunnel_config_keyword_ip '\vip\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_ip_keyword_saddr,
\    nft_tunnel_config_ip_keyword_daddr,
\    nft_Error

" tunnel_config 'ip6' 'saddr'/'daddr' symbol_expr
hi link   nft_tunnel_config_ip6_symbol_expr_variable nftHL_Variable
syn match nft_tunnel_config_ip6_symbol_expr_variable '\v\$[a-zA-Z][a-zA-Z0-9\-_]{0,63}\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_ip6_symbol_expr_set_ref nftHL_AtSetname
syn match nft_tunnel_config_ip6_symbol_expr_set_ref '\v\@[a-zA-Z][a-zA-Z0-9\-_]{0,63}\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_ip6_symbol_expr_value nftHL_String
syn match nft_tunnel_config_ip6_symbol_expr_value '\v([0-9A-Fa-f:.]{2,45}(/[0-9]{1,3})?|[a-zA-Z][a-zA-Z0-9\-_]{0,63})\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_ip6_keyword_daddr nftHL_Keyword
syn match nft_tunnel_config_ip6_keyword_daddr '\vdaddr\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_ip6_symbol_expr_variable,
\    nft_tunnel_config_ip6_symbol_expr_set_ref,
\    nft_tunnel_config_ip6_symbol_expr_value,
\    nft_Error

hi link   nft_tunnel_config_ip6_keyword_saddr nftHL_Keyword
syn match nft_tunnel_config_ip6_keyword_saddr '\vsaddr\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_ip6_symbol_expr_variable,
\    nft_tunnel_config_ip6_symbol_expr_set_ref,
\    nft_tunnel_config_ip6_symbol_expr_value,
\    nft_Error

hi link   nft_tunnel_config_keyword_ip6 nftHL_Statement
syn match nft_tunnel_config_keyword_ip6 '\vip6\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_ip6_keyword_saddr,
\    nft_tunnel_config_ip6_keyword_daddr,
\    nft_Error

" tunnel_config 'sport'/'dport'/'ttl'/'tos' <NUM>
hi link   nft_tunnel_config_num nftHL_Integer
syn match nft_tunnel_config_num '\v(0[xX][0-9a-fA-F]{1,8})|([0-9]{1,10})\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_keyword_tos nftHL_Statement
syn match nft_tunnel_config_keyword_tos '\vtos\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_num,
\    nft_Error

hi link   nft_tunnel_config_keyword_ttl nftHL_Statement
syn match nft_tunnel_config_keyword_ttl '\vttl\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_num,
\    nft_Error

hi link   nft_tunnel_config_keyword_dport nftHL_Statement
syn match nft_tunnel_config_keyword_dport '\vdport\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_num,
\    nft_Error

hi link   nft_tunnel_config_keyword_sport nftHL_Statement
syn match nft_tunnel_config_keyword_sport '\vsport\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_num,
\    nft_Error

" ************************* BEGIN erspan_config **********************
hi link   nft_tunnel_config_erspan_keyword_id_num nftHL_Integer
syn match nft_tunnel_config_erspan_keyword_id_num '\v(0[xX][0-9a-fA-F]{1,8})|([0-9]{1,10})\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_erspan_keyword_id nftHL_Statement
syn match nft_tunnel_config_erspan_keyword_id '\vid\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_erspan_keyword_id_num,
\    nft_Error

hi link   nft_tunnel_config_erspan_keyword_egress nftHL_Keyword
syn match nft_tunnel_config_erspan_keyword_egress '\vegress\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_erspan_keyword_ingress nftHL_Keyword
syn match nft_tunnel_config_erspan_keyword_ingress '\vingress\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_erspan_keyword_direction nftHL_Statement
syn match nft_tunnel_config_erspan_keyword_direction '\vdirection\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_erspan_keyword_ingress,
\    nft_tunnel_config_erspan_keyword_egress,
\    nft_Error

hi link   nft_tunnel_config_erspan_keyword_index_num nftHL_Integer
syn match nft_tunnel_config_erspan_keyword_index_num '\v(0[xX][0-9a-fA-F]{1,8})|([0-9]{1,10})\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_erspan_keyword_index nftHL_Statement
syn match nft_tunnel_config_erspan_keyword_index '\vindex\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_erspan_keyword_index_num,
\    nft_Error

hi link   nft_tunnel_config_erspan_keyword_hdrversion_num nftHL_Integer
syn match nft_tunnel_config_erspan_keyword_hdrversion_num '\v(0[xX][0-9a-fA-F]{1,8})|([0-9]{1,10})\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_erspan_keyword_hdrversion nftHL_Statement
syn match nft_tunnel_config_erspan_keyword_hdrversion '\vversion\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_erspan_keyword_hdrversion_num,
\    nft_Error

hi link    nft_tunnel_config_erspan_block_delimiters nftHL_BlockDelimiters
syn region nft_tunnel_config_erspan_block_delimiters start=+{+ end=+}+ skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error
\ contains=
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_common_block_keyword_include,
\    nft_common_block_keyword_define,
\    nft_common_block_keyword_error,
\    nft_tunnel_config_erspan_keyword_hdrversion,
\    nft_tunnel_config_erspan_keyword_direction,
\    nft_tunnel_config_erspan_keyword_index,
\    nft_tunnel_config_erspan_keyword_id,
\    nft_comment_inline,
\    nft_tunnel_config_stmt_separator,
\    nft_Error

hi link   nft_tunnel_config_keyword_erspan nftHL_Statement
syn match nft_tunnel_config_keyword_erspan '\verspan\ze[ \t]*\{' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_erspan_block_delimiters,
\    nft_Error
" ************************* END erspan_config ************************

" ************************* BEGIN vxlan_config ***********************
hi link   nft_tunnel_config_vxlan_keyword_gbp_num nftHL_Integer
syn match nft_tunnel_config_vxlan_keyword_gbp_num '\v(0[xX][0-9a-fA-F]{1,8})|([0-9]{1,10})\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_vxlan_keyword_gbp nftHL_Statement
syn match nft_tunnel_config_vxlan_keyword_gbp '\vgbp\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_vxlan_keyword_gbp_num,
\    nft_Error

hi link    nft_tunnel_config_vxlan_block_delimiters nftHL_BlockDelimiters
syn region nft_tunnel_config_vxlan_block_delimiters start=+{+ end=+}+ skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error
\ contains=
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_common_block_keyword_include,
\    nft_common_block_keyword_define,
\    nft_common_block_keyword_error,
\    nft_tunnel_config_vxlan_keyword_gbp,
\    nft_comment_inline,
\    nft_tunnel_config_stmt_separator,
\    nft_Error

hi link   nft_tunnel_config_keyword_vxlan nftHL_Statement
syn match nft_tunnel_config_keyword_vxlan '\vvxlan\ze[ \t]*\{' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_vxlan_block_delimiters,
\    nft_Error
" ************************* END vxlan_config *************************

" ************************* BEGIN geneve_config **********************
hi link   nft_tunnel_config_geneve_data_string_quoted_double nftHL_String
syn region nft_tunnel_config_geneve_data_string_quoted_double start=+"+ end=+"+ keepend oneline contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_geneve_data_string_quoted_single nftHL_String
syn region nft_tunnel_config_geneve_data_string_quoted_single start=+'+ end=+'+ keepend oneline contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_geneve_data_string_unquoted nftHL_String
syn match nft_tunnel_config_geneve_data_string_unquoted '\v[0-9A-Fa-f:.]{1,64}\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error

hi link   nft_tunnel_config_geneve_keyword_data nftHL_Statement
syn match nft_tunnel_config_geneve_keyword_data '\vdata\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_geneve_data_string_quoted_double,
\    nft_tunnel_config_geneve_data_string_quoted_single,
\    nft_tunnel_config_geneve_data_string_unquoted,
\    nft_Error

hi link   nft_tunnel_config_geneve_keyword_opttype_num nftHL_Integer
syn match nft_tunnel_config_geneve_keyword_opttype_num '\v(0[xX][0-9a-fA-F]{1,8})|([0-9]{1,10})\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_geneve_keyword_data,
\    nft_Error

hi link   nft_tunnel_config_geneve_keyword_opttype nftHL_Statement
syn match nft_tunnel_config_geneve_keyword_opttype '\vopt\-type\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_geneve_keyword_opttype_num,
\    nft_Error

hi link   nft_tunnel_config_geneve_keyword_class_num nftHL_Integer
syn match nft_tunnel_config_geneve_keyword_class_num '\v(0[xX][0-9a-fA-F]{1,8})|([0-9]{1,10})\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_geneve_keyword_opttype,
\    nft_Error

hi link   nft_tunnel_config_geneve_keyword_class nftHL_Statement
syn match nft_tunnel_config_geneve_keyword_class '\vclass\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_geneve_keyword_class_num,
\    nft_Error

hi link    nft_tunnel_config_geneve_block_delimiters nftHL_BlockDelimiters
syn region nft_tunnel_config_geneve_block_delimiters start=+{+ end=+}+ skipwhite contained
\ nextgroup=
\    @nft_c_tunnel_config,
\    nft_tunnel_config_stmt_separator,
\    nft_tunnel_config_curly_brace_ahead,
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error
\ contains=
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_common_block_keyword_include,
\    nft_common_block_keyword_define,
\    nft_common_block_keyword_error,
\    nft_tunnel_config_geneve_keyword_class,
\    nft_tunnel_config_geneve_keyword_opttype,
\    nft_tunnel_config_geneve_keyword_data,
\    nft_comment_inline,
\    nft_tunnel_config_stmt_separator,
\    nft_Error

hi link   nft_tunnel_config_keyword_geneve nftHL_Statement
syn match nft_tunnel_config_keyword_geneve '\vgeneve\ze[ \t]*\{' skipwhite contained
\ nextgroup=
\    nft_tunnel_config_geneve_block_delimiters,
\    nft_Error
" ************************* END geneve_config ************************

" all first-token keywords inside a tunnel_block
syn cluster nft_c_tunnel_config
\ contains=
\    nft_tunnel_config_keyword_erspan,
\    nft_tunnel_config_keyword_geneve,
\    nft_tunnel_config_keyword_vxlan,
\    nft_tunnel_config_keyword_sport,
\    nft_tunnel_config_keyword_dport,
\    nft_tunnel_config_keyword_ip6,
\    nft_tunnel_config_keyword_ttl,
\    nft_tunnel_config_keyword_tos,
\    nft_tunnel_config_keyword_id,
\    nft_tunnel_config_keyword_ip

" tunnel_block
hi link    nft_tunnel_block nftHL_BlockDelimiters
syn region nft_tunnel_block start=+{+ end=+}+ skipwhite contained
\ nextgroup=
\    nft_line_stmt_separator,
\    nft_EOS,
\    nft_Error
\ contains=
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_common_block_keyword_include,
\    nft_common_block_keyword_define,
\    nft_common_block_keyword_error,
\    nft_tunnel_config_keyword_erspan,
\    nft_tunnel_config_keyword_geneve,
\    nft_tunnel_config_keyword_vxlan,
\    nft_tunnel_config_keyword_sport,
\    nft_tunnel_config_keyword_dport,
\    nft_tunnel_config_keyword_ip6,
\    nft_tunnel_config_keyword_ttl,
\    nft_tunnel_config_keyword_tos,
\    nft_tunnel_config_keyword_id,
\    nft_tunnel_config_keyword_ip,
\    nft_comment_inline,
\    nft_tunnel_config_stmt_separator,
\    nft_Error

" 'add tunnel'/'create tunnel' object spec: [family] table object
hi link   nft_tunnel_cmd_obj_identifier nftHL_Identifier
syn match nft_tunnel_cmd_obj_identifier '\v[a-zA-Z][a-zA-Z0-9_\-]{0,63}' skipwhite contained
\ nextgroup=
\    nft_tunnel_block,
\    nft_Error

hi link   nft_tunnel_cmd_obj_spec_table_spec_identifier nftHL_Identifier
syn match nft_tunnel_cmd_obj_spec_table_spec_identifier '\v[a-zA-Z][a-zA-Z0-9_\-]{0,63}' skipwhite contained
\ nextgroup=
\    nft_tunnel_cmd_obj_identifier,
\    nft_Error

hi link   nft_tunnel_cmd_obj_spec_table_spec_family_spec_explicit nftHL_Family
syn match nft_tunnel_cmd_obj_spec_table_spec_family_spec_explicit '\v(bridge|netdev|inet|arp|ip6|ip)' skipwhite contained
\ nextgroup=
\    nft_tunnel_cmd_obj_spec_table_spec_identifier,
\    nft_UnexpectedSemicolon,
\    nft_UnexpectedEOS,
\    nft_Error

" 'tunnel'->add_cmd->base_cmd->line
hi link   nft_base_cmd_add_cmd_keyword_tunnel nftHL_Command
syn match nft_base_cmd_add_cmd_keyword_tunnel '\vtunnel\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_cmd_obj_spec_table_spec_family_spec_explicit,
\    nft_tunnel_cmd_obj_spec_table_spec_identifier,
\    nft_UnexpectedSemicolon,
\    nft_UnexpectedEOS
" ************************* END tunnel_cmd ***************************


  for s:this_semantic_file in s:add_tunnel_cmd_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded add_tunnel_cmd for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define add_tunnel_cmd.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_add_tunnel_cmd = v:true
