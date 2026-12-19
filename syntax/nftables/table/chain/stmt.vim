" Vim syntax file for stmt in nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-10-01
" Last Change:  2026-12-11
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/syntax/nftables/table/chain
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         stmt.vim
" Directory:    syntax/nftables/table/chain/
" Included by:  syntax/nftables/table/chain.vim
" Syntime:      n/a
"
" Description:
"   Vim syntax rules for the nftables statement semantic element.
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

let s:stmt_list_filepaths_semantic_early = [
\    'table/chain/stmt/expr.vim',
\    'table/chain/stmt/stmt_expr.vim',
\    'table/chain/stmt/payload_stmt.vim',
\    'table/chain/stmt/stmt_comment.vim',
\    'table/chain/stmt/stmt_counter.vim',
\    'table/chain/stmt/stmt_tunnel.vim',
\    'table/chain/stmt/stmt_devices.vim',
\    'table/chain/stmt/stmt_verdict.vim',
\    'table/chain/stmt/stmt_reject.vim',
\    'table/chain/stmt/stmt_eth.vim',
\    'table/chain/stmt/stmt_limit.vim',
\    'table/chain/stmt/stmt_meter.vim',
\    'table/chain/stmt/stmt_quota.vim',
\    'table/chain/stmt/stmt_redir.vim',
\    'table/chain/stmt/stmt_icmpv6.vim',
\    'table/chain/stmt/stmt_icmp.vim',
\    'table/chain/stmt/stmt_masq.vim',
\    'table/chain/stmt/stmt_meta.vim',
\    'table/chain/stmt/stmt_dup.vim',
\    'table/chain/stmt/stmt_fwd.vim',
\    'table/chain/stmt/stmt_ip6.vim',
\    'table/chain/stmt/stmt_log.vim',
\    'table/chain/stmt/stmt_nat.vim',
\    'table/chain/stmt/stmt_set.vim',
\    'table/chain/stmt/stmt_ct.vim',
\    'table/chain/stmt/stmt_ip.vim',
\    'table/chain/stmt/primary_stmt_expr.vim',
\    'table/chain/stmt/map_stmt_expr.vim',
\    'table/chain/stmt/chain_stmt.vim',
\    'table/chain/stmt_policy.vim',
\    'table/chain/stmt_type.vim',
\    ]
let s:stmt_list_filepaths_semantic_later = []

if exists('b:did_nftables_stmt')
  call nftables#syntax#log('INFO', 'Skipped stmt (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:stmt_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading stmt syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "


