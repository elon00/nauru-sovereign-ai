import LeanVerify.Transitions
namespace LeanVerify
def nauru_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= nauru_sovereign_aiQuotaCap
end LeanVerify
