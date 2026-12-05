import LeanVerify.Invariants
namespace LeanVerify
theorem buddha_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : buddha_aiMint st amt val = none := by
  simp [buddha_aiMint, hLock]

theorem buddha_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * buddha_aiUnitCostWei) : buddha_aiMint st amt val = none := by
  unfold buddha_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem buddha_ai_zero_owner_rejected (st : ContractState) :
    buddha_aiAcceptOwner st 0 = none := by
  simp [buddha_aiAcceptOwner]
end LeanVerify