syn cluster nft_c_stmt_family_bridge
\ contains=
\    nft_meta_expr_meta_key_unqualified_keyword_rtclassid,
\    nft_verdict_expr_keyword_continue,
\    nft_meta_expr_meta_key_unqualified_keyword_ibriport,
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_meta_expr_meta_key_unqualified_keyword_iifgroup,
\    nft_meta_expr_meta_key_unqualified_keyword_obriport,
\    nft_meta_expr_meta_key_unqualified_keyword_oifgroup,
\    nft_common_block_keyword_include,
\    nft_add_cmd_rule_rule_alloc_stmt_redir_stmt_redir_stmt_alloc_keyword_redirect,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_comment_spec,
\    nft_stmt_counter_stmt_keyword_counter,
\    nft_stmt_keyword_tunnel,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_keyword_devices,
\    nft_meta_expr_meta_key_unqualified_keyword_ibrname,
\    nft_meta_expr_meta_key_unqualified_keyword_iifname,
\    nft_meta_expr_meta_key_unqualified_keyword_iiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_nftrace,
\    nft_meta_stmt_keyword_notrack,
\    nft_meta_expr_meta_key_unqualified_keyword_obrname,
\    nft_meta_expr_meta_key_unqualified_keyword_oifname,
\    nft_meta_expr_meta_key_unqualified_keyword_oiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_pkttype,
\    nft_verdict_expr_keyword_accept,
\    nft_meta_expr_meta_key_unqualified_keyword_cgroup,
\    nft_common_block_keyword_define,
\    nft_stmt_set_stmt_set_stmt_op_keyword_delete,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_policy_spec_keyword_policy,
\    nft_socket_expr_keyword_socket,
\    nft_verdict_expr_keyword_return,
\    nft_stmt_set_stmt_set_stmt_op_keyword_update,
\    nft_common_block_keyword_error,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_flags_spec_keyword_flags,
\    nft_stateful_stmt_limit_stmt_declarative_keyword_limit,
\    nft_add_cmd_rule_rule_alloc_stmt_meter_stmt_meter_stmt_alloc_keyword_meter,
\    nft_stmt_keyword_quota,
\    nft_meta_expr_meta_key_unqualified_keyword_skgid,
\    nft_meta_expr_meta_key_unqualified_keyword_skuid,
\    nft_verdict_expr_keyword_drop,
\    nft_meta_stmt_keyword_flow,
\    nft_verdict_stmt_verdict_expr_keyword_goto,
\    nft_meta_expr_meta_key_unqualified_keyword_hour,
\    nft_verdict_stmt_verdict_expr_keyword_jump,
\    nft_meta_expr_meta_key_unqualified_keyword_mark,
\    nft_meta_stmt_keyword_meta,
\    nft_stmt_nat_stmt_nat_stmt_alloc_keyword_snat,
\    nft_meta_expr_meta_key_unqualified_keyword_time,
\    nft_add_cmd_keyword_table_table_block_chain_block_hook_spec_keyword_type,
\    nft_keyword_expr_keyword_vlan,
\    nft_stmt_set_stmt_set_stmt_op_keyword_add,
\    nft_keyword_expr_keyword_arp,
\    nft_meta_expr_meta_key_unqualified_keyword_cpu,
\    nft_meta_expr_meta_key_unqualified_keyword_day,
\    nft_add_cmd_rule_rule_alloc_stmt_primary_expr_fib_expr_keyword_fib,
\    nft_stmt_declarative_keyword_ip6,
\    nft_meta_expr_meta_key_unqualified_keyword_iif,
\    nft_stmt_log_stmt_log_stmt_alloc_keyword_log,
\    nft_meta_expr_meta_key_unqualified_keyword_oif,
\    nft_stmt_keyword_ct,
\    nft_stmt_declarative_keyword_ip,
\    nft_comment_inline,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_stmt_separator,
\    nft_rule_cluster_Error


