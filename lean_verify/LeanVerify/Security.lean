import LeanVerify.Invariants
namespace LeanVerify
theorem gluon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gluonMint st amt val = none := by
  simp [gluonMint, hLock]

theorem gluon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gluonUnitCostWei) : gluonMint st amt val = none := by
  unfold gluonMint
  simp [Nat.not_le_of_lt hUnder]

theorem gluon_zero_owner_rejected (st : ContractState) :
    gluonAcceptOwner st 0 = none := by
  simp [gluonAcceptOwner]
end LeanVerify
