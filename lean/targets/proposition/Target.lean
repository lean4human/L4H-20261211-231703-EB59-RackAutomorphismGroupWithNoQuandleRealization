import Mathlib

def wishpool_target_prop : Prop :=
  let Carrier := Type*
  let fullAut (X : Carrier) (shelfStructure : Shelf X) : Subgroup (Equiv.Perm X) :=
    letI : Shelf X := shelfStructure
    {
      carrier := { f | ∀ x y, f (Shelf.act x y) = Shelf.act (f x) (f y) }
      one_mem' := fun _ _ => rfl
      mul_mem' {f g} hf hg := fun x y => by
        change f (g (Shelf.act x y)) = Shelf.act (f (g x)) (f (g y))
        rw [show g (Shelf.act x y) = Shelf.act (g x) (g y) from hg x y,
          show f (Shelf.act (g x) (g y)) = _ from hf (g x) (g y)]
      inv_mem' {f} hf := fun x y => f.injective <| by
        change f (f.symm (Shelf.act x y)) = f (Shelf.act (f.symm x) (f.symm y))
        rw [hf, f.apply_symm_apply, f.apply_symm_apply, f.apply_symm_apply]
    }
  ∃ (G : Carrier) (groupStructure : Group G),
    letI : Group G := groupStructure
    (∃ (X : Carrier) (r : Rack X), Nonempty (G ≃* fullAut X r.toShelf)) ∧
      (¬ ∃ (Y : Carrier) (q : Quandle Y), Nonempty (G ≃* fullAut Y q.toRack.toShelf))