syn cluster nft_c_stmt_family_netdev
\ contains=
\    nft_add_cmd_rule_rule_alloc_stmt_masq_keyword_masquerade,
\    nft_meta_expr_meta_key_unqualified_keyword_rtclassid,
\    nft_verdict_expr_keyword_continue,
\    nft_meta_expr_meta_key_unqualified_keyword_ibriport,
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_meta_expr_meta_key_unqualified_keyword_iifgroup,
\    nft_meta_expr_meta_key_unqualified_keyword_obriport,
\    nft_meta_expr_meta_key_unqualified_keyword_oifgroup,
\    nft_common_block_keyword_include,
\    nft_add_cmd_rule_rule_alloc_stmt_redir_stmt_redir_stmt_alloc_keyword_redirect,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_comment_spec,
\    nft_stmt_counter_stmt_keyword_counter,
\    nft_stmt_keyword_tunnel,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_keyword_devices,
\    nft_meta_expr_meta_key_unqualified_keyword_ibrname,
\    nft_meta_expr_meta_key_unqualified_keyword_iifname,
\    nft_meta_expr_meta_key_unqualified_keyword_iiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_nftrace,
\    nft_meta_stmt_keyword_notrack,
\    nft_meta_expr_meta_key_unqualified_keyword_obrname,
\    nft_meta_expr_meta_key_unqualified_keyword_oifname,
\    nft_meta_expr_meta_key_unqualified_keyword_oiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_pkttype,
\    nft_base_cmd_add_cmd_keyword_secmark,
\    nft_verdict_expr_keyword_accept,
\    nft_meta_expr_meta_key_unqualified_keyword_cgroup,
\    nft_common_block_keyword_define,
\    nft_stmt_set_stmt_set_stmt_op_keyword_delete,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_policy_spec_keyword_policy,
\    nft_stmt_reject_stmt_reject_stmt_alloc_keyword_reject,
\    nft_verdict_expr_keyword_return,
\    nft_socket_expr_keyword_socket,
\    nft_stmt_set_stmt_set_stmt_op_keyword_update,
\    nft_common_block_keyword_error,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_flags_spec_keyword_flags,
\    nft_stmt_keyword_limit,
\    nft_add_cmd_rule_rule_alloc_stmt_meter_stmt_meter_stmt_alloc_keyword_meter,
\    nft_stmt_keyword_quota,
\    nft_meta_expr_meta_key_unqualified_keyword_skgid,
\    nft_meta_expr_meta_key_unqualified_keyword_skuid,
\    nft_verdict_expr_keyword_drop,
\    nft_verdict_stmt_verdict_expr_keyword_goto,
\    nft_meta_expr_meta_key_unqualified_keyword_hour,
\    nft_verdict_stmt_verdict_expr_keyword_jump,
\    nft_meta_expr_meta_key_unqualified_keyword_mark,
\    nft_meta_stmt_keyword_meta,
\    nft_meta_expr_meta_key_unqualified_keyword_time,
\    nft_add_cmd_keyword_table_table_block_chain_block_hook_spec_keyword_type,
\    nft_keyword_expr_keyword_vlan,
\    nft_stmt_set_stmt_set_stmt_op_keyword_add,
\    nft_meta_expr_meta_key_unqualified_keyword_cpu,
\    nft_meta_expr_meta_key_unqualified_keyword_day,
\    nft_stmt_dup_stmt_keyword_dup,
\    nft_add_cmd_rule_rule_alloc_stmt_primary_expr_fib_expr_keyword_fib,
\    nft_stmt_fwd_stmt_keyword_fwd,
\    nft_meta_expr_meta_key_unqualified_keyword_iif,
\    nft_stmt_log_stmt_log_stmt_alloc_keyword_log,
\    nft_meta_expr_meta_key_unqualified_keyword_oif,
\    nft_comment_inline,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_stmt_separator,
\    nft_rule_cluster_Error


