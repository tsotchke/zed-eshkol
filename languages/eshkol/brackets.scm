; Bracket matching and rainbow bracket queries for Eshkol
; Target grammar: 6cdh/tree-sitter-scheme v0.25.0 (nodes: list, vector, byte_vector)
; Note: Rainbow brackets are opt-in in Zed via `"colorize_brackets": true` in settings.json.

("(" @open ")" @close)
("[" @open "]" @close)
