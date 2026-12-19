" Vim syntax file for eth_hdr_expr in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-04
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt/expr
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         eth_hdr_expr.vim
" Directory:    syntax/nftables/table/chain/stmt/expr/
" Included by:  syntax/nftables/table/chain/stmt/expr.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables eth header expression semantic element.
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

" ************************* BEGIN ether_hdr_expr' *************************
hi link   nft_ether_hdr_expr_eth_hdr_field_close_scope_type_types nftHL_Integer
syn match nft_ether_hdr_expr_eth_hdr_field_close_scope_type_types '\v(0x([A-Fa-f]\d{3}|[A-Fa-f]{2}\d{2}|[A-Fa-f0-9]{1,4})|6553[0-5]|655[0-2]\d|65[0-4]\d\d|6[0-4]\d\d\d|[1-5]\d{4}|\d{1,4})\ze[ \t]' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link   nft_ether_hdr_expr_close_scope_eth_macaddr nftHL_Number
syn match nft_ether_hdr_expr_close_scope_eth_macaddr '\v[0-9a-fA-F]{1,2}(:[0-9a-fA-F]{1,2}){5}' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

" this 'set' is not a Command/Statement, it is an 'Action'/expression/write-only
hi link   nft_payload_expr_ether_hdr_expr_keyword_set nftHL_Write
syn match nft_payload_expr_ether_hdr_expr_keyword_set '\vset' skipwhite contained
\ nextgroup=
\    @nft_c_stmt_expr,
\    nft_chain_block_primary_expr_numgen_expr_keyword_numgen,
\    nft_ether_hdr_expr_close_scope_eth_macaddr,
\    nft_chainError

" eth_hdr_expr->inner_eth_expr->inner_expr->(vxlan_hdr_expr|gretap_hdr_expr|geneve_hdr_expr)
" eth_hdr_field 'saddr'/'daddr' (via eth_hdr_field)
hi link   nft_eth_hdr_expr_eth_hdr_field_keyword_daddr nftHL_Keyword
syn match nft_eth_hdr_expr_eth_hdr_field_keyword_daddr '\vdaddr' skipwhite contained
\ nextgroup=
\    nft_payload_expr_ether_hdr_expr_keyword_set,
\    nft_ether_hdr_expr_close_scope_eth_macaddr,
\    nft_chainError

hi link   nft_eth_hdr_expr_eth_hdr_field_keyword_saddr nftHL_Keyword
syn match nft_eth_hdr_expr_eth_hdr_field_keyword_saddr '\vsaddr\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_payload_expr_ether_hdr_expr_keyword_set,
\    nft_numgen_expr,
\    nft_ether_hdr_expr_close_scope_eth_macaddr,
\    nft_chainError

" eth_hdr_field 'type' (via eth_hdr_field)
hi link   nft_eth_hdr_expr_eth_hdr_field_keyword_type nftHL_Keyword
syn match nft_eth_hdr_expr_eth_hdr_field_keyword_type '\vtype' skipwhite contained
\ nextgroup=
\    nft_ether_hdr_expr_eth_hdr_field_close_scope_type_types,
\    nft_chainError

" ************************* END ether_hdr_expr' *****************

" eth_hdr_expr (via inner_eth_expr, payload_expr)
hi link   nft_eth_hdr_expr_keyword_ether nftHL_Statement
syn match nft_eth_hdr_expr_keyword_ether '\vether' skipwhite contained
\  nextgroup=
\    nft_eth_hdr_expr_eth_hdr_field_keyword_daddr,
\    nft_eth_hdr_expr_eth_hdr_field_keyword_saddr,
\    nft_eth_hdr_expr_eth_hdr_field_keyword_type,
\    nft_UnexpectedNumber,
\    nft_chainError

syn cluster nft_c_eth_hdr_expr
\ contains=
\    nft_eth_hdr_expr_eth_hdr_field_keyword_daddr,
\    nft_eth_hdr_expr_eth_hdr_field_keyword_saddr,
\    nft_eth_hdr_expr_eth_hdr_field_keyword_type