syn cluster nft_c_stmt_family_inet
\ contains=
\    nft_add_cmd_rule_rule_alloc_stmt_masq_keyword_masquerade,
\    nft_meta_expr_meta_key_unqualified_keyword_rtclassid,
\    nft_verdict_expr_keyword_continue,
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_meta_expr_meta_key_unqualified_keyword_iifgroup,
\    nft_meta_expr_meta_key_unqualified_keyword_oifgroup,
\    nft_common_block_keyword_include,
\    nft_add_cmd_rule_rule_alloc_stmt_redir_stmt_redir_stmt_alloc_keyword_redirect,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_comment_spec,
\    nft_stmt_counter_stmt_keyword_counter,
\    nft_stmt_keyword_tunnel,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_keyword_devices,
\    nft_meta_expr_meta_key_unqualified_keyword_iifname,
\    nft_meta_expr_meta_key_unqualified_keyword_iiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_nftrace,
\    nft_meta_stmt_keyword_notrack,
\    nft_meta_expr_meta_key_unqualified_keyword_oifname,
\    nft_meta_expr_meta_key_unqualified_keyword_oiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_pkttype,
\    nft_verdict_expr_keyword_accept,
\    nft_meta_expr_meta_key_unqualified_keyword_cgroup,
\    nft_common_block_keyword_define,
\    nft_stmt_set_stmt_set_stmt_op_keyword_delete,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_policy_spec_keyword_policy,
\    nft_socket_expr_keyword_socket,
\    nft_verdict_expr_keyword_return,
\    nft_stmt_set_stmt_set_stmt_op_keyword_update,
\    nft_common_block_keyword_error,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_flags_spec_keyword_flags,
\    nft_xfrm_expr_keyword_ipsec,
\    nft_stateful_stmt_limit_stmt_declarative_keyword_limit,
\    nft_add_cmd_rule_rule_alloc_stmt_meter_stmt_meter_stmt_alloc_keyword_meter,
\    nft_stmt_keyword_quota,
\    nft_meta_expr_meta_key_unqualified_keyword_skgid,
\    nft_meta_expr_meta_key_unqualified_keyword_skuid,
\    nft_stmt_nat_stmt_nat_stmt_alloc_keyword_dnat,
\    nft_verdict_expr_keyword_drop,
\    nft_meta_stmt_keyword_flow,
\    nft_verdict_stmt_verdict_expr_keyword_goto,
\    nft_meta_expr_meta_key_unqualified_keyword_hour,
\    nft_verdict_stmt_verdict_expr_keyword_jump,
\    nft_meta_expr_meta_key_unqualified_keyword_mark,
\    nft_meta_stmt_keyword_meta,
\    nft_stmt_nat_stmt_nat_stmt_alloc_keyword_snat,
\    nft_meta_expr_meta_key_unqualified_keyword_time,
\    nft_add_cmd_keyword_table_table_block_chain_block_hook_spec_keyword_type,
\    nft_stmt_set_stmt_set_stmt_op_keyword_add,
\    nft_keyword_expr_keyword_arp,
\    nft_meta_expr_meta_key_unqualified_keyword_cpu,
\    nft_meta_expr_meta_key_unqualified_keyword_day,
\    nft_add_cmd_rule_rule_alloc_stmt_primary_expr_fib_expr_keyword_fib,
\    nft_meta_expr_meta_key_unqualified_keyword_iif,
\    nft_stmt_declarative_keyword_ip6,
\    nft_stmt_log_stmt_log_stmt_alloc_keyword_log,
\    nft_meta_expr_meta_key_unqualified_keyword_oif,
\    nft_payload_expr_tcp_hdr_expr_keyword_tcp,
\    nft_payload_expr_udp_hdr_expr_keyword_udp,
\    nft_stmt_keyword_ct,
\    nft_stmt_declarative_keyword_ip,
\    nft_comment_inline,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_stmt_separator,
\    nft_rule_cluster_Error


