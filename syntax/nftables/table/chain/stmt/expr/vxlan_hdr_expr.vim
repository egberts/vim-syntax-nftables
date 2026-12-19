" Vim syntax file for vxlan_hdr_expr in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-07-25
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt/expr
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         vxlan_hdr_expr.vim
" Directory:    syntax/nftables/table/chain/stmt/expr/
" Included by:  n/a
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables vxlan header expression semantic element.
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

" vxlan_hdr_field (via vxlan_hdr_expr)
hi link   nft_vxlan_hdr_field nftHL_Substatement
syn match nft_vxlan_hdr_field "\v(vni|flags)" skipwhite contained

" vxlan_hdr_expr 'vxlan' (via payload_expr)
hi link   nft_vxlan_hdr_expr nftHL_Statement
syn match nft_vxlan_hdr_expr "vxlan" skipwhite contained
\ nextgroup=
\    nft_vxlan_hdr_field,
\    @nft_c_inner_expr
