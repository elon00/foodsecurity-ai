import LeanVerify.Transitions
namespace LeanVerify
def foodsecurity_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= foodsecurity_aiQuotaCap
end LeanVerify
