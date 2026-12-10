# Bekenstein–Hawking Holographic Entropy Bound

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24956335.svg)](https://doi.org/10.5281/zenodo.24956335)

A machine-checked formalization in **Lean 4** (`v4.36.0`) of the Bekenstein–Hawking holographic entropy bound and its superadditivity under black hole mergers (Hawking Area Theorem).

## Verification Standard
- **Zero `sorry` policy:** Complete machine-checked proof without unproven steps.
- **Minimal axiom footprint:** Depends only on standard Lean 4 core axioms (`propext`, `Classical.choice`, `Quot.sound`), verified via `#print axioms` in `Challenge.lean`.

## Mathematical Statement
Given Planck area $\ell_P^2$, Boltzmann constant $k_B$, and horizon area $A$, the holographic entropy bound states:
$$4 \ell_P^2 S \le k_B A \iff S \le \frac{k_B A}{4 \ell_P^2}$$

In `BekensteinHawking/Proof.lean`, we prove `BekensteinHawking.merger_entropy_bound`: if two horizons $(A_1, S_1)$ and $(A_2, S_2)$ satisfy the bound and merge into a horizon with $A_{\text{final}} \ge A_1 + A_2$, the combined entropy $S_1 + S_2$ satisfies the bound for $A_{\text{final}}$.

## How to Verify
```bash
lake build
```
