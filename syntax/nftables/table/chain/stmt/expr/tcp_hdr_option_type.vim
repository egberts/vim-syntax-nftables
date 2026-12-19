" Vim syntax file for tcp_hdr_option_type in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-07-25
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt/expr
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         tcp_hdr_option_type.vim
" Directory:    syntax/nftables/table/chain/stmt/expr/
" Included by:  syntax/nftables/table/chain/stmt/expr/tcp_hdr_expr.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables tcp header option type semantic element.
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

" nft_tcpopt_field_mptcp
" 'subtype'->tcpopt_field_mptcp->'mptcp'->tcp_hdr_option_kind_and_field->'option'->tcp_hdr_option_kind_and_field->'tcp'->tcp_hdr_expr->payload_expr
hi link   nft_tcpopt_field_mptcp nftHL_Action
syn match nft_tcpopt_field_mptcp "subtype" skipwhite contained

" tcpopt_field_maxseg (via_tcp_hdr_option_kind_and_field)
hi link   nft_tcpopt_field_maxseg nftHL_Number
syn match nft_tcpopt_field_maxseg "\v[0-9]{1,11}" skipwhite contained
\ nextgroup=nft_EOS

" tcpopt_field_tsopt (via_tcp_hdr_option_kind_and_field)
hi link   nft_tcpopt_field_tsopt nftHL_Action
syn match nft_tcpopt_field_tsopt "\v(tsval|tsecr)" skipwhite contained
\ nextgroup=
\    nft_tcpopt_field_maxseg,
\    nft_Error

" tcpopt_field_window (via_tcp_hdr_option_kind_and_field)
hi link   nft_tcpopt_field_window nftHL_Number
syn match nft_tcpopt_field_window "\v[0-9]{1,11}" skipwhite contained

" tcpopt_field_sack (via tcp_hdr_option_kind_and_field)
hi link   nft_tcpopt_field_sack nftHL_Action
syn match nft_tcpopt_field_sack "\v(left|right)" skipwhite contained
\ nextgroup=
\    nft_EOS

" tcp_hdr_option_sack (via tcp_hdr_option_kind_and_field, *tcp_hdr_option_type*)
hi link   nft_tcp_hdr_option_sack nftHL_Action
syn match nft_tcp_hdr_option_sack "\v(sack\-permitted|sack0|sack1|sack2|sack3|sack)" skipwhite contained
\ nextgroup=
\    nft_tcpopt_field_sack,
\    nft_Error_Always

hi link   nft_tcp_hdr_option_size nftHL_Number
syn match nft_tcp_hdr_option_size "\v[0-9]{1,11}[gGmMkK]?" skipwhite contained
\ nextgroup=nft_EOS

" tcp_hdr_option_type (via optstrip_stmt, tcp_hdr_expr, tcp_hdr_option)
hi link   nft_tcp_hdr_option_length nftHL_Number
syn match nft_tcp_hdr_option_length "\v[0-9]{1,11}" skipwhite contained
\ nextgroup=nft_EOS

" tcp_hdr_option_type (via optstrip_stmt, tcp_hdr_expr, tcp_hdr_option)
hi link   nft_tcp_hdr_option_types nftHL_Action
syn match nft_tcp_hdr_option_types "\v(echo|eol|fastopen|md5sig|nop|num|sack\-perm)" skipwhite contained
\ nextgroup=
\    nft_tcp_hdr_option_length,
\    nft_EOS

syn cluster nft_c_tcp_hdr_option_type
\ contains=
\    nft_tcp_hdr_option_types,
\    nft_tcp_hdr_option_sack
" relocated 'sack-permitted' to nft_tcp_hdr_option_sack

hi link   nft_optstrip_stmt_type nftHL_Action
syn match nft_optstrip_stmt_type "\v(echo|eol|fastopen|md5sig|mptcp|mss|nop|timestamp|window|num)" skipwhite contained
" relocated 'sack-permitted' to nft_tcp_hdr_option_sack

hi link   nft_payload_expr_tcp_hdr_expr_tcp_hdr_option_type_keywords nftHL_Action  " nft_tcp_hdr_option_kind_and_field
syn match nft_payload_expr_tcp_hdr_expr_tcp_hdr_option_type_keywords "\v(echo|eol|fastopen|md5sig|mptcp|mss|nop|timestamp|window|num)" skipwhite contained
" relocated 'sack-permitted' to nft_tcp_hdr_option_sack

" tcp_hdr_option_kind_and_field 'mss' (via tcp_hdr_expr)
hi link   nft_tcp_hdr_option_kaf_mss nftHL_Action
syn match nft_tcp_hdr_option_kaf_mss "mss" skipwhite contained
\ nextgroup=
\    nft_tcpopt_field_maxseg

" tcp_hdr_option_kind_and_field "sack" (via *tcp_hdr_option_kind_and_field*, tcp_hdr_option_type)
hi link   nft_tcp_hdr_option_sack_kaf nftHL_Action
syn match nft_tcp_hdr_option_sack_kaf "\v(sack0|sack1|sack2|sack3|sack\-permitted|sack)" skipwhite contained
\ nextgroup=
\    nft_tcpopt_field_sack

" tcp_hdr_option_kind_and_field 'window' (via tcp_hdr_expr)
hi link   nft_tcp_hdr_option_kaf_window nftHL_Action
syn match nft_tcp_hdr_option_kaf_window "window" skipwhite contained
\ nextgroup=
\    nft_tcpopt_field_window,
\    nft_EOS

" tcp_hdr_option_kind_and_field 'timestamp' (via tcp_hdr_expr)
hi link   nft_tcp_hdr_option_kaf_timestamp nftHL_Action
syn match nft_tcp_hdr_option_kaf_timestamp "timestamp" skipwhite contained
\ nextgroup=
\    nft_tcpopt_field_tsopt

" tcp_hdr_option_type (via tcp_hdr_option_kind_and_field)
hi link   nft_tcp_hdr_option_type_kaf nftHL_Action
syn match nft_tcp_hdr_option_type_kaf "\v(sack\-permitted|sack0|sack1|sack2|sack3|sack)" skipwhite contained
\ nextgroup=
\    nft_tcp_hdr_option_length,
\    nft_tcp_hdr_option_sack_direction