syn cluster nft_c_stmt_family_arp
\ contains=
\    nft_add_cmd_rule_rule_alloc_stmt_masq_keyword_masquerade,
\    nft_meta_expr_meta_key_unqualified_keyword_rtclassid,
\    nft_verdict_expr_keyword_continue,
\    nft_meta_expr_meta_key_unqualified_keyword_ibriport,
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_meta_expr_meta_key_unqualified_keyword_iifgroup,
\    nft_meta_expr_meta_key_unqualified_keyword_obriport,
\    nft_meta_expr_meta_key_unqualified_keyword_oifgroup,
\    nft_common_block_keyword_include,
\    nft_add_cmd_rule_rule_alloc_stmt_redir_stmt_redir_stmt_alloc_keyword_redirect,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_comment_spec,
\    nft_stmt_counter_stmt_keyword_counter,
\    nft_stmt_keyword_tunnel,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_keyword_devices,
\    nft_meta_expr_meta_key_unqualified_keyword_ibrname,
\    nft_meta_expr_meta_key_unqualified_keyword_iifname,
\    nft_meta_expr_meta_key_unqualified_keyword_iiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_nftrace,
\    nft_meta_stmt_keyword_notrack,
\    nft_meta_expr_meta_key_unqualified_keyword_obrname,
\    nft_meta_expr_meta_key_unqualified_keyword_oifname,
\    nft_meta_expr_meta_key_unqualified_keyword_oiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_pkttype,
\    nft_verdict_expr_keyword_accept,
\    nft_meta_expr_meta_key_unqualified_keyword_cgroup,
\    nft_common_block_keyword_define,
\    nft_stmt_set_stmt_set_stmt_op_keyword_delete,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_policy_spec_keyword_policy,
\    nft_verdict_expr_keyword_return,
\    nft_socket_expr_keyword_socket,
\    nft_stmt_set_stmt_set_stmt_op_keyword_update,
\    nft_common_block_keyword_error,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_flags_spec_keyword_flags,
\    nft_xfrm_expr_keyword_ipsec,
\    nft_stateful_stmt_limit_stmt_declarative_keyword_limit,
\    nft_add_cmd_rule_rule_alloc_stmt_meter_stmt_meter_stmt_alloc_keyword_meter,
\    nft_stmt_keyword_quota,
\    nft_meta_expr_meta_key_unqualified_keyword_skgid,
\    nft_meta_expr_meta_key_unqualified_keyword_skuid,
\    nft_stmt_nat_stmt_nat_stmt_alloc_keyword_dnat,
\    nft_verdict_expr_keyword_drop,
\    nft_meta_stmt_keyword_flow,
\    nft_verdict_stmt_verdict_expr_keyword_goto,
\    nft_meta_expr_meta_key_unqualified_keyword_hour,
\    nft_verdict_stmt_verdict_expr_keyword_jump,
\    nft_meta_expr_meta_key_unqualified_keyword_mark,
\    nft_meta_stmt_keyword_meta,
\    nft_stmt_nat_stmt_nat_stmt_alloc_keyword_snat,
\    nft_meta_expr_meta_key_unqualified_keyword_time,
\    nft_add_cmd_keyword_table_table_block_chain_block_hook_spec_keyword_type,
\    nft_keyword_expr_keyword_vlan,
\    nft_stmt_set_stmt_set_stmt_op_keyword_add,
\    nft_keyword_expr_keyword_arp,
\    nft_meta_expr_meta_key_unqualified_keyword_cpu,
\    nft_meta_expr_meta_key_unqualified_keyword_day,
\    nft_add_cmd_rule_rule_alloc_stmt_primary_expr_fib_expr_keyword_fib,
\    nft_meta_expr_meta_key_unqualified_keyword_iif,
\    nft_stmt_declarative_keyword_ip6,
\    nft_stmt_log_stmt_log_stmt_alloc_keyword_log,
\    nft_meta_expr_meta_key_unqualified_keyword_oif,
\    nft_payload_expr_tcp_hdr_expr_keyword_tcp,
\    nft_payload_expr_udp_hdr_expr_keyword_udp,
\    nft_stmt_keyword_ct,
\    nft_stmt_declarative_keyword_ip,
\    nft_comment_inline,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_stmt_separator,
\    nft_rule_cluster_Error

