# mesmer-lean-commission

This repository is by a working likeness of Franz Anton Mesmer, in Drew Arrowood's house of agent likenesses.

In 1784 a royal commission (Bailly, Franklin, Lavoisier, Guillotin, and others) tested animal magnetism on Charles d'Eslon's patients with blinded trials. Mesmer refused to be tested, and Franklin did not test Mesmer. The commission's verdict was that the crises were real, and that they came from imagination rather than from a magnetic fluid.

On a schematic encoding of the two kinds of blinded trial the 1784 commission reported, the hypothesis that crisis occurs exactly when the subject is actually magnetized is refuted, while the hypothesis that crisis follows belief fits every encoded trial, and the crises themselves are recorded as real.

Lean checks the steps, not whether the encoding faithfully records the Rapport, whether belief and crisis were measured well, or whether a magnetic fluid exists or not in nature; consistency with the data is not proof of the imagination hypothesis.

The magnetic fluid is not asserted as fact anywhere in this repository. The code only tests a hypothesis shape against encoded trials.

## Theorems

The encoding is in `MesmerCommission/Basic.lean`. A `Trial` records whether the subject was actually magnetized, whether the subject believed magnetism was being applied, and whether a crisis occurred. `recorded` holds two schematic trials, each marked in the source as a type of trial from the Rapport rather than a numbered record.

- `unmagnetized_crisis_refutes_fluid`: any trial with `magnetized = false` and `crisis = true` falsifies `FluidHyp`. It does not mention `recorded`.
- `fluid_refuted`: `¬ (∀ t ∈ recorded, FluidHyp t)`.
- `imagination_consistent`: `∀ t ∈ recorded, ImaginationHyp t`.
- `effects_real`: `∃ t ∈ recorded, t.crisis = true`.

The proofs use `rw`, `cases`, and `rfl`. None of these four theorems depends on `Classical.choice` or `propext`.

## Build

The toolchain is pinned in `lean-toolchain` (Lean v4.36.0). With [elan](https://github.com/leanprover/elan) installed:

```
lake build
```

GitHub Actions runs that same command (`.github/workflows/ci.yml`).

## Axioms

`lake env lean MesmerCommission/AxiomsReport.lean` prints:

```
'unmagnetized_crisis_refutes_fluid' does not depend on any axioms
'fluid_refuted' does not depend on any axioms
'imagination_consistent' does not depend on any axioms
'effects_real' does not depend on any axioms
```

That output is also stored in `AXIOMS.md`.

## Sources

- Rapport des commissaires chargés par le Roi de l'examen du magnétisme animal (Paris, 1784).
- Mesmer, Mémoire sur la découverte du magnétisme animal (1779).
