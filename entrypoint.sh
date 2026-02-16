#!/bin/bash
set -euo pipefail

# Color output for GitHub Actions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "::group::Validating inputs"
if [ -z "$TD_MASTER_APIKEY" ]; then
  echo "::error::TD_MASTER_APIKEY is not set"
  exit 1
fi

if [ -z "$TD_WF_PROJECT_NAME" ]; then
  echo "::error::TD_WF_PROJECT_NAME is not set"
  exit 1
fi

TD_WF_ENDPOINT=${TD_WF_ENDPOINT:-https://api-workflow.treasuredata.com}
echo -e "${GREEN}✓${NC} Endpoint: $TD_WF_ENDPOINT"
echo -e "${GREEN}✓${NC} Project: $TD_WF_PROJECT_NAME"
echo "::endgroup::"

echo "::group::Checking workflow syntax"
if ! digdag check; then
  echo "::error::Workflow validation failed. Please check your .dig files."
  exit 1
fi
echo -e "${GREEN}✓${NC} Workflow syntax is valid"
echo "::endgroup::"

echo "::group::Pushing to Treasure Workflow"
if digdag push "$TD_WF_PROJECT_NAME" \
  -e "$TD_WF_ENDPOINT" \
  -X client.http.headers.authorization="TD1 $TD_MASTER_APIKEY"; then
  echo -e "${GREEN}✓${NC} Successfully deployed to Treasure Workflow"
  echo "::notice::Project '$TD_WF_PROJECT_NAME' has been deployed successfully"
else
  echo "::error::Failed to push workflow to Treasure Data CDP"
  exit 1
fi
echo "::endgroup::"
