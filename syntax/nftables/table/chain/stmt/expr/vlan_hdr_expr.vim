" Vim syntax file for vlan_hdr_expr in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-04
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt/expr
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         vlan_hdr_expr.vim
" Directory:    syntax/nftables/table/chain/stmt/expr/
" Included by:  syntax/nftables/table/chain/stmt/expr.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables vlan header expression semantic element.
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

hi link   nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_1b nftHL_Integer
syn match nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_1b '\v((0x[0-1]{1})|([0-1]{1}))\ze[ \t\n]' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link   nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_3b nftHL_Integer
syn match nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_3b '\v((0x[0-7]{1})|([0-7]{1}))\ze[ \t\n]' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link   nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_7b nftHL_Integer
syn match nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_7b '\v((0x[0-9a-fA-F]{1,2})|([0-9]{1,3})\ze[ \t\n])' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link   nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_12b nftHL_Integer
syn match nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_12b '\v((0x[0-9a-fA-F]{1,3})|([0-9]{1,4}))' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link   nft_vlan_hdr_expr_vlan_hdr_field_keyword_type nftHL_Substatement
syn match nft_vlan_hdr_expr_vlan_hdr_field_keyword_type '\vtype' skipwhite contained
\ nextgroup=
\    nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_7b,
\    nft_Error

hi link   nft_vlan_hdr_expr_vlan_hdr_field_keyword_cfi nftHL_Substatement
syn match nft_vlan_hdr_expr_vlan_hdr_field_keyword_cfi '\vcfi' skipwhite contained
\ nextgroup=
\    nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_1b,
\    nft_Error

hi link   nft_vlan_hdr_expr_vlan_hdr_field_keyword_dei nftHL_Substatement
syn match nft_vlan_hdr_expr_vlan_hdr_field_keyword_dei '\vdei' skipwhite contained
\ nextgroup=
\    nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_1b,
\    nft_Error

hi link   nft_vlan_hdr_expr_vlan_hdr_field_keyword_pcp nftHL_Substatement
syn match nft_vlan_hdr_expr_vlan_hdr_field_keyword_pcp '\pcp' skipwhite contained
\ nextgroup=
\    nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_3b,
\    nft_Error

hi link   nft_vlan_hdr_expr_vlan_hdr_field_keyword_id nftHL_Substatement
syn match nft_vlan_hdr_expr_vlan_hdr_field_keyword_id '\vid' skipwhite contained
\ nextgroup=
\    nft_vlan_hdr_expr_close_scope_vlan_constant_expr_int_hex_12b,
\    nft_Error

hi link   nft_vlan_hdr_expr_keyword_vlan nftHL_Statement
syn match nft_vlan_hdr_expr_keyword_vlan '\vvlan' skipwhite contained
\  nextgroup=
\    nft_vlan_hdr_expr_vlan_hdr_field_keyword_type,
\    nft_vlan_hdr_expr_vlan_hdr_field_keyword_cfi,
\    nft_vlan_hdr_expr_vlan_hdr_field_keyword_dei,
\    nft_vlan_hdr_expr_vlan_hdr_field_keyword_pcp,
\    nft_vlan_hdr_expr_vlan_hdr_field_keyword_id,
\    nft_chainError
