import LeanVerify.Invariants
namespace LeanVerify
theorem braid_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : braidMint st amt val = none := by
  simp [braidMint, hLock]

theorem braid_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * braidUnitCostWei) : braidMint st amt val = none := by
  unfold braidMint
  simp [Nat.not_le_of_lt hUnder]

theorem braid_zero_owner_rejected (st : ContractState) :
    braidAcceptOwner st 0 = none := by
  simp [braidAcceptOwner]
end LeanVerify
