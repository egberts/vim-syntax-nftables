" File: tunnel_expr.vim
" Directory: custom/nftables/table/chain/stmt/expr/
"
" tunnel_expr: TUNNEL tunnel_key
" tunnel_key: PATH | ID
"
" The implicit right-hand side and the relational operators are defined here
" because 'tunnel id'/'tunnel path' can start a statement (relational_expr).

" rhs / operand value
hi link   nft_tunnel_expr_rhs_string nftHL_String
syn match nft_tunnel_expr_rhs_string '\v[a-zA-Z0-9:.]{1,45}(/[0-9]{1,3})?\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_stmt,
\    nft_Error

hi link   nft_tunnel_expr_rhs_num nftHL_Integer
syn match nft_tunnel_expr_rhs_num '\v(0[xX][0-9a-fA-F]{1,8})|([0-9]{1,10})\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    @nft_c_stmt,
\    nft_Error

" relational operators
hi link   nft_tunnel_expr_relational_op_2char nftHL_Operator
syn match nft_tunnel_expr_relational_op_2char '\v(\>\=|\<\=|\!\=|\=\=)\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_expr_rhs_num,
\    nft_tunnel_expr_rhs_string,
\    nft_Error

hi link   nft_tunnel_expr_relational_op_1char nftHL_Operator
syn match nft_tunnel_expr_relational_op_1char '\v(\!|\<|\>)\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_expr_rhs_num,
\    nft_tunnel_expr_rhs_string,
\    nft_Error

hi link   nft_tunnel_expr_relational_op_keyword_in nftHL_Operator
syn match nft_tunnel_expr_relational_op_keyword_in '\vin\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_expr_rhs_num,
\    nft_tunnel_expr_rhs_string,
\    nft_Error

hi link   nft_tunnel_expr_relational_op_keyword_not nftHL_Operator
syn match nft_tunnel_expr_relational_op_keyword_not '\vnot\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_expr_relational_op_keyword_in,
\    nft_Error

" tunnel_key 'path'
hi link   nft_tunnel_expr_keyword_path nftHL_Substatement
syn match nft_tunnel_expr_keyword_path '\vpath\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    nft_tunnel_expr_rhs_num,
\    nft_tunnel_expr_rhs_string,
\    nft_tunnel_expr_relational_op_2char,
\    nft_tunnel_expr_relational_op_1char,
\    nft_tunnel_expr_relational_op_keyword_in,
\    nft_tunnel_expr_relational_op_keyword_not,
\    @nft_c_stmt,
\    nft_Error

" tunnel_key 'id'
hi link   nft_tunnel_expr_keyword_id nftHL_Substatement
syn match nft_tunnel_expr_keyword_id '\vid\ze[ \t\n;]' skipwhite contained
\ nextgroup=
\    nft_tunnel_expr_rhs_num,
\    nft_tunnel_expr_rhs_string,
\    nft_tunnel_expr_relational_op_2char,
\    nft_tunnel_expr_relational_op_1char,
\    nft_tunnel_expr_relational_op_keyword_in,
\    nft_tunnel_expr_relational_op_keyword_not,
\    @nft_c_stmt,
\    nft_Error

" tunnel_expr 'tunnel' tunnel_key
hi link   nft_tunnel_expr_keyword_tunnel nftHL_Statement
syn match nft_tunnel_expr_keyword_tunnel '\vtunnel\ze[ \t]' skipwhite contained
\ nextgroup=
\    nft_tunnel_expr_keyword_path,
\    nft_tunnel_expr_keyword_id,
\    nft_Error
