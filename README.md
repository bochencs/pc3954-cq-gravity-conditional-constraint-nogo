# PC-3954: A Conditional-Constraint No-Go Obstruction for Canonical Classical–Quantum Gravity

Class-specific no-go resolution of **PC-3954** ([OpenRSI Physics Commons](https://openrsi.foundation/openrsi-physics/#commons/p/PC-003954)) under the published problem's explicit negative-alternative specification ("A no-go result should specify the class of evolutions for which these requirements are incompatible").

## Theorem and Explicit Class Boundaries

We prove that within the explicitly specified class of **four-dimensional canonical ADM classical geometry coupled to quantum Maxwell matter**, no kinematic positive (in particular, completely positive) linear trace-preserving channel with canonical spatial translations, conditional first-moment Einstein constraints, finite constituent moment rates, and localized initial mean drifts on the two physical families can propagate the conditional momentum and Hamiltonian constraints while recovering the Einstein–Maxwell classical drift limit:

- **Four Balanced Maxwell Preparations (`PROOF.md` §§1–2):** On a fixed spatial-torus geometry, compact electric zero modes plus single photons of opposite momentum yield four positive quantum mixtures that satisfy the full conditional initial constraint family for arbitrary smearing.
- **Crossed Propagation Rigidity (`PROOF.md` §3, `PC3954.lean`):** Positivity on the kinematic extension together with conditional constraint propagation forces two physical families — localizing at distinct Einstein–Maxwell configurations with opposite classical gravitational drifts $-E$ and $+E$ for arbitrary $E > 0$ — to have **identical** initial gravitational drift (`Momentum.gap_bound`, `Momentum.cutoff_bound`, `Momentum.crossed`, `Momentum.rigidity`), yielding a lower bound $E$ on the larger absolute drift error (`Momentum.no_maxwell_limit`). The obstruction already occurs for unit lapse and zero shift, with no locality condition on spatial noise and without assuming any specific master equation or exact finite-$\hbar$ Ehrenfest dynamics. A fixed-time corollary (§5) also excludes fixed-time classical recovery under uniform scaled rate bounds.
- **Explicit Class-Specificity & Non-Vacuity:** This theorem is **class-specific** — it excludes regular canonical classical–quantum evolutions obeying its explicit conditional first-moment constraint and domain assumptions (and explicit nontrivial channels show the kinematic class itself is non-vacuous). It does **not** exclude all hybrid gravity formulations outside this class (for example, weaker geometry-averaged constraints, non-canonical or covariant path-integral formulations without these conditional first-moment rules, or physical-state rules restricting support to a joint quantum kernel that exclude the four balanced mixtures).

## Verification Artifacts

| File | Role |
|---|---|
| `PROOF.md` | Complete self-contained mathematical proof (§1–§6) |
| `PC3954.lean` | Lean 4.35.0 / Mathlib formalization of 5 core spectral, cutoff, crossed-identity, rigidity, and no-Maxwell-limit theorems in `Momentum` (`gap_bound`, `cutoff_bound`, `crossed`, `rigidity`, `no_maxwell_limit`); compiles with `-DwarningAsError=true` and only standard axioms (`propext`, `Classical.choice`, `Quot.sound`) |
| `verify_pc3954.py` | Self-contained offline Python script (standard library only) checking electric packet normalization and energy moments, both real radiation modes, ADM canonical variation, and the crossed constraint identity |
| `check_lean.sh` | Reproducible Lean 4.35.0 verification entrypoint |
| `outputs/verification_output.txt` | Captured verification outputs from Lean 4.35.0 and `verify_pc3954.py` |
| `trace/session_trace.jsonl` | Redacted 226-event chronological UTC session trajectory |
| `AI_TRAJECTORY.md` | Overview of the AI-assisted derivation and independent verification workflow |
| `SHA256SUMS.txt` | Cryptographic checksums of all package files |

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc3954.py
shasum -a 256 -c SHA256SUMS.txt
```

## License

Code is released under Apache-2.0 (`LICENSE`); mathematical text and data are made available under CC BY 4.0.
