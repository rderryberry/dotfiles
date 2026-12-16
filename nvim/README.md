# Neovim config

## Terminal keys

These apply inside a terminal opened with `:term`. The mappings are in
`lua/mappings.lua`.

| Keys | Result |
|---|---|
| `Ctrl-h/j/k/l` | Moves between the terminal and file splits in all four directions |
| Entering a terminal | You can type straight away, both in a new terminal and when you come back to one |
| `Ctrl-h/j/k/l` with no split that way | You stay in the terminal, still typing |
| `Esc Esc` | Switches to normal mode for scrolling and yanking; press `i` to type again |
| Single `Esc` | Stays in terminal mode |

`Ctrl-\` then `Ctrl-n` is the built-in way into normal mode. Use it if `Esc Esc`
doesn't register, which can happen when the two presses are very close together.

Programs in the terminal don't receive `Ctrl-h/j/k/l`, so shell shortcuts such as
`Ctrl-l` (clear screen) and `Ctrl-k` (delete to end of line) don't work there.
