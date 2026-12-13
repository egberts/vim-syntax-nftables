" Vim syntax file for stmt_icmp in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-12
" Last Change:  2025-11-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         stmt_icmp.vim
" Directory:    syntax/nftables/table/chain/stmt/
" Included by:  syntax/nftables/table/chain/stmt.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables statement icmp semantic element.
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
" Additional Notes:
" The actual start of 'stmt' statements for starting 'icmp' token/keyword
"  The 'icmp' keyword is the focus here within this file
"  (and not the 'payload_expr' semantic action that it appears to emulate).
" Some overlays for 'icmp' keywords as the token opener of statements are:
"    - keyword_expr (simplest 'icmp')
"    - payload_stmt is a write and has a 'set' keyword
"    - primary_expr (includes payload_expr) is a read-only  ('icmp protocol icmp')
"    - primary_stmt_expr is this run-on, add-ons of additional 'expr' for each 'stmt'
"    - concat_stmt_expr is this 'glueless' run-on of 'primary_stmt_expr' together.
"    - payload_stmt_expr is may be surrounded by parenthesis during 'glueless'
"          concat_stmt_expr chaining, e.g., 'icmp protocol icmp (icmp type echo-request)'
" For expression, see 'icmp_expr.vim'
"  By staying true to LL(1) (or keyword-centric, we avoid clashes by semantic actions)
"

let s:stmt_icmp_list_filepaths_semantic_early = []
let s:stmt_icmp_list_filepaths_semantic_later = []

if exists('b:did_nftables_stmt_icmp')
  call nftables#syntax#log('INFO', 'Skipped stmt_icmp (already loaded for buffer: ' . bufname('%') . ')')
  finish
endif

" save the filespec of this script into a stack for logging purpose
let s:filepath_this_script = resolve(expand('<sfile>:p'))
call nftables#syntax#push(s:filepath_this_script)
" now we can use nftables#syntax#log()

call nftables#syntax#log('OK', 'Begin.')

" BEGIN OF 'syntax' statements
"
try
  " non-terminal semantic action processing
  for s:this_semantic_file in s:stmt_icmp_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading stmt_icmp syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "
" ************************* BEGIN payload_stmt ***********************
hi link   nft_stmt_icmp_payload_stmt_keyword_set nftHL_Write
syn match nft_stmt_icmp_payload_stmt_keyword_set '\vset\ze[ \t]' skipwhite contained
\ nextgroup=
\    @nft_c_stmt_expr

" ************************* END payload_stmt ***********************

hi link   nft_close_scope_icmp_primary_expr_constant_expr_at_setname nftHL_AtSetname
syn match nft_close_scope_icmp_primary_expr_constant_expr_at_setname '\v\@[a-zA-Z][a-zA-Z0-9_\-]{0,63}' skipwhite contained

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_2b_ecn nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_2b_ecn '\v(0x)?[0-3]' skipwhite contained

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_4b_hdrlength nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_4b_hdrlength '\v(0x[5-9a-fA-F]|1[0-5]|[5-9])\ze[ \t\n]' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_4b_hdrversion nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_4b_hdrversion '\v(0x[fF]|0x[0-9a-eA-E]|[1][0-5]|[0-9])\ze[ \t\n]' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_4b nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_4b '\v((0x[0-9a-fA-F]{1,1})|([0-9]{1,2}))' skipwhite contained

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_6b nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_6b '\v((0x[0-9a-fA-F]{1,1})|([0-9]{1,2}))' skipwhite contained

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_8b nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_8b '\v((0x[0-9a-fA-F]{1,2})|([0-9]{1,3}))' skipwhite contained

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_8b_protocol nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_8b_protocol '\v(0x[fF]{2}|0x[0-9a-eA-E][0-9a-fA-F]|0x[0-9a-fA-F]|25[0-5]|2[0-4][0-9]|[1-9][0-9]|[0-9])\ze[ \t\n]' skipwhite contained
\ nextgroup=
\    @nft_c_primary_stmt_expr

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_8b_ttl nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_8b_ttl '\v(0x[fF]{2}|0x[0-9a-eA-E][0-9a-fA-F]|0x[0-9a-fA-F]|25[0-5]|2[0-4][0-9]|[1-9][0-9]|[0-9])\ze[ \t\n]' skipwhite contained

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_13b_frag_off nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_13b_frag_off '\v(0x1[fF]{3}|0x1[fF][0-9a-eA-E][0-9a-fA-F]|0x1[0-9a-eA-E][0-9a-fA-F]{2}|0x[0-9a-fA-F]{1,3}|819[0-1]|81[0-8][0-9]|80[0-9]{2}|[1-7][0-9]{3}|[1-9][0-9]{0,2}|0)\ze[ \t\n]' skipwhite contained

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_16b_length nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_16b_length '\v(0x[fF]{4}|0x[0-9a-eA-E][0-9a-fA-F]{3}|0x[0-9a-fA-F]{3}|0x[0-9a-fA-F]{2}|0x[2-9a-fA-F]|6553[0-5]|655[0-2][0-9]|65[0-4][0-9]{2}|6[0-4][0-9]{3}|[1-5][0-9]{4}|[1-9][0-9]{3}|[1-9][0-9]{2}|[2-9][0-9])' skipwhite contained

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_16b_checksum nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_16b_checksum '\v(0x[fF]{4}|0x[0-9a-eA-E][0-9a-fA-F]{3}|0x[0-9a-fA-F]{3}|0x[0-9a-fA-F]{2}|0x[0-9a-fA-F]|6553[0-5]|655[0-2][0-9]|65[0-4][0-9]{2}|6[0-4][0-9]{3}|[1-5][0-9]{4}|[1-9][0-9]{3}|[1-9][0-9]{2}|[1-9][0-9]|[0-9])\ze[ \t\n]' skipwhite contained

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_16b_id nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_int_hex_16b_id '\v(0x[fF]{4}|0x[0-9a-eA-E][0-9a-fA-F]{3}|0x[0-9a-fA-F]{3}|0x[0-9a-fA-F]{2}|0x[0-9a-fA-F]|6553[0-5]|655[0-2][0-9]|65[0-4][0-9]{2}|6[0-4][0-9]{3}|[1-5][0-9]{4}|[1-9][0-9]{3}|[1-9][0-9]{2}|[1-9][0-9]|[0-9])\ze[ \t\n]' skipwhite contained

