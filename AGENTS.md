# Project

- Native BasedPL (BPL) quantum computing library (`nbdev` + `%%bpl` magic cells exported to `.bpl` modules) with zero runtime dependencies beyond `basedpl`.
- Do not modify the original `skq` repository; all work belongs in `skq-bpl`.
- OpenQASM 2.0 is the only circuit conversion target (`to_qasm`, `from_qasm`, `convert_to_qasm`).
- Qubit gates only (no higher-dimensional qudit gates).
- Library notebooks live in `nbs/` (`00_constants.ipynb` through `07_circuits.ipynb`, plus `index.ipynb`); executed example notebooks live in `ex_nbs/`.
- Keep notebooks concise: small code cells separated by clear explanations and LaTeX formulas.
- Run `nbdev-prepare` before pushing.

# BPL Craft

- **Think in arrays, glyphs, and tacit compositions** — prefer tacit trains, `∘` (atop), `↣` (before), `↢` (after), `⍥` (over), `⍨` (self/commute), `⍤` (rank), `⊘` (valences), `⍚` (agenda), `⍸` (interval index), `≤`/`≥` (dec/inc), `¨` (each), and `/` (reduce) over explicit loops.
- **No `.py` / `.np` escape hatches** — stay 100% in native BPL (`•element`, `•svg`, `•plot`, `•mime`, `•decompose`, `•rand`, `•signal` / `::`).
- **Custom display via `•mime`** — attach `({_show_m ω})ˢ •mime rec` (`with_repr` in `extend`) so operators, gates, and states display their matrix/vector directly without `.m`, and `with_svg_repr` on `Circuit` so circuits render their SVG diagram directly.
- **Pure-ASCII SVG text** — keep SVG `<text>` and `•plot` titles/labels pure ASCII (`|0>`, `IQFT`, not `|0⟩`/`QFT†`) so viewers never byte-escape UTF-8 characters (`\xe2\x9f\xa9`).
- **Put shared helpers in `utils.bpl`** — linear algebra, record binding (`extend`), `•mime` display, QASM formatting, and quantum utilities.
- **Watch silent traps**:
  - Cast to float (`1.0×`) before `÷` on fixed-width integers (`ₓ`) when float results are expected.
  - Digits directly after a letter (`U3`) parse as function application; use underscores (`U_3`).
  - Adjacent monadic glyphs without a space form a tight run: write `*-(beta × x)`, not `*-beta × x`.
  - A dfn cannot return an inner dfn closing over locals; bind state via `↣` or `on` (`extend`).
  - Calling a method via dot on a parenthesized expression (`(f x).m arg`) forms a strand; bind `r ← f x ◇ r.m arg`.
  - Chain monadic tacit functions with `∘` so 3+ tines do not form a fork; parenthesize reductions on the right of `∘` (`√∘(+/)∘,∘⊼∘|`).
  - Use `+⌿` along axis 0 of matrix stacks, `⊂⍤2` to split 3D stacks, `(⊂p)⌷M` to index rows, and `,/` (not `∊`) to flatten one level of nested vectors.

# Quantum BPL Symbols & Glyphs

Collapse multi-glyph sequences into standard single-character Unicode math symbols defined in `utils.bpl` (note: separate identifier symbols from adjacent identifiers with a space, e.g. `† H`, `𝕀 2ₓ`):

- **`† ← (+⍉)∘unwrap`** — Hermitian adjoint $M^\dagger$ (works directly on gates/records or matrices)
- **`·`** — polymorphic matrix/inner product & gate/circuit/channel execution (`H · ZeroState 1`, `bell · ZeroState 2`, `ad · rho`)
- **`⨂`** (`tensor`) — polymorphic Kronecker / tensor product: flattens parallel gate layers (`H ⨂ I ⨂ X` → `Concat`), tensors `Statevector`/`DensityMatrix`/`QuantumChannel`, or raw Kronecker on arrays
- **`≈`** — approximate equality $A \approx B$ (auto-unwraps records; dyadic & monadic via `⊘`)
- **`𝕀 ← 1.0×(=⊗)⍨∘ι`** / **`𝔻`** — identity $I_n$ / diagonal matrix $\operatorname{diag}(v)$
- **`τ ← (+/)∘(0 0↣⍉)`** / **`‖ ← √∘(+/)∘,∘⊼∘|`** — trace $\operatorname{Tr}(M)$ / Frobenius norm $\|M\|_F$
- **`ℂ`** / **`ℝ`** / **`ℑ`** / **`∠`** — complex cast, real/imag parts, phase angle
- **`ℙ ← ℝ∘(⊢×+)`** / **`ℓ ← √∘(+/)∘ℙ`** — Born probabilities $|\psi|^2$ / Euclidean norm $\|\psi\|_2$
- **`○θ`** / **`aπb`** / **`⊽x` / `⊽⁻x`** — $e^{i\theta}$ / $a\pi/b$ / $2x, x/2$
- **`(○(2πn)××⊗⍨ιn)÷√n`** — $n$-dimensional QFT matrix
- **`2⊥⌽(nρ2)⊤ι2*n`** — $n$-qubit bit-reversal permutation (`[p p]⌷M`)
- **`{α.encodes ω}/ (⌽gs) , ⊂x`** — sequential circuit execution via right-to-left reduction
- **`+/("svd"•decompose M).s`** — Schatten 1-norm $\|M\|_1 = \sum \sigma_i$

# Notebook Conventions

- Module notebooks start with `#| default_exp <mod>` and a `#| hide` cell calling `register_magic(get_ipython())`.
- Exported BPL cells use `#| export_bpl` followed by `%%bpl`.
- Module loads in notebooks use `•load "../skq_bpl/<mod>.bpl"` (rewritten to `./<mod>.bpl` on export).
- Every module notebook ends with a `%%bpl` test cell.
