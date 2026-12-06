import LeanVerify.Transitions
namespace LeanVerify
def fiji_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= fiji_sovereign_aiQuotaCap
end LeanVerify
