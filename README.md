# zed-eshkol

[![Validate Extension](https://github.com/tsotchke/zed-eshkol/actions/workflows/validate.yml/badge.svg)](https://github.com/tsotchke/zed-eshkol/actions/workflows/validate.yml)

A [Zed](https://zed.dev) editor extension for [Eshkol](https://eshkol.ai), the R7RS Scheme dialect featuring exact rationals, native automatic differentiation, tensors, and lexical regions. Thanks to community contributor [Lynton Graetz (@LJGz)](https://github.com/LJGz) for building this.

## Features

- Syntax highlighting for `.esk` and `.eshkol` files (R7RS forms, `derivative`/`gradient`, tensors, gradual type annotations, Unicode math identifiers `∂`, `λ`, `∇`, `∀`).
- Bracket matching, auto-indentation, outline symbols, and Tree-sitter text objects.
- Pre-pinned to `6cdh/tree-sitter-scheme` v0.25.0 (`d57f35ab002940f83d7451bc87928261a9c8beb2`).

## Installation

### Install as a Dev Extension in Zed (Today)

1. Clone this repository:
   ```bash
   git clone https://github.com/tsotchke/zed-eshkol.git
   ```
2. Open Zed and launch the Command Palette (`cmd-shift-p` on macOS, `ctrl-shift-p` on Linux/Windows).
3. Run **`zed: install dev extension`** and select the cloned `zed-eshkol` directory.
4. Open `examples/showcase.esk` to verify syntax highlighting, bracket matching, and the Outline panel.

## Enabling Rainbow Brackets & Recommended Settings

Zed disables rainbow brackets by default. Copy `settings.example.json` into your Zed `settings.json` (`cmd-,` -> **Edit in settings.json**):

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

## Structure

```text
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

## Grammar Notes (`tree-sitter-scheme` vs. Dedicated Grammar)

This extension pairs `6cdh/tree-sitter-scheme` (v0.25.0) with Eshkol-specific Tree-sitter queries. That covers S-expressions, `()`/`[]` lists, `#(...)` vectors, `#u8(...)`/`#vu8(...)` bytevectors, `#:` keyword arguments, `#| ... |#` nested block comments, `#;` datum comments, and Unicode identifiers.

Known items for a future dedicated `tree-sitter-eshkol` grammar:
- String interpolation (`~{expr}`) is parsed inside `(string)` nodes.
- Angle-bracket generic types (`Matrix<Float64, m, n>`) with commas can be parsed as `unquote` tokens by `tree-sitter-scheme`.
- Curly-brace refinement predicates (`{idx < n}`) require a custom grammar.

## Related Links

- Eshkol Language & Compiler: https://eshkol.ai · https://github.com/tsotchke/eshkol
- Interactive Textbook (514 Exercises): https://sicp.eshkol.ai
- Gentle Warm-Up (*The Little Eshkoler*): https://little.eshkol.ai
- Local & Codespaces SICP Starter: https://github.com/tsotchke/sicp-in-eshkol-starter

## License

Apache-2.0 (see `LICENSE-APACHE`).
