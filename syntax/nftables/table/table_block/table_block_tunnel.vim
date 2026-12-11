" File: table_block_tunnel.vim
" File: custom/nftables/table/table_block/
"
let s:table_block_tunnel_list_filepaths_semantic_early = []
let s:table_block_tunnel_list_filepaths_semantic_later = []

if exists('b:did_nftables_table_block_tunnel')
  call nftables#syntax#log('INFO', 'Skipped table_block_tunnel (already loaded for buffer: ' . bufname('%') . ')')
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
  for s:this_semantic_file in s:table_block_tunnel_list_filepaths_semantic_early
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#debug('Loading table_block_tunnel syntax ...' )


  " INSERT 'syntax match' here
  " INSERT 'syntax region' here
  " INSERT 'syntax cluster' here
  "

" ------------- BEGIN table_block 'tunnel' -------------
" table_block 'tunnel' obj_identifier '{' tunnel_block '}'
hi link   nft_add_cmd_table_block_keyword_tunnel_obj_identifier nftHL_Identifier
syn match nft_add_cmd_table_block_keyword_tunnel_obj_identifier '\v[a-zA-Z][a-zA-Z0-9_\-]{0,63}' skipwhite contained
\ nextgroup=
\    nft_tunnel_block,
\    nft_Error

hi link   nft_add_cmd_table_block_keyword_tunnel nftHL_Statement
syn match nft_add_cmd_table_block_keyword_tunnel '\vtunnel\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_add_cmd_table_block_keyword_tunnel_obj_identifier,
\    nft_Error
" ------------- END table_block 'tunnel' -------------


  for s:this_semantic_file in s:table_block_tunnel_list_filepaths_semantic_later
    call nftables#syntax#log('OK', 'Loading ' . s:this_semantic_file)
    call nftables#syntax#load(s:this_semantic_file)
    call nftables#syntax#log('OK', 'Loaded ' . s:this_semantic_file)
  endfor
  call nftables#syntax#log('INFO', 'Loaded table_block_tunnel for buffer: ' . bufname('%'))
catch
  call nftables#syntax#log('ERROR', 'Failed to define table_block_tunnel.vim: ' . v:exception . ' at line ' . line('.') . ' in ' . expand('<sfile>:t') . ' at ' . v:throwpoint)
endtry


" END OF 'syntax' statements
"

call nftables#syntax#log('OK', 'End.')

" pop off the filespec of this script from its stack for logging purpose
call nftables#syntax#pop()

" Then mark this script file as not-to-be-run-again
let b:nft_did_nftables_table_block_tunnel = v:true
