; Auto-indentation queries for Eshkol (S-expression pretty editing)
; Target grammar: 6cdh/tree-sitter-scheme v0.25.0

(list
  "(" @start
  ")" @end) @indent

(list
  "[" @start
  "]" @end) @indent

(vector
  ")" @end) @indent

(byte_vector
  ")" @end) @indent
