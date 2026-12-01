# IDE / code-editor artifact layout (conditional)

Use ONLY when the user explicitly confirms a code-editor presentation: file tree, editor tabs, line-numbered code pane, and terminal panel. Do not infer this from words like 'hacker', 'professional coding', or 'expert at work' — those may mean a clean instrument-panel dashboard. For judged entries, restore the best-scoring judged content baseline before adding novel chrome; a full IDE/terminal theme reduced judge rate in token-radar iterations. A dark terminal palette alone is not enough.

## Required shell

- Left `EXPLORER` sidebar: static file tree (e.g. `model3.ts`, `board.ts`, `casefile.ts`, `ops.console.ts`, `method.ts`, `fit.json`). Highlight the file matching the active view.
- Top editor tab strip: one tab per rendered view; active tab visibly selected. Keep all existing routes working.
- Main editor pane: line-numbered gutter plus syntax-colored, code-like rendering of **real** values from `window.RADAR`. Keywords teal/cyan, strings/numbers amber/green, comments dim. Do not invent code or metrics; render the sealed data as typed literals or objects.
- Bottom terminal/output panel: prompt lines built from actual metrics (`758 protocols reconciled`, `198 rows ranked`, `40/40 watchlist covered`, `5-fold MAE`, etc.).

## View mapping

- board: `board.ts` — typed array of top ranked rows plus coverage/economics/integrity status lines.
- detail: `casefile.ts` — selected target object with objective, evidence, model trace, risk register, and farm steps as string literals.
- ops: `ops.console.ts` — target priority list, signal checks, risk flags.
- method: `method.ts` — validation object with term tests, odds calibration, interval evidence, integrity, lanes, economics, final fit.

## Rules

- Preserve every existing evidence field and strip; render strips as terminal status lines rather than deleting them.
- No emojis. No real exploit or bypass claims; this is a coding-workstation aesthetic only.
- Keep filters and column sorting functional on the board view even when rows are drawn as code objects.
- Chunk long arrays across several physical lines (coefficients, feature names, priority rows). One very long line is clipped horizontally in a 1400px screenshot, so the judge sees the evidence as missing even though it exists in code.
- When a helper builds a code pane from a list of lines, join with a real newline (`'\n'`); joining with a literal backslash-n (`'\\n'`) collapses everything into one line. Verify the DOM has multiple `.code-line` nodes, not just one.
- Update the capture script's URL/selector list when adding, removing or renaming a view, clear `out/screenshots`, rebuild, and verify with vision that all required text is visible at the kit's image size.
- If the user rejects the look, clarify whether the problem was the layout, the visual style, the content, or the score before another rebuild.
