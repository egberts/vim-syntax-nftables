" Vim syntax file for xfrm_expr in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-31
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt/expr
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         xfrm_expr.vim
" Directory:    syntax/nftables/table/chain/stmt/expr/
" Included by:  syntax/nftables/table/chain/stmt/expr.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables xfrm expression semantic element.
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

hi link   nft_xfrm_expr_xfrm_dir_keyword_out nftHL_Operator
syn match nft_xfrm_expr_xfrm_dir_keyword_out '\vout\ze[ \t\{]' skipwhite contained
\ nextgroup=
\    nft_meta_expr_meta_key_meta_key_qualified_keyword_ipsec_named_set_identifier,
\    nft_meta_expr_meta_key_meta_key_qualified_keyword_ipsec_keyword_spnum,
\    nft_meta_expr_meta_key_meta_key_qualified_keyword_ipsec_keyword_reqid,
\    nft_meta_expr_meta_key_meta_key_qualified_keyword_ipsec_keyword_spi,
\    nft_meta_expr_meta_key_meta_key_qualified_keyword_ipsec_set_block,
\    nft_Error

hi link   nft_xfrm_expr_xfrm_dir_keyword_in nftHL_Operator
syn match nft_xfrm_expr_xfrm_dir_keyword_in '\vin\ze[ \t\{]' skipwhite contained
\ nextgroup=
\    nft_meta_expr_meta_key_meta_key_qualified_keyword_ipsec_named_set_identifier,
\    nft_meta_expr_meta_key_meta_key_qualified_keyword_ipsec_keyword_spnum,
\    nft_meta_expr_meta_key_meta_key_qualified_keyword_ipsec_keyword_reqid,
\    nft_meta_expr_meta_key_meta_key_qualified_keyword_ipsec_keyword_spi,
\    nft_meta_expr_meta_key_meta_key_qualified_keyword_ipsec_set_block,
\    nft_Error

hi link   nft_xfrm_expr_keyword_ipsec nftHL_Error
syn match nft_xfrm_expr_keyword_ipsec '\vipsec\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_xfrm_expr_xfrm_dir_keyword_out,
\    nft_xfrm_expr_xfrm_dir_keyword_in,
\    nft_Error
