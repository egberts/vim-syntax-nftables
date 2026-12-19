" Vim syntax file for elements_early in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-09-24
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         elements_early.vim
" Directory:    syntax/nftables/
" Included by:  n/a
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables elements early semantic element.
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

if exists('g:nft_did_elements_early')
  finish
endif
let g:nft_did_elements_early = v:true

if exists('b:current_syntax') && b:current_syntax ==# 'nftables'
  finish
endif

let s:filepath_this_script = resolve(expand('<sfile>:p'))
let s:script_dir = expand('<sfile>:p:h')
call nftables#syntax#debug('elements_early.vim: Loading elements_early.vim ...' )

" === For map entries like 1 : 'value' ===
hi link   nft_MapEntry nftHL_Identifier
syn match nft_MapEntry '\v[0-9]{1,10}\s{1,32}:\s{1,32}\".{1,64}\"' contained

" === Clustered list elements ===
syn cluster nft_c_Setelements
\ contains=
\    nft_Number,
\    nft_IP,
\    nft_String,
\    nft_Comma

syn cluster nft_c_Mapelements
\ contains=
\    nft_MapEntry,
\    nft_Comma

syn cluster nft_c_Genericelements
\ contains=
\    nft_Number,
\    nft_String,
\    nft_Comma

" === For map entries like '1 : "value"' ===
syn match nft_MapEntry /\d\+\s*:\s*".*"/ contained

" === Clustered list elements ===
syntax cluster nft_c_Setelements
\ contains=
\    nft_Number,
\    nft_IP,
\    nft_String,
\    nft_Comma

syntax cluster nft_c_Mapelements
\ contains=
\    nft_MapEntry,
\    nft_Comma

syntax cluster nft_c_Genericelements
\ contains=
\    nft_Number,
\    nft_String,
\    nft_Comma

" === Curly blocks for set/map/elements (each with own elements cluster) ===
syn region nft_SetBlock start=/{/ end=/}/ contained
\ contains=
\    @nft_c_Setelements

syn region nft_MapBlock start=/{/ end=/}/ contained
\ contains=
\    @nft_c_Mapelements

syn region nft_elementsBlock start=/{/ end=/}/ contained
\ contains=
\    @nft_c_Genericelements

if exists('nft_debug') && nft_debug == 1
syntax keyword nftKeyword accept drop jump update quota ct
