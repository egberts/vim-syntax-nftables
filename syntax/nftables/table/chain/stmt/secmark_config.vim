" Vim syntax file for secmark_config in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-07-25
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         secmark_config.vim
" Directory:    syntax/nftables/table/chain/stmt/
" Included by:  n/a
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables secmark configuration semantic element.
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

" unquoted_string->secmark_config->(add_cmd|create_cmd|secmark_block)
hi link   nft_secmark_config_string_unquoted nftHL_String
syn match nft_secmark_config_string_unquoted "\v[a-zA-Z][a-zA-Z0-9\\\/_\.\-]{0,63}" skipwhite keepend contained

" double_string->secmark_config->(add_cmd|create_cmd|secmark_block)
hi link   nft_secmark_config_string_sans_double_quote nftHL_String
syn match nft_secmark_config_string_sans_double_quote "\v[a-zA-Z][a-zA-Z0-9\\\/_\[\]\"]{0,63}" keepend contained

" single_string->secmark_config->(add_cmd|create_cmd|secmark_block)
hi link   nft_secmark_config_string_sans_single_quote nftHL_String
syn match nft_secmark_config_string_sans_single_quote "\v[a-zA-Z][a-zA-Z0-9\\\/_\[\]\']{0,63}" keepend contained

" single_string->secmark_config->(add_cmd|create_cmd|secmark_block)
hi link   nft_secmark_config_string_single nftHL_String
syn region nft_secmark_config_string_single start="'" skip="\\\'" end="'" keepend oneline contained
\ contains=
\    nft_secmark_config_string_sans_single_quote

" double_string->secmark_config->(add_cmd|create_cmd|secmark_block)
hi link   nft_secmark_config_string_double nftHL_String
syn region nft_secmark_config_string_double start="\"" skip="\\\"" end="\"" keepend oneline contained
\ contains=
\    nft_secmark_config_string_sans_double_quote

" quoted_string->secmark_config->(add_cmd|create_cmd|secmark_block)
syn cluster nft_c_secmark_quoted_string
\ contains=
\    nft_secmark_config_string_single,
\    nft_secmark_config_string_double

" secmark_config->secmark_config->(add_cmd|create_cmd|secmark_block)
syn cluster nft_c_secmark_config
\ contains=
\    @nft_c_secmark_config_quoted_string,
\    nft_secmark_config_string_unquoted
