import LeanVerify.Security
namespace LeanVerify
theorem boson_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bosonMint st amt val = some st') :
    st'.totalSupply <= bosonMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bosonMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem boson_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bosonMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bosonMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
