import LeanVerify.Security
namespace LeanVerify
theorem stakeagg_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : stakeaggMint st amt val = some st') :
    st'.totalSupply <= stakeaggMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold stakeaggMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem stakeagg_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : stakeaggMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold stakeaggMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
