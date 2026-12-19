" Vim syntax file for arp_hdr_expr in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     2.0
" Initial Date: 2025-10-04
" Last Change:  2026-11-01
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt/expr
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         arp_hdr_expr.vim
" Directory:    syntax/nftables/table/chain/stmt/expr/
" Included by:  syntax/nftables/table/chain/stmt/expr.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables arp header expression semantic element.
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

hi link   nft_arp_hdr_expr_close_scope_constant_expr_ip nftHL_Integer
syn match nft_arp_hdr_expr_close_scope_constant_expr_ip '\v(25[0-5]|2[0-4]\d|1\d\d|[1-9]\d|[0-9])\.(25[0-5]|2[0-4]\d|1\d\d|[1-9]\d|[0-9])\.(25[0-5]|2[0-4]\d|1\d\d|[1-9]\d|[0-9])\.(25[0-5]|2[0-4]\d|1\d\d|[1-9]\d|[0-9])(/(3[0-2]|[12]\d|\d)){0,1}\ze[ \t]' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link   nft_arp_hdr_expr_close_scope_arp_macaddr nftHL_Number
syn match nft_arp_hdr_expr_close_scope_arp_macaddr '\v[0-9a-fA-F]{1,2}(:[0-9a-fA-F]{1,2}){5}' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link   nft_arp_hdr_expr_close_scope_arp_constant_expr_int_hex_8b nftHL_Integer
syn match nft_arp_hdr_expr_close_scope_arp_constant_expr_int_hex_8b '\v(0x([A-Fa-f]\d|[A-Fa-f]{2}|[0-9A-Fa-f])|25[0-5]|2[0-4]\d|1\d\d|[1-9]\d|\d)\ze[ \t]' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link   nft_arp_hdr_expr_close_scope_arp_constant_expr_int_hex_16b nftHL_Integer
syn match nft_arp_hdr_expr_close_scope_arp_constant_expr_int_hex_16b '\v(0x([A-Fa-f]\d{3}|[A-Fa-f]{2}\d{2}|[A-Fa-f0-9]{1,4})|6553[0-5]|655[0-2]\d|65[0-4]\d\d|6[0-4]\d\d\d|[1-5]\d{4}|\d{1,4})\ze[ \t]' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

" arp_hdr_expr->inner_eth_expr->inner_expr->(vxlan_hdr_expr|gretap_hdr_expr|geneve_hdr_expr)
" arp_hdr_field_addr_ether (via arp_hdr_field)
hi link   nft_arp_hdr_expr_arp_hdr_field_addr_keyword_ether nftHL_Substatement
syn match nft_arp_hdr_expr_arp_hdr_field_addr_keyword_ether '\vether' skipwhite contained
\ nextgroup=
\    nft_arp_hdr_expr_close_scope_arp_macaddr,
\    nft_Error

" arp_hdr_field_ip_ether (via arp_hdr_field)
hi link   nft_arp_hdr_expr_arp_hdr_field_addr_keyword_ip nftHL_Substatement
syn match nft_arp_hdr_expr_arp_hdr_field_addr_keyword_ip '\vip' skipwhite contained
\ nextgroup=
\    nft_arp_hdr_expr_close_scope_constant_expr_ip,
\    nft_Error

" arp_hdr_field_addrs 'saddr'/'daddr' (via arp_hdr_field)
hi link   nft_arp_hdr_expr_arp_hdr_field_addrs nftHL_Substatement
syn match nft_arp_hdr_expr_arp_hdr_field_addrs '\v(saddr|daddr)' skipwhite contained
\ nextgroup=
\    nft_arp_hdr_expr_arp_hdr_field_addr_keyword_ether,
\    nft_arp_hdr_expr_arp_hdr_field_addr_keyword_ip



hi link   nft_arp_hdr_operation_code_keyword_request nftHL_Define
syn match nft_arp_hdr_operation_code_keyword_request '\vrequest' skipwhite contained

hi link   nft_arp_hdr_operation_code_keyword_reply nftHL_Define
syn match nft_arp_hdr_operation_code_keyword_reply '\vreply' skipwhite contained

