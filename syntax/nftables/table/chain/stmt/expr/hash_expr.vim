" Vim syntax file for hash_expr in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-07
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt/expr
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         hash_expr.vim
" Directory:    syntax/nftables/table/chain/stmt/expr/
" Included by:  syntax/nftables/table/chain/stmt/expr.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables hash expression semantic element.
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

"
" jhash { ip saddr | ip6 daddr | tcp dport | udp sport | ether saddr } […] mod NUM [ seed NUM ] [ offset NUM ]
" symhash mod NUM [ offset NUM ]




" hash_expr (via hash_hdr_expr)
hi link   nft_hash_expr_offset_opt_num nftHL_Integer
syn match nft_hash_expr_offset_opt_num '\v[0-9]{1,10}\ze[ \t\n;]' skipwhite contained

hi link   nft_hash_expr_offset_opt_keyword_offset nftHL_Keyword
syn match nft_hash_expr_offset_opt_keyword_offset '\voffset\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_hash_expr_offset_opt_num,
\    nft_Error

hi link   nft_hash_expr_keyword_seed nftHL_Keyword
syn match nft_hash_expr_keyword_seed '\vseed\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_hash_expr_offset_opt_num,
\    nft_Error

hi link   nft_hash_expr_num_second nftHL_Integer
syn match nft_hash_expr_num_second '\v[0-9]{1,10}' skipwhite contained
\ nextgroup=
\    nft_hash_expr_offset_opt_keyword_offset,
\    nft_hash_expr_keyword_seed_num,
\    nft_Error


" hash_expr 'symhash' 'mod' (via primary_expr)
hi link   nft_hash_expr_keyword_mod nftHL_Substatement
syn match nft_hash_expr_keyword_mod '\vmod\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_hash_expr_num_second,
\    nft_Error

" hash_expr 'jhash' (via primary_expr)
hi link   nft_payload_expr_hash_expr_keyword_jhash nftHL_Substatement
syn match nft_payload_expr_hash_expr_keyword_jhash '\vjhash\ze[ \t]' skipwhite contained
\ nextgroup=
\    @nft_c_expr,

" hash_expr 'symhash' (via primary_expr)
hi link   nft_payload_expr_hash_expr_keyword_symhash nftHL_Substatement
syn match nft_payload_expr_hash_expr_keyword_symhash '\vsymhash\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_hash_expr_keyword_mod,
\    nft_Error
