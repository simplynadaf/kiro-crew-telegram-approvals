#!/usr/bin/env bash
# Create or delete the two throwaway EBS volumes used in the demo (1 GiB gp3 each, about $0.08/month each).
# Usage: scripts/demo-volumes.sh create|delete|list   (env: REGION, default us-east-1; AZ, default ${REGION}a)
set -euo pipefail
REGION="${REGION:-us-east-1}"; AZ="${AZ:-${REGION}a}"; TAG="kiro-crew-telegram-demo"

ids() {
  aws ec2 describe-volumes --region "$REGION" --filters "Name=tag:Project,Values=$TAG" \
    --query 'Volumes[].VolumeId' --output text
}

case "${1:-}" in
  create)
    for name in old-build-cache test-db-restore; do
      aws ec2 create-volume --region "$REGION" --availability-zone "$AZ" --size 1 --volume-type gp3 \
        --tag-specifications "ResourceType=volume,Tags=[{Key=Name,Value=$name},{Key=Project,Value=$TAG}]" \
        --query VolumeId --output text
    done ;;
  delete)
    for v in $(ids); do aws ec2 delete-volume --region "$REGION" --volume-id "$v" && echo "deleted $v"; done ;;
  list)
    aws ec2 describe-volumes --region "$REGION" --filters "Name=tag:Project,Values=$TAG" \
      --query 'Volumes[].{Id:VolumeId,Name:Tags[?Key==`Name`]|[0].Value,State:State,Size:Size}' --output table ;;
  *) echo "usage: $0 create|delete|list" >&2; exit 2 ;;
esac
