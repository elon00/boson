import LeanVerify.Invariants
namespace LeanVerify
theorem boson_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bosonMint st amt val = none := by
  simp [bosonMint, hLock]

theorem boson_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bosonUnitCostWei) : bosonMint st amt val = none := by
  unfold bosonMint
  simp [Nat.not_le_of_lt hUnder]

theorem boson_zero_owner_rejected (st : ContractState) :
    bosonAcceptOwner st 0 = none := by
  simp [bosonAcceptOwner]
end LeanVerify