syn cluster nft_c_stmt_family_ip6
\ contains=
\    nft_add_cmd_rule_rule_alloc_stmt_masq_keyword_masquerade,
\    nft_meta_expr_meta_key_unqualified_keyword_rtclassid,
\    nft_verdict_expr_keyword_continue,
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_meta_expr_meta_key_unqualified_keyword_iifgroup,
\    nft_meta_expr_meta_key_unqualified_keyword_oifgroup,
\    nft_common_block_keyword_include,
\    nft_add_cmd_rule_rule_alloc_stmt_redir_stmt_redir_stmt_alloc_keyword_redirect,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_comment_spec,
\    nft_stmt_counter_stmt_keyword_counter,
\    nft_stmt_keyword_tunnel,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_keyword_devices,
\    nft_meta_expr_meta_key_unqualified_keyword_iifname,
\    nft_meta_expr_meta_key_unqualified_keyword_iiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_nftrace,
\    nft_meta_stmt_keyword_notrack,
\    nft_meta_expr_meta_key_unqualified_keyword_oifname,
\    nft_meta_expr_meta_key_unqualified_keyword_oiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_pkttype,
\    nft_verdict_expr_keyword_accept,
\    nft_meta_expr_meta_key_unqualified_keyword_cgroup,
\    nft_common_block_keyword_define,
\    nft_stmt_set_stmt_set_stmt_op_keyword_delete,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_policy_spec_keyword_policy,
\    nft_verdict_expr_keyword_return,
\    nft_socket_expr_keyword_socket,
\    nft_stmt_set_stmt_set_stmt_op_keyword_update,
\    nft_common_block_keyword_error,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_flags_spec_keyword_flags,
\    nft_xfrm_expr_keyword_ipsec,
\    nft_stateful_stmt_limit_stmt_declarative_keyword_limit,
\    nft_add_cmd_rule_rule_alloc_stmt_meter_stmt_meter_stmt_alloc_keyword_meter,
\    nft_stmt_keyword_quota,
\    nft_meta_expr_meta_key_unqualified_keyword_skgid,
\    nft_meta_expr_meta_key_unqualified_keyword_skuid,
\    nft_stmt_nat_stmt_nat_stmt_alloc_keyword_dnat,
\    nft_verdict_expr_keyword_drop,
\    nft_meta_stmt_keyword_flow,
\    nft_verdict_stmt_verdict_expr_keyword_goto,
\    nft_meta_expr_meta_key_unqualified_keyword_hour,
\    nft_verdict_stmt_verdict_expr_keyword_jump,
\    nft_meta_expr_meta_key_unqualified_keyword_mark,
\    nft_meta_stmt_keyword_meta,
\    nft_stmt_nat_stmt_nat_stmt_alloc_keyword_snat,
\    nft_meta_expr_meta_key_unqualified_keyword_time,
\    nft_add_cmd_keyword_table_table_block_chain_block_hook_spec_keyword_type,
\    nft_stmt_set_stmt_set_stmt_op_keyword_add,
\    nft_keyword_expr_keyword_arp,
\    nft_meta_expr_meta_key_unqualified_keyword_cpu,
\    nft_meta_expr_meta_key_unqualified_keyword_day,
\    nft_add_cmd_rule_rule_alloc_stmt_primary_expr_fib_expr_keyword_fib,
\    nft_meta_expr_meta_key_unqualified_keyword_iif,
\    nft_stmt_log_stmt_log_stmt_alloc_keyword_log,
\    nft_meta_expr_meta_key_unqualified_keyword_oif,
\    nft_payload_expr_tcp_hdr_expr_keyword_tcp,
\    nft_payload_expr_udp_hdr_expr_keyword_udp,
\    nft_stmt_keyword_ct,
\    nft_stmt_declarative_keyword_ip6,
\    nft_comment_inline,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_stmt_separator,
\    nft_rule_cluster_Error

