" Vim syntax file for primary_stmt_expr in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-04
" Last Change:  2026-12-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain/stmt
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         primary_stmt_expr.vim
" Directory:    syntax/nftables/table/chain/stmt/
" Included by:  syntax/nftables/table/chain/stmt.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables primary statement expression semantic element.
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

let s:primary_stmt_expr_list_filepaths_semantic_early = []
let s:primary_stmt_expr_list_filepaths_semantic_later = []

if exists('b:did_nftables_primary_stmt_expr')
  call nftables#syntax#log('INFO', 'Skipped payload_stmt_expr (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:primary_stmt_expr_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading payload_expr syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "
"*************** BEGIN primary_stmt_expr *******************************
" primary_stmt_expr includes symbol_expr (done)
" primary_stmt_expr includes integer_expr
" primary_stmt_expr includes boolean_expr
" primary_stmt_expr includes meta_expr
" primary_stmt_expr includes rt_expr
" primary_stmt_expr includes ct_expr
" primary_stmt_expr includes numgen_expr
" primary_stmt_expr includes hash_expr
" primary_stmt_expr includes payload_expr
" primary_stmt_expr includes keyword_expr
" primary_stmt_expr includes socket_expr
" primary_stmt_expr includes osf_expr
" primary_stmt_expr includes ( basic_stmt_expr )
"
" All first-order, first-encountered keywords from all the semantic actions
" above are then placed inside 'contains=' in decreasing order of length of
" its lexical token then in least-to-most permissive regex order.
"

syn cluster nft_c_primary_stmt_expr
\ contains=
\    nft_meta_expr_meta_key_unqualified_keyword_rtclassid,
\    nft_verdict_expr_keyword_continue,
\    nft_meta_expr_meta_key_unqualified_keyword_ibriport,
\    nft_meta_expr_meta_key_unqualified_keyword_iifgroup,
\    nft_meta_expr_meta_key_unqualified_keyword_obriport,
\    nft_meta_expr_meta_key_unqualified_keyword_oifgroup,
\    nft_meta_expr_meta_key_unqualified_keyword_ibrname,
\    nft_meta_expr_meta_key_unqualified_keyword_iifname,
\    nft_meta_expr_meta_key_unqualified_keyword_iiftype,
\    nft_boolean_expr_boolean_key_keyword_missing,
\    nft_meta_expr_meta_key_unqualified_keyword_nftrace,
\    nft_meta_expr_internal_string_keyword_nfproto,
\    nft_meta_expr_invalid_keyword_notrack,
\    nft_meta_expr_meta_key_unqualified_keyword_obrname,
\    nft_meta_expr_meta_key_unqualified_keyword_oifname,
\    nft_meta_expr_meta_key_unqualified_keyword_oiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_pkttype,
\    nft_payload_expr_hash_expr_keyword_symhash,
\    nft_payload_expr_udplite_hdr_expr_keyword_udplite,
\    nft_verdict_expr_keyword_accept,
\    nft_meta_expr_meta_key_unqualified_keyword_cgroup,
\    nft_boolean_expr_boolean_key_keyword_exists,
\    nft_payload_expr_geneve_hdr_expr_keyword_geneve,
\    nft_payload_expr_gretap_hdr_expr_keyword_gretap,
\    nft_payload_expr_icmp6_hdr_expr_icmp6_hdr_field_keyword_icmp6,
\    nft_chain_block_primary_expr_numgen_expr_keyword_numgen,
\    nft_stmt_reject_stmt_reject_stmt_alloc_keyword_reject,
\    nft_verdict_expr_keyword_return,
\    nft_socket_expr_keyword_socket,
\    nft_payload_expr_keyword_expr_keyword_ether,
\    nft_payload_expr_hash_expr_keyword_jhash,
\    nft_payload_expr_vxlan_hdr_expr_keyword_vxlan,
\    nft_xfrm_expr_keyword_ipsec,
\    nft_meta_expr_meta_key_unqualified_keyword_skgid,
\    nft_meta_expr_meta_key_unqualified_keyword_skuid,
\    nft_payload_expr_comp_hdr_expr_keyword_comp,
\    nft_payload_expr_dccp_hdr_expr_keyword_dccp,
\    nft_set_rhs_expr_verdict_expr_keyword_drop,
\    nft_meta_expr_invalid_keyword_flow,
\    nft_verdict_stmt_verdict_expr_keyword_goto,
\    nft_meta_expr_meta_key_unqualified_keyword_hour,
\    nft_payload_expr_icmp_hdr_expr_keyword_icmp,
\    nft_payload_expr_igmp_hdr_expr_keyword_igmp,
\    nft_verdict_stmt_verdict_expr_keyword_jump,
\    nft_meta_expr_meta_key_unqualified_keyword_mark,
\    nft_meta_expr_keyword_meta,
\    nft_payload_expr_sctp_hdr_expr_keyword_sctp,
\    nft_meta_expr_meta_key_unqualified_keyword_time,
\    nft_keyword_expr_keyword_vlan,
\    nft_keyword_expr_keyword_arp,
\    nft_meta_expr_meta_key_unqualified_keyword_cpu,
\    nft_meta_expr_meta_key_unqualified_keyword_day,
\    nft_stmt_dup_expr_keyword_dup,
\    nft_payload_expr_esp_hdr_expr_keyword_esp,
\    nft_stmt_fwd_expr_keyword_fwd,
\    nft_payload_expr_gre_hdr_expr_keyword_gre,
\    nft_meta_expr_meta_key_unqualified_keyword_iif,
\    nft_payload_expr_ip6_hdr_expr_keyword_ip6,
\    nft_meta_expr_meta_key_unqualified_keyword_oif,
\    nft_payload_expr_tcp_hdr_expr_keyword_tcp,
\    nft_payload_expr_udp_hdr_expr_keyword_udp,
\    nft_payload_expr_auth_hdr_expr_keyword_ah,
\    nft_payload_expr_ct_expr_keyword_ct,
\    nft_stmt_declarative_keyword_ip,
\    payload_expr_nft_rt_expr_keyword_rt,
\    nft_tunnel_expr_keyword_tunnel,
\    nft_payload_expr_th_hdr_expr_keyword_th,
\    nft_payload_expr_payload_raw_expr_keyword_at,
\    nft_stmt_primary_stmt_expr_symbol_expr_variable_expr,
\    nft_stmt_verdict_expr_chain_expr_variable_expr,
\    nft_stmt_primary_stmt_expr_integer_expr_num,
\    nft_stmt_primary_stmt_expr_symbol_expr_string
"*************** END primary_stmt_expr *******************************


  for s:this_semantic_file in s:primary_stmt_expr_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded payload_expr for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define primary_stmt_expr.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_primary_stmt_expr = v:true
