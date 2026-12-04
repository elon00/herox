import LeanVerify.Invariants
namespace LeanVerify
theorem herox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : heroxMint st amt val = none := by
  simp [heroxMint, hLock]

theorem herox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * heroxUnitCostWei) : heroxMint st amt val = none := by
  unfold heroxMint
  simp [Nat.not_le_of_lt hUnder]

theorem herox_zero_owner_rejected (st : ContractState) :
    heroxAcceptOwner st 0 = none := by
  simp [heroxAcceptOwner]
end LeanVerify
