# AI Trajectory Summary — PC-3954

- **Problem:** PC-3954 (*Complete positivity and the full Einstein constraints in classical–quantum gravity*)
- **Models used:** GPT-6 series (xhigh)
- **Redacted chronological trace:** `trace/session_trace.jsonl` (226 UTC events, `2026-12-18T06:41:33.351Z` to `2026-12-18T07:09:25.755Z`)

## Workflow Summary

1. **Derivation (`PROOF.md`):** Specified the canonical ADM + source-free quantum Maxwell hybrid class, constructed four balanced positive quantum mixtures on a fixed classical geometry satisfying the full smeared initial conditional constraints, derived the crossed propagation identities from positivity and conditional constraint propagation to prove identical initial gravitational drifts across opposite Einstein–Maxwell classical limits ($-E$ vs $+E$), and established a fixed-time classical-recovery obstruction corollary.
2. **Formal & Exact Companion Checks (`PC3954.lean`, `verify_pc3954.py`):** Formalized five core theorems (`Momentum.gap_bound`, `Momentum.cutoff_bound`, `Momentum.crossed`, `Momentum.rigidity`, `Momentum.no_maxwell_limit`) in Lean 4.35.0 (`-DwarningAsError=true`) and verified exact packet, photon, ADM canonical variation, and crossed-constraint identities offline.
3. **Independent Verification & Audit:** An independent clean-context review audited all canonical signs, balanced preparations, crossed propagation identities, opposite Einstein–Maxwell drifts, and non-vacuity via explicit nontrivial channels, ran independent tests including negative controls, re-compiled `PC3954.lean`, and confirmed zero fatal or substantive gaps within the explicitly stated class.

## Verification Scope Disclosure

`PC3954.lean` mechanizes the five core scalar-spectral, Bochner-cutoff, crossed-identity, rigidity, and drift-incompatibility lemmas; `verify_pc3954.py` checks finite packet, photon, and ADM algebra. The field-theoretic representation, balanced preparations, and fixed-time corollary reside in `PROOF.md`.
