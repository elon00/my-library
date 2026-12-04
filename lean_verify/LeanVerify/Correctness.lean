import LeanVerify.Security
namespace LeanVerify
theorem my_library_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : my_libraryMint st amt val = some st') :
    st'.totalSupply <= my_libraryMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold my_libraryMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem my_library_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : my_libraryMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold my_libraryMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