hi link    nft_arp_hdr_expr_close_scope_arp_constant_expr_operation_code_block nftHL_BlockDelimitersDevices
syn region nft_arp_hdr_expr_close_scope_arp_constant_expr_operation_code_block  start='{' end='}' skipwhite keepend oneline contained
\ contains=
\   nft_arp_hdr_operation_code_keyword_request,
\   nft_arp_hdr_operation_code_keyword_reply
\ nextgroup=
\    @nft_c_stmt,
\    nft_common_block_stmt_separator,
\    nft_UnexpectedSemicolon,
\    nft_UnexpectedEOS,
\    nft_Error

hi link   nft_arp_hdr_expr_close_scope_arp_constant_expr_operation_code_keyword_request nftHL_Define
syn match nft_arp_hdr_expr_close_scope_arp_constant_expr_operation_code_keyword_request '\vrequest' skipwhite contained

hi link   nft_arp_hdr_expr_close_scope_arp_constant_expr_operation_code_keyword_reply nftHL_Define
syn match nft_arp_hdr_expr_close_scope_arp_constant_expr_operation_code_keyword_reply '\vreply' skipwhite contained

" arp_hdr_field_keywords (via arp_hdr_field)
hi link   nft_arp_hdr_expr_arp_hdr_field_keyword_operation nftHL_Substatement
syn match nft_arp_hdr_expr_arp_hdr_field_keyword_operation '\voperation' skipwhite contained
\ nextgroup=
\    nft_arp_hdr_expr_close_scope_arp_constant_expr_operation_code_keyword_request,
\    nft_arp_hdr_expr_close_scope_arp_constant_expr_operation_code_keyword_reply,
\    nft_arp_hdr_expr_close_scope_arp_constant_expr_int_hex_16b,
\    nft_arp_hdr_expr_close_scope_arp_constant_expr_operation_code_block

hi link   nft_arp_hdr_expr_arp_hdr_field_keyword_htype nftHL_Substatement
syn match nft_arp_hdr_expr_arp_hdr_field_keyword_htype '\vhtype' skipwhite contained
\ nextgroup=
\    nft_arp_hdr_expr_close_scope_arp_constant_expr_int_hex_16b

hi link   nft_arp_hdr_expr_close_scope_arp_ptype_defines nftHL_Define
sy match nft_arp_hdr_expr_close_scope_arp_ptype_defines '\v(ipv6|arp|ip)' skipwhite contained

hi link   nft_arp_hdr_expr_arp_hdr_field_keyword_ptype nftHL_Substatement
syn match nft_arp_hdr_expr_arp_hdr_field_keyword_ptype '\vptype' skipwhite contained
\ nextgroup=
\    nft_arp_hdr_expr_close_scope_arp_ptype_defines,
\    nft_arp_hdr_expr_close_scope_arp_constant_expr_int_hex_16b

hi link   nft_arp_hdr_expr_arp_hdr_field_keyword_hlen nftHL_Substatement
syn match nft_arp_hdr_expr_arp_hdr_field_keyword_hlen '\vhlen' skipwhite contained
\ nextgroup=
\    nft_arp_hdr_expr_close_scope_arp_constant_expr_int_hex_8b

hi link   nft_arp_hdr_expr_arp_hdr_field_keyword_plen nftHL_Substatement
syn match nft_arp_hdr_expr_arp_hdr_field_keyword_plen '\vplen' skipwhite contained
\ nextgroup=
\    nft_arp_hdr_expr_close_scope_arp_constant_expr_int_hex_8b


" arp_hdr_field (via arp_hdr_expr)
syn cluster nft_c_arp_hdr_field
\ contains=
\    nft_arp_hdr_expr_arp_hdr_field_keyword_operation,
\    nft_arp_hdr_expr_arp_hdr_field_keyword_htype,
\    nft_arp_hdr_expr_arp_hdr_field_addrs,
\    nft_arp_hdr_expr_arp_hdr_field_keyword_ptype,
\    nft_arp_hdr_expr_arp_hdr_field_keyword_hlen,
\    nft_arp_hdr_expr_arp_hdr_field_keyword_plen