hi link    nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_string_icmp_opt_cidr nftHL_Integer
syn match  nft_stmt_icmp_payload_expr_icmp_hdr_expr_close_scope_icmp_primary_expr_constant_expr_string_icmp_opt_cidr
\ '\v(25[0-5]|2[0-4]\d|1\d\d|[1-9]\d|\d)(\.(25[0-5]|2[0-4]\d|1\d\d|[1-9]\d|\d)){3}(\/(3[0-2]|[12]\d|[0-9]))?'
\ skipwhite contained


" ************************* Keyword 'icmp' ***************************
" this is not an expression but THE opening statement 'icmp' keyword
"
" No expression allowed here
""
" WRONG to use: rule → stmt_list → stmt → stmt_expr → multiton_stmt_expr → primary_stmt_expr → keyword_expr -> 'icmp'
"     multiton_stmt_expr is for range/prefix only

" TODO, rename this multion_stmt_expr to:
"   stmt->payload_stmt->payload_expr->icmp_hdr_expr->'icmp' (only if using 'set')
"   stmt->match_stmt->relational_expr->expr->concat_expr->basic_expr->primary_expr->payload_expr->icmp_hdr_expr
"   stmt->match_stmt->relational_expr->expr->concat_expr->basic_expr->primary_expr->payload_expr->icmp_hdr_expr
"   (14 others)->stmt_expr->symbol_stmt_expr->keyword_expr->'icmp'; typically with modifier keyword ('set', 'to', 'devices')
"   primary_stmt_expr->payload_expr->icmp_hdr_expr->'icmp' (used in sub-stmt, not applicable in this 'stmt' context here)
""
"   payload_expr->icmp_hdr_expr->'icmp'
"   family_spec->family_spec_explicit->'icmp'  (not applicable in this 'stmt' context here)
"
" Most simplistic LL(1) semantic action is 'keyword_expr' (one keyword: 'icmp'),
" not used because out-of-scope (not at 'stmt' context) and only used as an
" expression after its initial statement.
"
" Next most simplistic semantic is 'concat_stmt_expr': 'icmp protocol icmp', the 'icmp' part.
"
" 'rule'
hi link   nft_stmt_declarative_keyword_icmp  nftHL_Command
syn match nft_stmt_declarative_keyword_icmp  '\vicmp\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_hdrversion,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_hdrlength,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_checksum,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_frag_off,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_protocol,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_length,
\    nft_icmp_hdr_expr_keyword_option,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_daddr,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_saddr,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_dscp,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_ecn,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_ttl,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_id,
\    @nft_c_primary_stmt_expr
" no error here, 'icmp' can be a standalone statement

hi link   nft_add_rule_imperative_keyword_icmp  nftHL_Command
syn match nft_add_rule_imperative_keyword_icmp  '\vicmp\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_type,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_code,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_checksum,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_id,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_protocol,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_length,
\    nft_icmp_hdr_expr_keyword_option,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_daddr,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_saddr,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_dscp,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_ecn,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_ttl,
\    nft_icmp_hdr_expr_icmp_hdr_field_keyword_id,
\    nft_Error


  for s:this_semantic_file in s:stmt_icmp_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded stmt_icmp for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define stmt_icmp.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_stmt_icmp = v:true
