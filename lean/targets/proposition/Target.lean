import Mathlib

open scoped BigOperators Topology Matrix

noncomputable def KrawecRecycledCoin.angle (φ : ℝ) (i : Fin 2) : ℝ :=
  if i = 0 then Real.pi / 4 else Real.pi * (1 + φ) / 4

/-- The real coin matrix in equation (3), in the order down, up. -/
noncomputable def KrawecRecycledCoin.coin (θ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![Real.cos θ, Real.sin θ; Real.sin θ, -Real.cos θ]

noncomputable def KrawecRecycledCoin.coinFlip {d : ℕ} (φ : ℝ)
    (ψ : ZMod d → Fin 2 × Fin 2 → ℂ) : ZMod d → Fin 2 × Fin 2 → ℂ :=
  fun n c => ∑ b : Fin 2,
    (KrawecRecycledCoin.coin (KrawecRecycledCoin.angle φ c.1) c.2 b : ℂ) * ψ n (c.1, b)

/-- The amplitude at a position after shifting is read from its predecessor. -/
def KrawecRecycledCoin.shift {d : ℕ}
    (ψ : ZMod d → Fin 2 × Fin 2 → ℂ) : ZMod d → Fin 2 × Fin 2 → ℂ :=
  fun n c => ψ (n + (if c.2 = 0 then 1 else -1)) c

def KrawecRecycledCoin.swap {d : ℕ}
    (ψ : ZMod d → Fin 2 × Fin 2 → ℂ) : ZMod d → Fin 2 × Fin 2 → ℂ :=
  fun n c => ψ n (c.2, c.1)

noncomputable def KrawecRecycledCoin.U {d : ℕ} (φ : ℝ)
    (ψ : ZMod d → Fin 2 × Fin 2 → ℂ) : ZMod d → Fin 2 × Fin 2 → ℂ :=
  KrawecRecycledCoin.swap (KrawecRecycledCoin.shift (KrawecRecycledCoin.coinFlip φ ψ))

def KrawecRecycledCoin.initial {d : ℕ} (α : Fin 2 × Fin 2 → ℂ) :
    ZMod d → Fin 2 × Fin 2 → ℂ :=
  fun n c => if n = 0 then α c else 0

noncomputable def KrawecRecycledCoin.p {d : ℕ} (φ : ℝ) (α : Fin 2 × Fin 2 → ℂ)
    (n : ZMod d) (t : ℕ) : ℝ :=
  ∑ c : Fin 2 × Fin 2, Complex.normSq
    (((KrawecRecycledCoin.U φ)^[t]) (KrawecRecycledCoin.initial (d := d) α) n c)

/-- The finite Cesàro average in equation (8), over times 1 through T. -/
noncomputable def KrawecRecycledCoin.avg {d : ℕ} (φ : ℝ) (α : Fin 2 × Fin 2 → ℂ)
    (n : ZMod d) (T : ℕ) : ℝ :=
  (∑ t ∈ Finset.range T, KrawecRecycledCoin.p φ α n (t + 1)) / (T : ℝ)

def KrawecRecycledCoin.exceptional (d : ℕ) : Set ℝ :=
  if 12 ∣ d then {0, 1, 2, 4, 5, 6} else {0, 2, 4, 6}

def KrawecRecycledCoin.unitCoin (α : Fin 2 × Fin 2 → ℂ) : Prop :=
  (∑ c : Fin 2 × Fin 2, Complex.normSq (α c)) = 1

/-- Krawec's uniformity conjecture in §III.B and §IV. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d →
    ∀ φ : ℝ, φ ∈ Set.Ico 0 8 → φ ∉ KrawecRecycledCoin.exceptional d →
      ∀ α : Fin 2 × Fin 2 → ℂ, KrawecRecycledCoin.unitCoin α →
        ∀ n : ZMod d,
          Filter.Tendsto (KrawecRecycledCoin.avg φ α n) Filter.atTop
            (nhds (1 / (d : ℝ)))
