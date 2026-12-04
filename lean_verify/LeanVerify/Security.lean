import LeanVerify.Invariants
namespace LeanVerify
theorem edgex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : edgexMint st amt val = none := by
  simp [edgexMint, hLock]

theorem edgex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * edgexUnitCostWei) : edgexMint st amt val = none := by
  unfold edgexMint
  simp [Nat.not_le_of_lt hUnder]

theorem edgex_zero_owner_rejected (st : ContractState) :
    edgexAcceptOwner st 0 = none := by
  simp [edgexAcceptOwner]
end LeanVerify
