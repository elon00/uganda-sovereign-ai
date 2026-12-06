import LeanVerify.Transitions
namespace LeanVerify
def uganda_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= uganda_sovereign_aiQuotaCap
end LeanVerify
