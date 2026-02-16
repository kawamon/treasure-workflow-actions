# Treasure Workflow Actions

GitHub Action for deploying [Treasure Workflow](https://docs.treasuredata.com/display/public/PD/Treasure+Workflow) projects to Treasure Data CDP.

## Features

- 🚀 Automatic deployment on git push
- ✅ Built-in workflow validation (digdag check)
- 🔒 Secure API key management via GitHub Secrets
- 🌏 Multi-region support (US, Tokyo, EU01, AP02)
- 📊 Detailed logging with GitHub Actions commands

## Usage

### Basic Example

```yaml
name: Deploy to Treasure Workflow

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Deploy Workflow
        uses: kawamon/treasure-workflow-actions@v1
        with:
          td_wf_endpoint: https://api-workflow.treasuredata.com
          td_master_apikey: ${{ secrets.TD_MASTER_APIKEY }}
          td_wf_project_name: my_workflow_project
```

### Inputs

| Input | Description | Required | Default |
|-------|-------------|----------|---------|
| `td_wf_endpoint` | Treasure Workflow API endpoint | No | `https://api-workflow.treasuredata.com` |
| `td_master_apikey` | Treasure Data Master API Key | Yes | - |
| `td_wf_project_name` | Workflow project name | Yes | - |

### Supported Regions

| Region | Endpoint |
|--------|----------|
| US | `https://api-workflow.treasuredata.com` |
| Tokyo | `https://api-workflow.treasuredata.co.jp` |
| EU01 | `https://api-workflow.eu01.treasuredata.com` |
| AP02 | `https://api-workflow.ap02.treasuredata.com` |

## Setup

1. **Create Master API Key** in Treasure Data Console
2. **Add GitHub Secret**: `TD_MASTER_APIKEY`
3. **Create Workflow File**: `.github/workflows/deploy.yml`

## Troubleshooting

### Error: "HTTP 401 Unauthorized"
- Verify `TD_MASTER_APIKEY` secret exists
- Check the API key is valid in TD Console

### Error: "Workflow validation failed"
- Check syntax errors in `.dig` files
- Test locally with `td wf check`

## License

Apache License 2.0

## Credits

Based on [toru-takahashi/treasure-workflow-actions](https://github.com/toru-takahashi/treasure-workflow-actions) (v0.0.2).
