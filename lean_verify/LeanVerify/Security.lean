import LeanVerify.Invariants
namespace LeanVerify
theorem my_library_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : my_libraryMint st amt val = none := by
  simp [my_libraryMint, hLock]

theorem my_library_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * my_libraryUnitCostWei) : my_libraryMint st amt val = none := by
  unfold my_libraryMint
  simp [Nat.not_le_of_lt hUnder]

theorem my_library_zero_owner_rejected (st : ContractState) :
    my_libraryAcceptOwner st 0 = none := by
  simp [my_libraryAcceptOwner]
end LeanVerify
