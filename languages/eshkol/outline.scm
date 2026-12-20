; Code outline / symbol navigation for Eshkol
; Target grammar: 6cdh/tree-sitter-scheme v0.25.0

; Procedure definitions: (define (name arg ...) body ...)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "define")
  .
  (list
    .
    (symbol) @name)) @item

; Value definitions: (define name expr)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "define")
  .
  (symbol) @name) @item

; Macro definitions: (define-syntax name ...)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "define-syntax")
  .
  (symbol) @name) @item

; HoTT / type definitions: (define-type name ...)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "define-type")
  .
  (symbol) @name) @item

; HoTT parameterized type family: (define-type (Name idx ...) ...)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "define-type")
  .
  (list
    .
    (symbol) @name)) @item

; R7RS record types: (define-record-type name ...)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "define-record-type")
  .
  (symbol) @name) @item

; R7RS libraries: (define-library (name ...) ...)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "define-library")
  .
  (list) @name) @item

; Named lexical memory regions: (with-region 'name ...)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "with-region")
  .
  (quote
    (symbol) @name)) @item
