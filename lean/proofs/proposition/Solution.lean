-- trureturing-ref: 3b461d0bd2ce2178c3804e4a5ae7a24deeaac162
import Target
import D5.S3.Combinatorics.Graph.GraphicalStirling.YaqubiMirzavaziriV1

open D5.S3.Combinatorics.Graph.GraphicalStirling.YaqubiMirzavaziriV1

theorem wishpool_solution : wishpool_target_prop := by
  intro n G r hr hrn
  let R := firstGraphicalStirlingMarks n r
  let inclusion : Fin r ↪ Fin n :=
    ⟨fun a => ⟨a.val, Nat.lt_of_lt_of_le a.isLt hrn⟩,
      fun a b h => Fin.ext (congrArg (fun v : Fin n => v.val) h)⟩
  have hmap : (Finset.univ : Finset (Fin r)).map inclusion = R := by
    ext v
    simp only [R, firstGraphicalStirlingMarks, Finset.mem_map, Finset.mem_filter,
      Finset.mem_univ, true_and]
    constructor
    · rintro ⟨a, ha⟩
      have hvalue : a.val = v.val := congrArg (fun w : Fin n => w.val) ha
      exact hvalue ▸ a.isLt
    · intro hv
      exact ⟨⟨v.val, hv⟩, Fin.ext rfl⟩
  have hcard : R.card = r := by
    rw [← hmap, Finset.card_map, Finset.card_univ, Fintype.card_fin]
  have hpositive : 1 ≤ R.card := by
    simpa only [hcard] using hr
  have hclassification := problem_6_4 G R hpositive
  rw [hcard] at hclassification
  exact hclassification
