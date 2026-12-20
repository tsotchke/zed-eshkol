; Feature-based syntax highlighting queries for Eshkol
; Target grammar: 6cdh/tree-sitter-scheme v0.25.0 (nodes: comment, block_comment,
;   sexp_comment, directive, boolean, character, string, escape_sequence, number,
;   symbol, keyword, datum_label, datum_label_id, datum_reference, list, dot,
;   quote, quasiquote, unquote, unquote_splicing, syntax_quote, quasisyntax,
;   unsyntax, unsyntax_splicing, vector, byte_vector)
;
; Ordering: general captures first, more specific captures below so both
; specificity-aware (Zed) and last-match-wins query engines highlight cleanly.
; All capture names use Zed's documented theme captures (with fallbacks where helpful).

; ---------------------------------------------------------------------------
; Comments & directives
; ---------------------------------------------------------------------------
(comment) @comment
(block_comment) @comment
(sexp_comment) @comment
(directive) @preproc

; ---------------------------------------------------------------------------
; Punctuation & reader syntax
; ---------------------------------------------------------------------------
[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

(dot) @punctuation.delimiter

[
  (quote)
  (quasiquote)
  (unquote)
  (unquote_splicing)
  (syntax_quote)
  (quasisyntax)
  (unsyntax)
  (unsyntax_splicing)
] @punctuation.special

; Datum labels & references (#0=..., #0#)
(datum_label_id) @label
(datum_reference) @label

; ---------------------------------------------------------------------------
; Literals
; ---------------------------------------------------------------------------
(boolean) @boolean
(character) @constant
(number) @number
(string) @string
(escape_sequence) @string.escape

; Named keyword arguments (#:factor, #:dtype, etc.)
(keyword) @property @attribute

; Quoted symbols as literal symbols
(quote
  (symbol) @string.special.symbol)

; ---------------------------------------------------------------------------
; General symbols & call heads (fallback)
; ---------------------------------------------------------------------------
(symbol) @variable

(list
  .
  (symbol) @function)

; ---------------------------------------------------------------------------
; Operators & Eshkol type-annotation punctuation
; ---------------------------------------------------------------------------
((symbol) @operator
  (#any-of? @operator
    "+" "-" "*" "/" "=" "<" ">" "<=" ">=" "->" "=>" "..." ":" "::" ":="
    "∇" "∇·" "∇×" "∇²" "∀"))

; ---------------------------------------------------------------------------
; Eshkol Automatic Differentiation & Vector Calculus Primitives
; ---------------------------------------------------------------------------
(list
  .
  (symbol) @function @operator
  (#any-of? @function
    "derivative" "derivative-n"
    "gradient" "gradient-n"
    "jacobian" "hessian" "sparse-hessian"
    "divergence" "curl" "laplacian"
    "directional-derivative" "mixed-partial"
    "taylor" "taylor-model" "taylor-ode-solve" "taylor-root"
    "diff" "ad-finite-difference-evals"))

; ---------------------------------------------------------------------------
; Core Scheme & Eshkol Special Forms
; ---------------------------------------------------------------------------
(list
  .
  (symbol) @keyword
  (#any-of? @keyword
    ; Definitions
    "define" "define-syntax" "define-values" "define-record-type"
    "define-library" "define-type"
    "lambda" "λ" "case-lambda"
    ; Bindings & macros
    "let" "let*" "letrec" "letrec*" "let-values" "let*-values"
    "let-syntax" "letrec-syntax" "receive" "parameterize" "syntax-rules"
    ; Control flow
    "if" "cond" "case" "match" "when" "unless" "do" "begin"
    "and" "or" "else" "cond-expand"
    ; Exceptions & continuations
    "guard" "raise" "with-exception-handler"
    "call/cc" "call-with-current-continuation" "dynamic-wind"
    "values" "call-with-values" "delay" "force"
    ; Mutation & quotation
    "set!" "quote" "quasiquote" "unquote" "unquote-splicing"
    ; Modules & FFI
    "require" "provide" "import" "export" "load" "include"
    "only" "except" "rename" "prefix" "extern"))

; ---------------------------------------------------------------------------
; Eshkol Memory Regions & Ownership Forms (OALR)
; ---------------------------------------------------------------------------
(list
  .
  (symbol) @keyword
  (#any-of? @keyword
    "with-region" "region-open" "region-close"
    "owned" "move" "borrow" "shared" "weak-ref"))

; ---------------------------------------------------------------------------
; Eshkol HoTT & Gradual Typing Forms
; ---------------------------------------------------------------------------
(list
  .
  (symbol) @keyword
  (#any-of? @keyword
    "the" "hott" "hott-eval" "path" "universe" "Pi" "Sigma" "Linear"))

; Annotated parameter: (name : type)
(list
  .
  (symbol) @variable.parameter
  .
  (symbol) @_colon
  (#eq? @_colon ":")
  .
  (symbol) @type)

; Annotated parameter with compound type: (name : (-> A B))
(list
  .
  (symbol) @variable.parameter
  .
  (symbol) @_colon
  (#eq? @_colon ":")
  .
  (list) @type)

; Type ascription: (the Type expr)
(list
  .
  (symbol) @_the
  (#eq? @_the "the")
  .
  (symbol) @type)

; Built-in Eshkol & HoTT type names
((symbol) @type.builtin
  (#any-of? @type.builtin
    "number" "Number"
    "integer" "Int64"
    "real" "Float64" "float64" "float32" "Float32"
    "bignum" "rational" "complex"
    "boolean" "Boolean"
    "char" "string" "String" "symbol"
    "list" "List" "pair" "Pair"
    "vector" "Vector" "matrix" "Matrix" "tensor" "Tensor"
    "procedure" "Function" "Value"
    "Nat" "Qubit" "Superposition" "Linear"))

; ---------------------------------------------------------------------------
; Eshkol Tensor, Linear Algebra, ML & Numeric Built-ins
; ---------------------------------------------------------------------------
(list
  .
  (symbol) @constant.builtin @function
  (#any-of? @constant.builtin
    ; Tensor creation & shape
    "zeros" "ones" "eye" "arange" "linspace" "reshape"
    ; Tensor & linear algebra
    "matmul" "tensor-dot" "tensor-add" "tensor-sub" "tensor-mul"
    "tensor-sum" "tensor-mean" "tensor-apply"
    "transpose" "solve" "det" "inv" "power-iteration"
    ; ML / neural ops
    "relu" "mse" "conv2d"
    ; Vectors & numerics
    "vref" "vector-ref" "vector-set!" "vector-length" "vector-copy"
    "vector-map" "list->vector"
    "fma" "fl-next-up" "fl-next-down" "sqrt" "expt" "exp"
    ; Introspection & quantum
    "type-of" "type-name" "measure"
    ; Concurrency & parallelism
    "parallel-map" "parallel-fold" "parallel-filter" "future"
    "make-channel" "channel-send!" "make-mutex" "make-condition-variable"
    "atomic-load" "atomic-store!"
    ; Core Scheme procedures & I/O
    "car" "cdr" "cadr" "cons" "list" "append" "map" "fold" "fold-left"
    "filter" "apply" "display" "newline" "write" "hash-table-set!" "set-cdr!"
    "error-object?" "error-object-message" "error-object-irritants"
    "json-schema-valid?" "json-schema-validate"
    ; Type predicates (used for flow-sensitive narrowing)
    "number?" "integer?" "string?" "symbol?" "pair?" "null?"
    "vector?" "procedure?" "exact?" "eq?" "equal?" "not"))

; ---------------------------------------------------------------------------
; Definition names & parameters
; ---------------------------------------------------------------------------
; Procedure definition: (define (name arg ...) ...)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "define")
  .
  (list
    .
    (symbol) @function
    (symbol)* @variable.parameter))

; Value definition: (define name expr)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "define")
  .
  (symbol) @variable)

; Syntax macro definition: (define-syntax name ...)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "define-syntax")
  .
  (symbol) @function)

; Type definitions: (define-type Name ...) / (define-record-type Name ...)
(list
  .
  (symbol) @_kw
  (#any-of? @_kw "define-type" "define-record-type")
  .
  (symbol) @type)

(list
  .
  (symbol) @_kw
  (#eq? @_kw "define-type")
  .
  (list
    .
    (symbol) @type))

; Named let loop label: (let loop ((x init) ...) ...)
(list
  .
  (symbol) @_kw
  (#eq? @_kw "let")
  .
  (symbol) @label)

; Lambda parameter list: (lambda (x y) ...)
(list
  .
  (symbol) @_kw
  (#any-of? @_kw "lambda" "λ")
  .
  (list
    (symbol)* @variable.parameter))
