" Vim autoload helpers for nftables configuration file
" Language:     nftables configuration file
" Maintainer:   egberts <egberts@github.com>
" Revision:     1.1
" Initial Date: 2025-09-24
" Last Change:  2026-05-08
" Filenames:    nftables.conf, *.nft
" Location:     https://github.com/egberts/vim-syntax-nftables/autoload/nftables
" License:      MIT license
" Bug Report:   https://github.com/egberts/vim-syntax-nftables/issues
" File:         syntax.vim
" Directory:    autoload/nftables/
" Included by:  n/a (Vim autoload)
" Syntime:      n/a
"
" Description:
"   Shared syntax loader, stack, and logging helpers for the nftables syntax tree.
"
" Warnings:
"   - Use `abort` in public functions and keep them side-effect free.
"
" Vim Developer Notes:
"   - Prefix public functions with `nftables#syntax#`.
"

" ~/.vim/autoload/nftables/syntax.vim
if !exists('g:nft_stack_filepath_scripts')
  let g:nft_stack_filepath_scripts = []
endif

if get(g:, 'nft_debug', '') == 1
  echomsg '[~/.vim/autoload/nftables/syntax.vim] Begin'
endif

" Initialize stack if not exists
if !exists('g:nft_stack_filepath_scripts')
  " stack only holds parent directory name, '/', and filename (without filetype)
  let g:nft_stack_filepath_scripts = []
endif

" Store script filename (without extension) in snake_case
"let s:script_name = substitute(expand('<sfile>:t:r'), '-', '_', 'g')
" Store parent directory name
let s:this_script_filename = fnamemodify(expand('<sfile>:p'), ':r')
" echom 'autoload/nftables/syntax.cim: s:this_script_filename: ' . s:this_script_filename


"let s:script_file_name = s:script_dir . '/' . s:script_name
"""""""""""""let g:nft_current_script_file_name = s:script_file_name
" Mmmmm peek
" echo 'script_name is ' . s:script_name
" echo 'script_dir is ' . s:script_dir

"" function! nftables#syntax#push(filespec) abort
""   " echom 'a:filespec: ' . a:filespec
""   let l:current_dirname = fnamemodify(a:filespec, ':p:h:t')
""   " echom 'l:current_dirname: ' . l:current_dirname
""   let l:current_filename = fnamemodify(a:filespec, ':p:t')
""   " echom 'l:current_filename: ' . l:current_filename
""   let g:nft_current_script_file_name = l:current_dirname . '/' . l:current_filename
""   " echom 'nftables#syntax#push: g:nft_current_script_file_name: ' . g:nft_current_script_file_name
""   call add(g:nft_stack_filepath_scripts, g:nft_current_script_file_name)
"" endfunction

function! nftables#syntax#push(filespec) abort
  " echom 'a:filespec: ' . a:filespec
  let l:current_dirname = fnamemodify(a:filespec, ':p:h:t')
  " echom 'l:current_dirname: ' . l:current_dirname
  let l:current_filename = fnamemodify(a:filespec, ':p:t')
  " echom 'l:current_filename: ' . l:current_filename
  let g:nft_current_script_file_name = l:current_dirname . '/' . l:current_filename
  " echom 'nftables#syntax#push: g:nft_current_script_file_name: ' . g:nft_current_script_file_name
  call add(g:nft_stack_filepath_scripts, g:nft_current_script_file_name)
endfunction

"" function! nftables#syntax#pop() abort
""   let l:popped_file_name = ''
""   if !empty(g:nft_stack_filepath_scripts)
""     let l:popped_file_name = remove(g:nft_stack_filepath_scripts, -1)
""   endif
""   let g:nft_current_script_file_name = g:nft_stack_filepath_scripts[-1]
"" endfunction
function! nftables#syntax#pop() abort
  let l:popped_file_name = ''
  if !empty(g:nft_stack_filepath_scripts)
    let l:popped_file_name = remove(g:nft_stack_filepath_scripts, -1)
  endif

  " Safely set current file name
  if !empty(g:nft_stack_filepath_scripts)
    let g:nft_current_script_file_name = g:nft_stack_filepath_scripts[-1]
  else
    let g:nft_current_script_file_name = ''
  endif

  return l:popped_file_name