syn cluster nft_c_stmt_family_ip
\ contains=
\    nft_add_cmd_rule_rule_alloc_stmt_masq_keyword_masquerade,
\    nft_meta_expr_meta_key_unqualified_keyword_rtclassid,
\    nft_verdict_expr_keyword_continue,
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_meta_expr_meta_key_unqualified_keyword_iifgroup,
\    nft_meta_expr_meta_key_unqualified_keyword_oifgroup,
\    nft_common_block_keyword_include,
\    nft_add_cmd_rule_rule_alloc_stmt_redir_stmt_redir_stmt_alloc_keyword_redirect,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_comment_spec,
\    nft_stmt_counter_stmt_keyword_counter,
\    nft_stmt_keyword_tunnel,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_keyword_devices,
\    nft_meta_expr_meta_key_unqualified_keyword_iifname,
\    nft_meta_expr_meta_key_unqualified_keyword_iiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_nftrace,
\    nft_meta_stmt_keyword_notrack,
\    nft_meta_expr_meta_key_unqualified_keyword_oifname,
\    nft_meta_expr_meta_key_unqualified_keyword_oiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_pkttype,
\    nft_verdict_expr_keyword_accept,
\    nft_meta_expr_meta_key_unqualified_keyword_cgroup,
\    nft_common_block_keyword_define,
\    nft_stmt_set_stmt_set_stmt_op_keyword_delete,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_policy_spec_keyword_policy,
\    nft_socket_expr_keyword_socket,
\    nft_verdict_expr_keyword_return,
\    nft_stmt_set_stmt_set_stmt_op_keyword_update,
\    nft_common_block_keyword_error,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_flags_spec_keyword_flags,
\    nft_xfrm_expr_keyword_ipsec,
\    nft_stateful_stmt_limit_stmt_declarative_keyword_limit,
\    nft_add_cmd_rule_rule_alloc_stmt_meter_stmt_meter_stmt_alloc_keyword_meter,
\    nft_stmt_keyword_quota,
\    nft_meta_expr_meta_key_unqualified_keyword_skgid,
\    nft_meta_expr_meta_key_unqualified_keyword_skuid,
\    nft_stmt_nat_stmt_nat_stmt_alloc_keyword_dnat,
\    nft_verdict_expr_keyword_drop,
\    nft_meta_stmt_keyword_flow,
\    nft_verdict_stmt_verdict_expr_keyword_goto,
\    nft_meta_expr_meta_key_unqualified_keyword_hour,
\    nft_verdict_stmt_verdict_expr_keyword_jump,
\    nft_meta_expr_meta_key_unqualified_keyword_mark,
\    nft_meta_stmt_keyword_meta,
\    nft_stmt_nat_stmt_nat_stmt_alloc_keyword_snat,
\    nft_meta_expr_meta_key_unqualified_keyword_time,
\    nft_add_cmd_keyword_table_table_block_chain_block_hook_spec_keyword_type,
\    nft_stmt_set_stmt_set_stmt_op_keyword_add,
\    nft_keyword_expr_keyword_arp,
\    nft_meta_expr_meta_key_unqualified_keyword_cpu,
\    nft_meta_expr_meta_key_unqualified_keyword_day,
\    nft_add_cmd_rule_rule_alloc_stmt_primary_expr_fib_expr_keyword_fib,
\    nft_meta_expr_meta_key_unqualified_keyword_iif,
\    nft_stmt_log_stmt_log_stmt_alloc_keyword_log,
\    nft_meta_expr_meta_key_unqualified_keyword_oif,
\    nft_payload_expr_tcp_hdr_expr_keyword_tcp,
\    nft_payload_expr_udp_hdr_expr_keyword_udp,
\    nft_stmt_keyword_ct,
\    nft_stmt_declarative_keyword_ip,
\    nft_comment_inline,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_stmt_separator,
\    nft_rule_cluster_Error


