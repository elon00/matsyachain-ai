import LeanVerify.Transitions
namespace LeanVerify
def matsyachain_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= matsyachain_aiQuotaCap
end LeanVerify
