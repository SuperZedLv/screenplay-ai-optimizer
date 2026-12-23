param([string]$PackageRoot = $PSScriptRoot)
$ErrorActionPreference = 'Stop'
$manifest = Get-Content -LiteralPath (Join-Path $PackageRoot 'manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$missing = @($manifest.files | Where-Object { -not (Test-Path -LiteralPath (Join-Path $PackageRoot $_) -PathType Leaf) })
if ($missing.Count -gt 0) { throw "Missing files: $($missing -join ', ')" }
$prompt = Get-Content -LiteralPath (Join-Path $PackageRoot $manifest.entrypoint) -Raw -Encoding UTF8
$run = Get-Content -LiteralPath (Join-Path $PackageRoot '10_运行记录模板.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$checks = [ordered]@{
  manifest_version = ($manifest.version -eq '1.2.1')
  file_completeness = ($missing.Count -eq 0)
  domestic_policy = ($prompt.Contains('国内剧：保留原中文对白'))
  scope_confirmation = ($prompt.Contains('这次清到一卡前，还是清全本'))
  original_dialogue_lock = ($prompt.Contains('英文正文逐字保留'))
  evidence_gate = ($prompt.Contains('抽帧只算抽样'))
  budget_gate = ($prompt.Contains('已花费+在途预占+新任务估算'))
  retry_gate = ($prompt.Contains('无法核实则暂停该提交'))
  delivery_gate = ($prompt.Contains('没有未关闭blocker/major'))
  template_not_evidence = ($run.template -eq $true -and $run.evidence_level -eq 'configuration_only')
  review_not_preapproved = ($run.review.visual -eq 'unverified' -and $run.review.audio -eq 'unverified' -and -not $run.review.final_export_reviewed)
  no_fabricated_task_ids = ($null -eq $run.run_id -and $run.tasks.Count -eq 0)
  limits_consistent = ($run.limits.max_repairs_per_shot -eq 2 -and $run.limits.max_project_repair_rounds -eq 3)
}
[pscustomobject]@{kind='static_package_validation_only'; checks=$checks; file_count=$manifest.files.Count; passed=(@($checks.Values | Where-Object { $_ -eq $false }).Count -eq 0)} | ConvertTo-Json -Depth 5
if (@($checks.Values | Where-Object { $_ -eq $false }).Count -gt 0) { exit 1 }
