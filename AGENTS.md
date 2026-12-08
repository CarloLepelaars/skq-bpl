# Project

- This project is a native BPL (BasedPL) port of [skq](https://github.com/CarloLepelaars/skq) (Scientific Toolkit for Quantum Computing).
- Do not modify the original `skq` repository; all work belongs in `skq-bpl`.
- Keep the code as compact, idiomatic, and self-contained as possible using native BPL (`%%bpl` magic cells exported to `.bpl` modules via `nbdev-export`) with zero runtime dependencies beyond `basedpl`.
- Only keep OpenQASM 2.0 conversion (`to_qasm`, `from_qasm`, `convert_to_qasm`); do not add Qiskit, PennyLane, or other external framework conversion schemes.
- Focus on qubit gates only; do not include higher-dimensional qudit gates (qutrit, ququart, qupent).
- Library notebooks live in `nbs/`; ported example notebooks live in `ex_nbs/`.
- Fix bugs present in the original `skq` implementation (e.g. `MCY` complex truncation, `Statevector.magnitude` missing return, `DensityMatrix.trace_norm` / `distance`, `QuantumChannel` Choi-Kraus-Stinespring conversions, `Concat.encodes` / `decodes` left-multiplication and adjoint, `WState` rotation angle sign, `HadamardMatrix` order-1 and independent sign flips, `GibbsState` overflow/class-mutation/heat-capacity, `Measure.to_qasm` qubit indices, `CCY.to_qasm` decomposition).
- Run `nbdev-prepare` before pushing anything.

# BPL Philosophy & Craft

Distilled from BasedPL craft guides (`CRAFT.ipynb`, `aoc/CRAFT.ipynb`, `INSIGHTS.md`) and native BPL nbdev libraries (`blackscholes-bpl`, `nbaocd`):

- **Think in arrays, glyphs, and tacit compositions** — avoid loops and Pythonic ceremony. Express each major step as a single expression using tacit trains, `∘` (atop), `↣` (before), `↢` (after), `⍥` (over), `⍨` (self/commute), `⍤` (rank), `⍚` (agenda), `⊘` (valences), `⍣` (power), and `@` (under).
- **Minimize parentheses and noise** — `()` are often unnecessary; spaces only separate runs. Keep top-level structure readable and expressions tight.
- **No `.py` / `.np` escape hatches** — stay 100% in native BPL. Use `•plot` and `•svg` for visualization, `•decompose` for eigendecomposition/SVD, `•rand` for random measurement sampling, and `•signal` / `::` for structured errors.
- **Don't bind data into functions** — define standalone reusable tacit functions and constructors so they compose cleanly on any state, operator, or circuit.
- **Watch silent traps**:
  - Integer/Boolean division `÷` truncates on fixed-width integers (`ₓ`); cast to float (`1.0×`) before dividing when float results are expected.
  - Digits directly after a letter (`U3`, `m2`) parse as function application; use underscores (`U_3`, `m_2`).
  - Adjacent monadic glyphs without a space form a tight run: `*-beta × x` parses as `(*-beta) × x`; write `*-(beta × x)` or `* -beta × x`.
  - A dfn cannot return an inner dfn that closes over local variables (`result would return a local closure`); define top-level functions and bind state via `↣` or `on`.
  - Calling a method via dot on a parenthesized expression (`(f x).method arg`) forms a strand instead of invoking the method; bind `r ← f x ◇ r.method arg`.
  - Parenthesize reductions on the right of `∘` (`√∘(+/)∘,∘⊼∘|`), use `+⌿` to sum along axis 0 of matrix stacks, `⊂⍤2` to split a 3D stack `(r, d, d)` into matrices, `(⊂p)⌷M` to index rows with a permutation vector `p`, and `,/` (not `∊`) to flatten one level of nested string/record vectors.
  - Always chain monadic tacit functions explicitly with `∘` (e.g. `1.0×(=⊗)⍨∘ι`) so 3+ tines don't accidentally form a fork.
  - Use `_` prefix for module-private internals and `•load "./..."` relative paths between `.bpl` modules (rewritten automatically from `../skq_bpl/` by `ExportBplProc`).

# Quantum BPL Glyph Cheat Sheet

Use BasedPL's native mathematical glyphs for maximum compactness:

- **`+⍉M`** — Hermitian adjoint / conjugate transpose $M^\dagger$ (monadic `+` is complex conjugate).
- **`○θ`** — `cis` $e^{i\theta} = \cos\theta + i\sin\theta$ (avoids `*0j1×θ`).
- **`aπb`** — $a\pi/b$ (e.g. `1π2` = $\pi/2$, `2π3` = $2\pi/3$, `1π4` = $\pi/4$).
- **`⊽x` / `⊽⁻x`** — double $2x$ / halve $x/2$.
- **`⊼x` / `√x`** — square $x^2$ / square root $\sqrt{x}$.
- **`∨z` / `∧z`** — `[re, im]` (`↑⍤1∨` = real part, `1⌷⍤1∨` = imag part) and `[r, θ]` (`1⌷⍤1∧` = phase angle).
- **`(⊢×+) ψ`** — Born probabilities $|\psi|^2$.
- **`=⊗⍨ιn`** — $n \times n$ identity matrix.
- **`+/0 0⍉M`** — matrix trace $\operatorname{Tr}(M)$; **`-.×M`** — determinant $\det(M)$.
- **`((ρ α)×ρ ω)ρ 0 2 1 3⍉ α ×⊗ ω`** — Kronecker product $A \otimes B$.
- **`(○(2πn)××⊗⍨ιn)÷√n`** — $n$-dimensional QFT matrix in one expression.
- **`2⊥⌽(nρ2)⊤ι2*n`** — $n$-qubit big-endian $\leftrightarrow$ little-endian bit-reversal permutation; apply via `[p p]⌷M`.
- **`{ω.values ← f ω.values ◇ ω}@("eigen"↣•decompose)`** — lifts any scalar function (`√`, `*`, etc.) to diagonalizable/Hermitian/unitary matrices via Under (`@`).
- **`+/("svd"•decompose M).s`** — exact trace norm $\|M\|_1 = \sum \sigma_i$.

# Notebook & Export Conventions

- Notebooks live in `nbs/` (`00_constants.ipynb` through `07_circuits.ipynb`, plus `index.ipynb`).
- Every module notebook starts with `#| default_exp <mod>` and a `#| hide` cell calling `register_magic(get_ipython())`.
- Exported BPL cells use `#| export_bpl` followed by `%%bpl`.
- Module-to-module loads in notebooks write `•load "../skq_bpl/<mod>.bpl"`; `ExportBplProc` rewrites them to `•load "./<mod>.bpl"` on export.
- Every notebook ends with a `%%bpl` test cell exercising all public functions, mathematical identities, edge cases, and error paths.