endfunction

function! nftables#syntax#peek() abort
  if empty(g:nft_stack_filepath_scripts)
    return v:null
  endif
  return g:nft_stack_filepath_scripts[-1]
endfunction

function! s:FormatThrowpoint(throwpoint) abort
  let l:parts = split(a:throwpoint, '[[:space:]\[\]]\+')
  let l:pretty = ''
  for part in l:parts
    if part =~# '\.vim' || part =~# '\v^\d+$'
      let l:pretty .= (l:pretty ==# '' ? '' : ' -> ') . part
    endif
  endfor
  return l:pretty ==# '' ? a:throwpoint : l:pretty
endfunction


function! nftables#syntax#extract_until_bracket(str) abort
  let l:end = match(a:str, '\]')
  if l:end == -1
    return a:str
  endif
  return strpart(a:str, 0, l:end + 1)
endfunction


function! nftables#syntax#extract_until_last_periods(str) abort
  let l:end = match(a:str, '\.\.')
  if l:end == -1
    return a:str
  endif
  return strpart(a:str, 0, l:end + 1)
endfunction

function! nftables#syntax#extract_after_last_function(str) abort
  let l:last_function = strridx(a:str, 'function')
  if l:last_function == -1
    return a:str
  endif
  let l:start = l:last_function + len('function') + 1 " Skip 'function ' (note the space)
  return strpart(a:str, l:start)
endfunction

function! nftables#syntax#check_syntax_group(group_name) abort
  " Check if syntax group is defined using :syntax list
  redir => l:output
  silent! execute 'syntax list ' . a:group_name
  redir END
  if l:output =~# 'No Syntax items defined for ' . a:group_name
    call nftables#syntax#log('ERROR', 'Syntax group not defined: ' . a:group_name)
    return 0
  endif
  call nftables#syntax#log('INFO', 'Syntax group exists: ' . a:group_name)
  return 1
endfunction

function! nftables#syntax#check_highlight_name(group_name) abort
  " Check if highlight group is defined using synID
  let l:syn_id = synIDtrans(synID(a:group_name, 0, 1))
  if l:syn_id == 0
    call nftables#syntax#log('ERROR', 'Highlight group not defined: ' . a:group_name)
    return 0
  endif
  call nftables#syntax#log('INFO', 'Highlight group exists: ' . a:group_name)
  return 1
endfunction

function! nftables#syntax#get_caller_info() abort
  let l:script = get(g:, 'nft_current_script_file_name', '')

  if l:script !=# ''
    return l:script
  endif

  if exists('v:throwpoint') && v:throwpoint !=# ''
    let l:parts = split(v:throwpoint, '\.\.')
    for l:part in l:parts
      if l:part =~# 'script \S*\.vim'
        let l:file = matchstr(l:part, '\S*\.vim')
        return fnamemodify(l:file, 'p:h:t:r')
      endif
    endfor
  endif

  return '<unknown>'
endfunction

"" function! nftables#syntax#get_caller_info() abort
""   " Use g:nft_current_script_file_name if set, else parse v:throwpoint or fallback to <sfile>
""   if exists('g:nft_current_script_file_name') && g:nft_current_script_file_name !=# ''
""     " echom '#get_caller_info() g:nft_current_script_file_name: ' . g:nft_current_script_file_name
""     let l:script_file = g:nft_current_script_file_name
""   elseif exists('v:throwpoint') && v:throwpoint !=# ''
""     " echom '#get_caller_info() g:nft_current_script_file_name DOES NOT EXIST'
""     let l:parts = split(v:throwpoint, '\.\.')
""     for l:part in l:parts
""       if l:part =~# 'script \S*\.vim'
""         let l:script_file = matchstr(l:part, '\S*\.vim')
""         return fnamemodify(l:script_file, 'p:h:t:r')
""       endif
""     endfor
""     let l:script_file = expand('<sfile>:p:h:t:r')
""   else
""     " echom '#get_caller_info() g:nft_current_script_file_name and throwback DOES NOT EXIST'
""     let l:script_file = g:nft_current_script_file_name
""   endif
""   " echom '#get_caller_info(): script_file: ' . script_file
""   return script_file
"" endfunction

function! nftables#syntax#log(level, msg) abort
  let l:caller_info = nftables#syntax#get_caller_info()
  if a:level ==# 'OK'
    if get(g:, 'nft_debug', '') >= 3
      return
    endif
    echohl Directory
  elseif a:level ==# 'INFO'
    if get(g:, 'nft_debug', '') >= 4
      return
    endif
    echohl Comment
  elseif a:level ==# 'ERROR'
    if get(g:, 'nft_debug', '') >= 5
      return
    endif
    echohl ErrorMsg
  else
    echohl None
  endif
  echomsg '[' . l:caller_info .'][' . a:level . '] ' . a:msg
  echohl None
endfunction

function! nftables#syntax#debug(msg) abort
  if get(g:, 'nft_debug', '') == 1
    let l:caller_info = nftables#syntax#get_caller_info()
    """"" echom 'l:caller_info: ' . string(l:caller_info)
    let l:msg_throwpoint = s:FormatThrowpoint(v:throwpoint)
    if l:msg_throwpoint
      let l:throwpoint_str = ' at ' . l:msg_throwpoint
    endif
    echomsg '[' . l:caller_info . '][debug] ' . a:msg . msg_throwpoint
  endif
endfunction

function! nftables#syntax#load(file) abort
  call nftables#syntax#debug('nftables#syntax#LOAD(' . a:file . ')')
  call nftables#syntax#push(s:this_script_filename)
  if !exists('g:nft_nftables_syntax_dirpath_custom_nftables')
    call nftables#syntax#log('ERROR', 'g:nft_nftables_syntax_dirpath_custom_nftables is not defined.')
    call nftables#syntax#pop()
    return
  endif
  let l:filepath = g:nft_nftables_syntax_dirpath_custom_nftables . '/' . a:file
  if !filereadable(l:filepath)
    call nftables#syntax#log('ERROR', 'File is not readable or not found: ' . l:filepath . ' at ' . s:FormatThrowpoint(v:throwpoint))
    call nftables#syntax#pop()
    return
  endif
  let s:nft_did_name_constructed = substitute(a:file, '\.vim$', '', '')
  " echom 's:nft_did_name_constructed: ' . s:nft_did_name_constructed
  let s:nft_did_name_normalized = 'b:did_nftables_' . substitute(s:nft_did_name_constructed, '/', '_', 'g')
  " echom 's:nft_did_name_normalized: ' . s:nft_did_name_normalized
  if exists(s:nft_did_name_normalized)
    call nftables#syntax#log('INFO', 'Skipped ' . a:file . ' (already loaded for buffer: ' . bufname('%') . ')')
    call nftables#syntax#pop()
    return
  endif
  call nftables#syntax#debug('g:nft_nftables_syntax_dirpath_custom_nftables: ' . g:nft_nftables_syntax_dirpath_custom_nftables)
  try
    let l:current_buf = bufnr('%')
    execute 'buffer ' . l:current_buf
    try
        execute 'source ' . fnameescape(l:filepath)
        let {s:nft_did_name_normalized} = v:true
    catch
        call nftables#syntax#log('ERROR', 'Failed to source ' . a:file . ': ' . v:exception . ' (' . v:throwpoint . ')')
    endtry
    let {s:nft_did_name_normalized} = v:true
    call nftables#syntax#debug('Loaded ' . a:file . ' for buffer: ' . bufname('%'))
  catch
    let l:throwpoint_stack = matchstr(v:throwpoint, '.*\ze: Vim(let):E461')  " Extract stack before error
    let l:func_name = nftables#syntax#extract_until_last_periods(l:throwpoint_stack)
    call nftables#syntax#log('ERROR', 'Failed to source ' . a:file . ': ' . v:exception . ' in ' . l:func_name)
  endtry
  call nftables#syntax#pop()
endfunction

function! nftables#syntax#define_match(group_name, contains_list, nextgroup_list, pattern, highlight_link, ...) abort
  let l:opts = get(a:000, 0, {})
  " echomsg 'a:group_name ' . a:group_name
  " echomsg 'g:nft_stack_filepath_scripts ' . string(g:nft_stack_filepath_scripts)
  " echomsg 'a:contains_list ' . string(a:contains_list)
  " echomsg 'a:nextgroup_list ' . string(a:nextgroup_list)
  " echomsg 'a:pattern ' . a:pattern
  " echomsg 'a:highlight_link ' . a:highlight_link
  " echomsg 'l:options ' . string(opts)
  call nftables#syntax#push(s:this_script_filename)
  "echom 'Peek: ' . nftables#syntax#peek()
  let l:child_group_name = a:group_name
  " echomsg 'l:child_group_name ' . l:child_group_name
  let l:escaped_pattern = substitute(a:pattern, '"', '\\"', 'g')
  " echomsg 'l:escaped_pattern ' . l:escaped_pattern
  let l:cmd = 'syn match ' . l:child_group_name . ' ' . string(l:escaped_pattern)
  " echomsg 'l:cmd:  ' . l:cmd
  if !empty(a:contains_list)
    " echomsg 'a:contains_list ' . string(a:contains_list)
    let l:cmd .= ' contains=' . join(a:contains_list, ',')
    " echomsg 'l:cmd (result) ' . l:cmd
  endif
  " echomsg 'l:cmd ' . l:cmd
  if !empty(a:nextgroup_list)
    " echomsg 'a:contains_list ' . string(a:contains_list)
    let l:cmd .= ' nextgroup=' . join(a:nextgroup_list, ',')
    " echomsg 'l:cmd (result) ' . l:cmd
  endif
  " echomsg 'l:cmd ' . l:cmd
  if !empty(l:opts)
    if has_key(l:opts, 'skipwhite')
      let l:cmd .= ' skipwhite'
    endif
    " echomsg 'l:cmd ' . l:cmd
    if has_key(l:opts, 'contained')
      let l:cmd .= ' contained'
    endif
    " echomsg 'l:cmd ' . l:cmd
  else
    " echomsg 'l:cmd (final logic) ' . l:cmd
    " default option is 'skipwhite,contained'
    let l:cmd .= ' skipwhite contained'
  endif
  try
    execute l:cmd
    call nftables#syntax#debug('autoload/syntax.vim: done "syntax match"')
    if !empty(a:highlight_link)
      call nftables#syntax#log('OK', 'requesting a highlight link')
      execute 'hi def link ' . l:child_group_name . ' ' . a:highlight_link
      call nftables#syntax#debug('Finished highlighting: hi def link ' . l:child_group_name . ' ' . a:highlight_link)
    endif
    call nftables#syntax#log('OK', 'Done with ' . l:child_group_name)
  catch
    let l:func_name = nftables#syntax#extract_until_last_periods(v:throwpoint)
    call nftables#syntax#log('ERROR', 'Failed match for ' . l:child_group_name . ': ' . v:exception . ' in ' . l:func_name)
  endtry
  call nftables#syntax#pop()
endfunction

function! nftables#syntax#reload() abort
  call nftables#syntax#push(s:this_script_filename)
  try
    let l:current_filetype = &filetype
    let l:current_buf = bufnr('%')
    syntax clear
    for var in keys(b:)
      if var =~# '^did_nftables_'
        unlet b:[var]
      endif
    endfor
    let &filetype = l:current_filetype
    if l:current_filetype ==# 'nftables'
      execute 'source ' . fnameescape(expand('~/.vim/syntax/nftables.vim'))
      call nftables#syntax#log('OK', 'Syntax reloaded for buffer: ' . bufname('%'))
    else
      call nftables#syntax#log('INFO', 'No reload: buffer filetype is ' . l:current_filetype)
    endif
  catch
    let l:func_name = nftables#syntax#extract_after_last_function(v:throwpoint)
    call nftables#syntax#log('ERROR', 'Failed to reload syntax: ' . v:exception . ' in ' . l:func_name)
  endtry
  call nftables#syntax#pop()
endfunction

if get(g:, 'nft_debug', '') == 1
  echomsg '[~/.vim/autoload/nftables/syntax.vim] End'
endif

