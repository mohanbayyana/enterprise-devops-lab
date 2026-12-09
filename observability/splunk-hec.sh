#!/usr/bin/env bash
set -euo pipefail
: "${SPLUNK_HEC_URL:?Set HTTPS HEC event endpoint}"
: "${SPLUNK_HEC_TOKEN:?Set HEC token}"
[[ "$SPLUNK_HEC_URL" == https://* ]]
kubectl logs -l app.kubernetes.io/instance=devops-demo --all-containers=true --tail=100 | jq -Rc '{event: ., sourcetype: "kube:container:devops-demo", source: "enterprise-devops-lab"}' | curl --fail-with-body --silent --show-error -H "Authorization: Splunk $SPLUNK_HEC_TOKEN" -H 'Content-Type: application/json' --data-binary @- "$SPLUNK_HEC_URL" | jq -e '.code == 0'
