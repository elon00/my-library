import LeanVerify.Transitions
namespace LeanVerify
def my_librarySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= my_libraryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
