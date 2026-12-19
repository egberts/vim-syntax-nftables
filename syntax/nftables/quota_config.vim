" Vim syntax file for quota_config in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-07-25
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         quota_config.vim
" Directory:    syntax/nftables/
" Included by:  syntax/nftables/add/add_quota_cmd.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables quota configuration semantic element.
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

" quota_unit->quota_config->(add_cmd|create_cmd|quota_block)
hi link   nft_quota_config_quota_unit nftHL_Unit
syn match nft_quota_config_quota_unit "\v(([MmKkGg])?bytes|string)" skipwhite contained
\ nextgroup=
\    nft_quota_config_quota_used

" num->->quota_config->(add_cmd|create_cmd|quota_block)
hi link   nft_quota_config_num nftHL_Number
syn match nft_quota_config_num "\v[0-9]{1,11}\ze[ \t\n;]" skipwhite contained
\ nextgroup=
\    nft_quota_config_quota_unit

" 'over'->quota_config->(add_cmd|create_cmd|quota_block)
hi link   nft_quota_config_quota_mode_keyword_over nftHL_Keyword
syn match nft_quota_config_quota_mode_keyword_over "\vover\ze[ \t]" skipwhite contained
\ nextgroup=
\    nft_quota_config_num

hi link   nft_quota_config_quota_mode_keyword_until nftHL_Keyword
syn match nft_quota_config_quota_mode_keyword_until "\vuntil\ze[ \t]" skipwhite contained
\ nextgroup=
\    nft_quota_config_num

" 'until'->quota_config->(add_cmd|create_cmd|quota_block)
" quota_config->(add_cmd|create_cmd|quota_block)
syn cluster nft_c_quota_config
\ contains=
\    nft_quota_config_quota_mode_keyword_until,
\    nft_quota_config_quota_mode_keyword_over,
\    nft_quota_config_num
