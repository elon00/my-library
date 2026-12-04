import LeanVerify.Correctness
namespace LeanVerify
def my_libraryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (my_libraryMint my_libraryInit 2 (2 * my_libraryUnitCostWei)).isSome = true := by decide
example : my_libraryMint { my_libraryInit with locked := 2 } 1 my_libraryUnitCostWei = none := by decide
example : my_libraryAcceptOwner my_libraryInit 0 = none := by decide
end LeanVerify
