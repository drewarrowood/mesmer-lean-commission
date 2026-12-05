/-!
Schematic encoding of two kinds of blinded trial reported by the 1784
French Royal Commission on animal magnetism, and the hypotheses those
trials were used to separate.

`FluidHyp` is a shape of hypothesis (crisis exactly when the subject is
actually magnetized). It is not an assertion that a magnetic fluid exists.
-/

/-- One observation in a blinded trial. -/
structure Trial where
  /-- The operator actually magnetized the subject. -/
  magnetized : Bool
  /-- The subject believed magnetism was being applied. -/
  believed : Bool
  /-- The subject showed the effects under study (a crisis). -/
  crisis : Bool

/--
Crisis occurs exactly when the subject is actually magnetized:
`crisis = true` if and only if `magnetized = true`.
This is a hypothesis shape, not a claim that a magnetic fluid exists.
-/
def FluidHyp (t : Trial) : Prop :=
  (t.crisis = true → t.magnetized = true) ∧ (t.magnetized = true → t.crisis = true)

/-- Crisis agrees with whether the subject believed magnetism was being applied. -/
def ImaginationHyp (t : Trial) : Prop :=
  t.crisis = t.believed

/--
Schematic encoding of a type of trial described in the 1784 Rapport,
not a transcription of a specific numbered record.
The subject believed magnetism was being applied, was not actually
magnetized, and a crisis occurred. The Rapport describes trials of this
kind; one example is the tree at Passy, where a subject fell into crisis
at a tree that had not been magnetized. No name, age, or count is claimed.
-/
def believedUnmagnetizedCrisis : Trial where
  magnetized := false
  believed := true
  crisis := true

/--
Schematic encoding of a type of trial described in the 1784 Rapport,
not a transcription of a specific numbered record.
The subject was actually magnetized without knowing it (blindfolded, or
otherwise unaware), and no crisis occurred. No name, age, or count is claimed.
-/
def magnetizedUnawareNoCrisis : Trial where
  magnetized := true
  believed := false
  crisis := false

/-- The two kinds of trial above: believed but not magnetized, then magnetized but unaware. -/
def recorded : List Trial :=
  [believedUnmagnetizedCrisis, magnetizedUnawareNoCrisis]

/--
Any trial with a crisis and no actual magnetization falsifies `FluidHyp`.
This lemma does not refer to `recorded`.
-/
theorem unmagnetized_crisis_refutes_fluid
    (t : Trial) (hMag : t.magnetized = false) (hCrisis : t.crisis = true) :
    ¬ FluidHyp t := by
  intro h
  have hMagTrue : t.magnetized = true := h.left hCrisis
  rw [hMag] at hMagTrue
  exact Bool.false_ne_true hMagTrue

theorem fluid_refuted : ¬ (∀ t ∈ recorded, FluidHyp t) := by
  intro h
  have hMem : believedUnmagnetizedCrisis ∈ recorded := by
    unfold recorded
    exact List.Mem.head _
  exact unmagnetized_crisis_refutes_fluid believedUnmagnetizedCrisis rfl rfl
    (h believedUnmagnetizedCrisis hMem)

theorem imagination_consistent : ∀ t ∈ recorded, ImaginationHyp t := by
  intro t ht
  unfold recorded at ht
  cases ht with
  | head _ =>
    unfold ImaginationHyp
    rfl
  | tail _ ht =>
    cases ht with
    | head _ =>
      unfold ImaginationHyp
      rfl
    | tail _ ht =>
      cases ht

theorem effects_real : ∃ t ∈ recorded, t.crisis = true := by
  refine ⟨believedUnmagnetizedCrisis, ?_, rfl⟩
  unfold recorded
  exact List.Mem.head _