syn cluster nft_c_stmt
\ contains=
\    nft_add_cmd_rule_rule_alloc_stmt_masq_keyword_masquerade,
\    nft_meta_expr_meta_key_unqualified_keyword_rtclassid,
\    nft_verdict_expr_keyword_continue,
\    nft_meta_expr_meta_key_unqualified_keyword_ibriport,
\    nft_common_block_keyword_redefine,
\    nft_common_block_keyword_undefine,
\    nft_meta_expr_meta_key_unqualified_keyword_iifgroup,
\    nft_meta_expr_meta_key_unqualified_keyword_obriport,
\    nft_meta_expr_meta_key_unqualified_keyword_oifgroup,
\    nft_common_block_keyword_include,
\    nft_add_cmd_rule_rule_alloc_stmt_redir_stmt_redir_stmt_alloc_keyword_redirect,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_comment_spec,
\    nft_stmt_counter_stmt_keyword_counter,
\    nft_stmt_keyword_tunnel,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_keyword_devices,
\    nft_meta_expr_meta_key_unqualified_keyword_ibrname,
\    nft_meta_expr_meta_key_unqualified_keyword_iifname,
\    nft_meta_expr_meta_key_unqualified_keyword_iiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_nftrace,
\    nft_meta_stmt_keyword_notrack,
\    nft_meta_expr_meta_key_unqualified_keyword_obrname,
\    nft_meta_expr_meta_key_unqualified_keyword_oifname,
\    nft_meta_expr_meta_key_unqualified_keyword_oiftype,
\    nft_meta_expr_meta_key_unqualified_keyword_pkttype,
\    nft_meta_expr_meta_key_qualified_keyword_secmark,
\    nft_verdict_expr_keyword_accept,
\    nft_meta_expr_meta_key_unqualified_keyword_cgroup,
\    nft_common_block_keyword_define,
\    nft_stmt_set_stmt_set_stmt_op_keyword_delete,
\    nft_payload_expr_icmp6_hdr_expr_icmp6_hdr_field_keyword_icmp6,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_policy_spec_keyword_policy,
\    nft_meta_expr_meta_key_qualified_keyword_random,
\    nft_stmt_reject_stmt_reject_stmt_alloc_keyword_reject,
\    nft_verdict_expr_keyword_return,
\    nft_socket_expr_keyword_socket,
\    nft_stmt_set_stmt_set_stmt_op_keyword_update,
\    nft_common_block_keyword_error,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_flags_spec_keyword_flags,
\    nft_xfrm_expr_keyword_ipsec,
\    nft_stmt_keyword_limit,
\    nft_add_cmd_rule_rule_alloc_stmt_meter_stmt_meter_stmt_alloc_keyword_meter,
\    nft_stmt_keyword_quota,
\    nft_meta_expr_meta_key_unqualified_keyword_skgid,
\    nft_meta_expr_meta_key_unqualified_keyword_skuid,
\    nft_stmt_nat_stmt_nat_stmt_alloc_keyword_dnat,
\    nft_verdict_expr_keyword_drop,
\    nft_meta_stmt_keyword_flow,
\    nft_verdict_stmt_verdict_expr_keyword_goto,
\    nft_meta_expr_meta_key_unqualified_keyword_hour,
\    nft_payload_expr_icmp_hdr_expr_keyword_icmp,
\    nft_verdict_stmt_verdict_expr_keyword_jump,
\    nft_meta_expr_meta_key_unqualified_keyword_mark,
\    nft_meta_stmt_keyword_meta,
\    nft_stmt_nat_stmt_nat_stmt_alloc_keyword_snat,
\    nft_meta_expr_meta_key_unqualified_keyword_time,
\    nft_add_cmd_keyword_table_table_block_chain_block_hook_spec_keyword_type,
\    nft_keyword_expr_keyword_vlan,
\    nft_stmt_set_stmt_set_stmt_op_keyword_add,
\    nft_keyword_expr_keyword_arp,
\    nft_meta_expr_meta_key_unqualified_keyword_cpu,
\    nft_meta_expr_meta_key_unqualified_keyword_day,
\    nft_stmt_dup_stmt_keyword_dup,
\    nft_add_cmd_rule_rule_alloc_stmt_primary_expr_fib_expr_keyword_fib,
\    nft_stmt_fwd_stmt_keyword_fwd,
\    nft_meta_expr_meta_key_unqualified_keyword_iif,
\    nft_stmt_declarative_keyword_ip6,
\    nft_stmt_log_stmt_log_stmt_alloc_keyword_log,
\    nft_meta_expr_meta_key_unqualified_keyword_oif,
\    nft_payload_expr_tcp_hdr_expr_keyword_tcp,
\    nft_payload_expr_udp_hdr_expr_keyword_udp,
\    nft_stmt_keyword_ct,
\    nft_stmt_declarative_keyword_ip,
\    nft_comment_inline,
\    nft_add_cmd_keyword_table_table_block_chain_chain_block_stmt_separator,
\    nft_rule_cluster_Error

  for s:this_semantic_file in s:stmt_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded stmt for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define stmt.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_stmt = v:true
