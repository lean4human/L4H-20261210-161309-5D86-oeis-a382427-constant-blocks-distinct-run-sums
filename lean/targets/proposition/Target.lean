import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Data.List.SplitBy
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

open scoped BigOperators

/-- A block is given by its positive part value and positive size. -/
def A382427.HasConstantBlocks (m : Multiset ℕ) : Prop :=
  ∃ s : Finset (ℕ × ℕ), (∀ b ∈ s, 0 < b.1 ∧ 0 < b.2) ∧
    Set.InjOn (fun b : ℕ × ℕ => b.1 * b.2) s ∧
    ∑ b ∈ s, Multiset.replicate b.2 b.1 = m

/-- The sums of the maximal runs of equal entries in the list. -/
def A382427.runSums (l : List ℕ) : List ℕ :=
  (l.splitBy (· == ·)).map List.sum

/-- Some ordering of the parts has pairwise distinct run sums. -/
def A382427.HasDistinctRunSums (m : Multiset ℕ) : Prop :=
  ∃ l : List ℕ, (l : Multiset ℕ) = m ∧ (A382427.runSums l).Nodup

open Classical in
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (Finset.univ.filter (fun p : Nat.Partition n => A382427.HasConstantBlocks p.parts)).card =
      (Finset.univ.filter (fun p : Nat.Partition n => A382427.HasDistinctRunSums p.parts)).card
