#!/usr/bin/env bash
# Prove what iam/agent-ebs-policy.json allows and denies with the IAM policy simulator. Creates nothing.
# Uses AWS's documentation example account id (111122223333) in the resource ARNs.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
policy="$(jq -c . "$here/iam/agent-ebs-policy.json")"
vol="arn:aws:ec2:us-east-1:111122223333:volume/vol-0123456789abcdef0"
inst="arn:aws:ec2:us-east-1:111122223333:instance/i-0123456789abcdef0"

sim() { aws iam simulate-custom-policy --policy-input-list "$policy" "$@" \
          --query 'EvaluationResults[].[EvalActionName,EvalDecision]' --output text; }
tagkeys() { echo "ContextKeyName=aws:TagKeys,ContextKeyValues=$1,ContextKeyType=stringList"; }

echo "== actions"
sim --action-names ec2:DescribeVolumes ec2:DeleteVolume ec2:DetachVolume ec2:DeleteTags \
                   ec2:TerminateInstances ec2:DeleteSnapshot ec2:ModifyVolume
echo "== CreateTags on a volume, key cleanup";        sim --action-names ec2:CreateTags --resource-arns "$vol"  --context-entries "$(tagkeys cleanup)"
echo "== CreateTags on a volume, key Owner";          sim --action-names ec2:CreateTags --resource-arns "$vol"  --context-entries "$(tagkeys Owner)"
echo "== CreateTags on a volume, keys cleanup+Owner"; sim --action-names ec2:CreateTags --resource-arns "$vol"  --context-entries "$(tagkeys cleanup,Owner)"
echo "== CreateTags on an instance, key cleanup";     sim --action-names ec2:CreateTags --resource-arns "$inst" --context-entries "$(tagkeys cleanup)"
