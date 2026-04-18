# PowerShell script to create mock stubs for missing internal anthropic files
$mock_ts = "export default {}; export const mock = true; export const TungstenTool = {}; export const TungstenLiveMonitor = {}; export const REPLTool = {}; export const WORKFLOW_TOOL_NAME = '';"
$mock_tsx = "import React from 'react'; export default function Mock() { return null; }"
$mock_md = "# Mock file"

$files_ts = @(
    "src/types/connectorText.ts",
    "src/tools/TungstenTool/TungstenTool.ts",
    "src/tools/TungstenTool/TungstenLiveMonitor.ts",
    "src/tools/REPLTool/REPLTool.ts",
    "src/tools/SuggestBackgroundPRTool/SuggestBackgroundPRTool.ts",
    "src/tools/VerifyPlanExecutionTool/VerifyPlanExecutionTool.ts",
    "src/services/compact/snipCompact.ts",
    "src/utils/protectedNamespace.ts",
    "src/commands/assistant/assistant.ts",
    "src/commands/agents-platform/index.ts",
    "src/entrypoints/sdk/coreTypes.generated.ts",
    "src/services/compact/cachedMicrocompact.ts",
    "src/tools/WorkflowTool/constants.ts"
)

$files_tsx = @(
    "src/components/agents/SnapshotUpdateDialog.tsx",
    "src/assistant/AssistantSessionChooser.tsx"
)

$files_md = @(
    "src/skills/bundled/verify/examples/cli.md",
    "src/skills/bundled/verify/examples/server.md",
    "src/skills/bundled/verify/SKILL.md"
)

foreach ($f in $files_ts) {
    if (-not (Test-Path (Split-Path $f))) { New-Item -ItemType Directory -Force -Path (Split-Path $f) | Out-Null }
    Set-Content -Path $f -Value $mock_ts
}

foreach ($f in $files_tsx) {
    if (-not (Test-Path (Split-Path $f))) { New-Item -ItemType Directory -Force -Path (Split-Path $f) | Out-Null }
    Set-Content -Path $f -Value $mock_tsx
}

foreach ($f in $files_md) {
    if (-not (Test-Path (Split-Path $f))) { New-Item -ItemType Directory -Force -Path (Split-Path $f) | Out-Null }
    Set-Content -Path $f -Value $mock_md
}

Write-Host "Mocks generated."
