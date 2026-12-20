; Vim-mode text objects and motions for Eshkol
; Target grammar: 6cdh/tree-sitter-scheme v0.25.0

; Function / definition forms
(list
  .
  (symbol) @_kw
  (#any-of? @_kw "define" "define-syntax" "define-type" "define-record-type" "define-library")) @function.around

; Comments
(comment)+ @comment.around
(block_comment) @comment.around
