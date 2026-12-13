" Vim syntax file for add_cmd in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-09-30
" Last Change:  2026-12-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         add_cmd.vim
" Directory:    syntax/nftables/
" Included by:  syntax/nftables.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables add command semantic element.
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

let s:add_cmd_list_filepaths_semantic_early = [
\    'add/add_rule_cmd.vim',
\    'add/add_flowtable_cmd.vim',
\    'add/add_tunnel_cmd.vim',
\    'add/add_synproxy_cmd.vim',
\    'add/add_elements_cmd.vim',
\    'add/add_counter_cmd.vim',
\    'add/add_element_cmd.vim',
\    'add/add_secmark_cmd.vim',
\    'add/add_chain_cmd.vim',
\    'add/add_limit_cmd.vim',
\    'add/add_quota_cmd.vim',
\    'add/add_table_cmd.vim',
\    'add/add_map_cmd.vim',
\    'add/add_set_cmd.vim',
\    'add/add_ct_cmd.vim',
\  ]
let s:add_cmd_list_filepaths_semantic_later = []

if exists('b:did_nftables_add_cmd')
  call nftables#syntax#log('INFO', 'Skipped add_cmd (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:add_cmd_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading add_cmd syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "


hi link   nft_CommandError nftHL_Error
syn match nft_CommandError /"v[a-zA-Z0-9\\\/_\.;:]{1,64}/ skipwhite contained


" Trickest part about this 'define_match' function is that it makes
" search harder to look for (used to have 'syn match' but no more found with it)

call nftables#syntax#define_match(
\    'nft_base_cmd_keyword_add',
\    [],
\    ['nft_base_cmd_add_cmd_keyword_flowtable',
\     'nft_base_cmd_add_cmd_keyword_tunnel',
\     'nft_base_cmd_add_cmd_keyword_synproxy',
\     'nft_base_cmd_add_cmd_rule_position_chain_spec_table_spec_family_spec_family_spec_explicit_keyword_bridge',
\     'nft_base_cmd_add_cmd_keyword_elements',
\     'nft_base_cmd_add_cmd_keyword_counter',
\     'nft_base_cmd_add_cmd_keyword_element',
\     'nft_base_cmd_add_cmd_rule_position_chain_spec_table_spec_family_spec_family_spec_explicit_keyword_netdev',
\     'nft_base_cmd_add_cmd_keyword_chain_imperative',
\     'nft_base_cmd_add_cmd_keyword_limit',
\     'nft_base_cmd_add_cmd_keyword_quota',
\     'nft_base_cmd_add_cmd_keyword_table_imperative',
\     'nft_base_cmd_add_cmd_rule_position_chain_spec_table_spec_family_spec_family_spec_explicit_keyword_inet',
\     'nft_add_rule_imperative_keyword_add_rule',
\     'nft_base_cmd_add_cmd_rule_position_chain_spec_table_spec_family_spec_family_spec_explicit_keyword_arp',
\     'nft_base_cmd_add_cmd_rule_position_chain_spec_table_spec_family_spec_family_spec_explicit_keyword_ip6',
\     'nft_base_cmd_add_cmd_keyword_map',
\     'nft_base_cmd_add_cmd_keyword_set',
\     'nft_base_cmd_add_cmd_rule_position_chain_spec_table_spec_family_spec_family_spec_explicit_keyword_ip',
\     'nft_CommandError'],
\    '\vadd\ze ',
 \    'nftHL_Command' )
" \    { 'skipwhite' : 1, 'contained' : 1 })

" no secmark in 'add' "'nft_base_cmd_add_cmd_keyword_secmark'
"********** base_cmd END *************************************************
  for s:this_semantic_file in s:add_cmd_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded add_cmd for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define add_cmd.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_add_cmd = v:true


