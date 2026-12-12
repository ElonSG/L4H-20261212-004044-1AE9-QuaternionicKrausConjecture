import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (Q : Type*) (_ : NormedAddCommGroup Q)
    (_ : Module (MulOpposite (Quaternion ℝ)) Q) (_ : CompleteSpace Q)
    (innerQ : Q → Q → Quaternion ℝ),
    (∀ x : Q, innerQ x x = ((innerQ x x).re : Quaternion ℝ)) →
    (∀ x : Q, 0 ≤ (innerQ x x).re) →
    (∀ x : Q, innerQ x x = 0 → x = 0) →
    (∀ x y z : Q, innerQ (x + y) z = innerQ x z + innerQ y z) →
    (∀ (x y : Q) (q : Quaternion ℝ),
      innerQ x ((MulOpposite.op q) • y) = innerQ x y * q) →
    (∀ x y : Q, innerQ x y = star (innerQ y x)) →
    (∀ x : Q, ‖x‖ = Real.sqrt (innerQ x x).re) →
    ∀ (Ω : Type*) (Δ : Type*) (_ : MeasurableSpace Ω) (_ : MeasurableSpace Δ)
      (μ : MeasureTheory.Measure Ω) (ν : MeasureTheory.Measure Δ)
      (τ : Ω → Q) (ω : Δ → Q),
      letI : MeasurableSpace (Quaternion ℝ) := borel (Quaternion ℝ)
      (∀ x : Q, Measurable (fun α : Ω => innerQ (τ α) x)) →
      (∀ x : Q, Measurable (fun β : Δ => innerQ (ω β) x)) →
      (∀ x : Q,
        MeasureTheory.lintegral μ (fun α : Ω => ENNReal.ofReal (‖innerQ (τ α) x‖ ^ 2)) =
          ENNReal.ofReal (‖x‖ ^ 2)) →
      (∀ x : Q,
        MeasureTheory.lintegral ν (fun β : Δ => ENNReal.ofReal (‖innerQ (ω β) x‖ ^ 2)) =
          ENNReal.ofReal (‖x‖ ^ 2)) →
      (∀ α : Ω, ‖τ α‖ ≤ 1) →
      (∀ β : Δ, ‖ω β‖ ≤ 1) →
      ∀ x : Q, x ≠ 0 →
        (∀ α : Ω, innerQ (τ α) x ≠ 0) →
        (∀ β : Δ, innerQ (ω β) x ≠ 0) →
        let normalized := (MulOpposite.op ((‖x‖⁻¹ : ℝ) : Quaternion ℝ)) • x
        let density (v : Q) : ℝ := ‖innerQ v normalized‖ ^ 2
        let entropyIntegrand (v : Q) : ENNReal :=
          ENNReal.ofReal (-(density v) * Real.log (density v))
        let entropyTau := MeasureTheory.lintegral μ (fun α : Ω => entropyIntegrand (τ α))
        let entropyOmega := MeasureTheory.lintegral ν (fun β : Δ => entropyIntegrand (ω β))
        let c := sSup (Set.range (fun i : Ω × Δ => ‖innerQ (τ i.1) (ω i.2)‖))
        let lowerBound := -2 * Real.log c
        ENNReal.ofReal lowerBound ≤ entropyTau + entropyOmega ∧ 0 ≤ lowerBound
