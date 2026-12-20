# zed-eshkol

A [Zed](https://zed.dev) language extension for the [Eshkol](https://github.com/tsotchke/eshkol) programming language (R7RS-compatible Scheme with native automatic differentiation, N-dimensional tensors, HoTT gradual typing, and ownership-aware lexical regions).

## Structure

Follows the standard `zed-extensions/scheme` layout:

```
zed-eshkol/
├── extension.toml
├── settings.example.json
├── examples/
│   └── showcase.esk
└── languages/
    └── eshkol/
        ├── config.toml
        ├── highlights.scm
        ├── brackets.scm
        ├── indents.scm
        ├── outline.scm
        ├── overrides.scm
        └── textobjects.scm
```

## Installing as a Dev Extension in Zed

1. Unzip `zed-eshkol.zip` to a local folder (e.g., `~/dev/zed-eshkol`).
2. Open Zed and open the Command Palette (`cmd-shift-p` / `ctrl-shift-p`).
3. Run **`zed: install dev extension`** and select the `zed-eshkol` directory (the folder directly containing `extension.toml`).
4. Open `examples/showcase.esk` to verify syntax highlighting, bracket matching, and the Outline panel.

> **Publishing note:** `extension.toml` pins `6cdh/tree-sitter-scheme` v0.25.0 at the full commit SHA `d57f35ab002940f83d7451bc87928261a9c8beb2`. Before submitting to the Zed extension registry, add your `repository` URL and update `authors` in `extension.toml`.

## Enabling Rainbow Brackets & Recommended Settings

Zed disables rainbow brackets by default. Copy the snippet from `settings.example.json` into your Zed `settings.json` (`cmd-,` → **Edit in settings.json**):

```json
{
  "file_types": {
    "Eshkol": ["esk", "eshkol"]
  },
  "languages": {
    "Eshkol": {
      "tab_size": 2,
      "hard_tabs": false,
      "colorize_brackets": true,
      "format_on_save": "off",
      "preferred_line_length": 100
    }
  }
}
```

## Grammar Choice & Trade-offs (`tree-sitter-scheme` vs. Dedicated Grammar)

This extension reuses `6cdh/tree-sitter-scheme` (v0.25.0) with Eshkol-specific Tree-sitter queries. That covers standard S-expressions, `()`/`[]` lists, `#(...)` vectors, `#u8(...)`/`#vu8(...)` bytevectors, `#:` keyword arguments, `#| ... |#` nested block comments, `#;` datum comments, and Unicode identifiers (`∇`, `∇·`, `∇×`, `∇²`, `∀`, `λ`).

**Known limitations requiring a dedicated `tree-sitter-eshkol` grammar:**
- **String interpolation (`~{expr}`):** Parsed as an opaque `(string)` node, so expressions inside `~{...}` are not highlighted as code.
- **Angle-bracket generic types (`Matrix<Float64, m, n>`):** Commas inside generic type expressions can be mis-parsed as `unquote` tokens by `tree-sitter-scheme`.
- **Curly-brace refinement predicates (`{idx < n}`):** `6cdh/tree-sitter-scheme` v0.25.0 dropped `{}` list support, so refinement predicates require a custom grammar or fork.
- **Type annotation structure (`(x : number)`):** Highlighted cleanly via query matching on `(list (symbol) (symbol) (symbol))`, rather than dedicated AST nodes.

## License

Apache-2.0 (matching `zed-extensions/scheme`).
