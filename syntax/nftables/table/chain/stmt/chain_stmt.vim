" Vim syntax file for chain_stmt in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-31
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         chain_stmt.vim
" Directory:    syntax/nftables/table/chain/stmt/
" Included by:  syntax/nftables/table/chain/stmt.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables chain statement semantic element.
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

syn region nft_chain_stmt_block_delimiters start=+{+ end=+}+ skipwhite contained
\ contains=
\    @nft_c_stmt
\ nextgroup=
\    nft_stmt_separator

hi link   nft_chain_stmt_chain_stmt_type_keyword_goto nftHL_Statement
syn match nft_chain_stmt_chain_stmt_type_keyword_goto '\vgoto\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_chain_stmt_block_delimiters
" this overlaps with nft_verdict_stmt_verdict_expr_keyword_goto

hi link   nft_chain_stmt_chain_stmt_type_keyword_jump nftHL_Statement
syn match nft_chain_stmt_chain_stmt_type_keyword_jump '\vjump\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_chain_stmt_block_delimiters
" this overlaps with nft_verdict_stmt_verdict_expr_keyword_jump
