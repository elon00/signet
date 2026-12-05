import LeanVerify.Invariants
namespace LeanVerify
theorem signet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : signetMint st amt val = none := by
  simp [signetMint, hLock]

theorem signet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * signetUnitCostWei) : signetMint st amt val = none := by
  unfold signetMint
  simp [Nat.not_le_of_lt hUnder]

theorem signet_zero_owner_rejected (st : ContractState) :
    signetAcceptOwner st 0 = none := by
  simp [signetAcceptOwner]
end LeanVerify
