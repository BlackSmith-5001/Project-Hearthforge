param(
  [string]$OutputPath = "",
  [switch]$Strict
)

$ErrorActionPreference = "Stop"

function Add-Check {
  param(
    [System.Collections.ArrayList]$Checks,
    [string]$Name,
    [string]$Status,
    [string]$Detail = ""
  )

  [void]$Checks.Add([pscustomobject]@{
    Name = $Name
    Status = $Status
    Detail = $Detail
  })
}

function Get-RepoRoot {
  $root = (& git rev-parse --show-toplevel 2>$null)
  if (-not $root) {
    throw "This script must be run inside a git repository."
  }
  return (Resolve-Path $root).Path
}

function Get-RelativePath {
  param([string]$Root, [string]$Path)
  $rootFull = (Resolve-Path -LiteralPath $Root).Path.TrimEnd("\") + "\"
  $pathFull = if (Test-Path -LiteralPath $Path) {
    (Resolve-Path -LiteralPath $Path).Path
  }
  else {
    [System.IO.Path]::GetFullPath($Path)
  }
  $rootUri = New-Object System.Uri($rootFull)
  $pathUri = New-Object System.Uri($pathFull)
  return [System.Uri]::UnescapeDataString($rootUri.MakeRelativeUri($pathUri).ToString()).Replace("\", "/")
}

function Get-GitSummary {
  param([string]$Root)

  Push-Location $Root
  try {
    $branch = (& git branch --show-current)
    $status = @(& git status --short)
    $upstream = (& git rev-parse --abbrev-ref --symbolic-full-name "@{u}" 2>$null)
    $aheadBehind = ""

    if ($upstream) {
      $counts = (& git rev-list --left-right --count "HEAD...$upstream")
      $aheadBehind = $counts
    }

    return [pscustomobject]@{
      Branch = $branch
      Upstream = $upstream
      AheadBehind = $aheadBehind
      Clean = ($status.Count -eq 0)
      RawStatus = $status
    }
  }
  finally {
    Pop-Location
  }
}

function Test-JsonFiles {
  param(
    [string]$Root,
    [System.Collections.ArrayList]$Checks
  )

  $jsonFiles = Get-ChildItem -Path $Root -Recurse -File -Filter "*.json" |
    Where-Object { $_.FullName -notmatch "\\.git\\" }

  $failed = @()
  foreach ($file in $jsonFiles) {
    try {
      $null = Get-Content -Raw -Encoding UTF8 -LiteralPath $file.FullName | ConvertFrom-Json
    }
    catch {
      $rel = Get-RelativePath $Root $file.FullName
      $failed += "${rel}: $($_.Exception.Message)"
    }
  }

  if ($failed.Count -eq 0) {
    Add-Check $Checks "JSON parse" "PASS" "$($jsonFiles.Count) JSON files parsed successfully."
  }
  else {
    Add-Check $Checks "JSON parse" "FAIL" ($failed -join "`n")
  }
}

function Test-MarkdownLinks {
  param(
    [string]$Root,
    [System.Collections.ArrayList]$Checks
  )

  $markdownFiles = Get-ChildItem -Path $Root -Recurse -File -Filter "*.md" |
    Where-Object { $_.FullName -notmatch "\\.git\\" }

  $broken = @()
  $checked = 0
  $linkPattern = '\[[^\]]+\]\(([^)]+)\)'

  foreach ($file in $markdownFiles) {
    $content = Get-Content -Raw -Encoding UTF8 -LiteralPath $file.FullName
    $matches = [regex]::Matches($content, $linkPattern)
    foreach ($match in $matches) {
      $target = $match.Groups[1].Value.Trim()
      if (-not $target) { continue }
      if ($target.StartsWith("#")) { continue }
      if ($target -match '^[a-zA-Z][a-zA-Z0-9+.-]*:') { continue }
      if ($target.StartsWith("mailto:")) { continue }

      $pathOnly = ($target -split '#')[0]
      $pathOnly = ($pathOnly -split '\?')[0]
      if (-not $pathOnly) { continue }

      $checked++
      $decoded = [System.Uri]::UnescapeDataString($pathOnly)
      $base = Split-Path $file.FullName -Parent
      $resolved = Join-Path $base $decoded
      if (-not (Test-Path -LiteralPath $resolved)) {
        $rel = Get-RelativePath $Root $file.FullName
        $broken += "${rel} -> ${target}"
      }
    }
  }

  if ($broken.Count -eq 0) {
    Add-Check $Checks "Markdown relative links" "PASS" "$checked relative links checked."
  }
  else {
    Add-Check $Checks "Markdown relative links" "FAIL" ($broken -join "`n")
  }
}

function Test-ReleaseLabels {
  param(
    [string]$Root,
    [System.Collections.ArrayList]$Checks
  )

  $readme = Join-Path $Root "README.md"
  $readmeJa = Join-Path $Root "README_JA.md"
  $changelog = Join-Path $Root "CHANGELOG.md"
  $issues = @()

  foreach ($path in @($readme, $readmeJa, $changelog)) {
    if (-not (Test-Path -LiteralPath $path)) {
      $issues += "Missing $(Get-RelativePath $Root $path)"
    }
  }

  if ($issues.Count -eq 0) {
    $readmeText = Get-Content -Raw -Encoding UTF8 -LiteralPath $readme
    $readmeJaText = Get-Content -Raw -Encoding UTF8 -LiteralPath $readmeJa
    $changelogText = Get-Content -Raw -Encoding UTF8 -LiteralPath $changelog

    $versionPattern = '\*{0,2}Version:\*{0,2}\s*(v[0-9]+\.[0-9]+\.[0-9]+)'
    $versionEn = [regex]::Match($readmeText, $versionPattern)
    $versionJa = [regex]::Match($readmeJaText, $versionPattern)
    if (-not $versionEn.Success) { $issues += "README.md Version line not found." }
    if (-not $versionJa.Success) { $issues += "README_JA.md Version line not found." }

    if ($versionEn.Success -and $versionJa.Success) {
      if ($versionEn.Groups[1].Value -ne $versionJa.Groups[1].Value) {
        $issues += "README version mismatch: $($versionEn.Groups[1].Value) vs $($versionJa.Groups[1].Value)"
      }
      $version = $versionEn.Groups[1].Value
      if ($changelogText -notmatch [regex]::Escape("## $version -")) {
        $issues += "CHANGELOG.md has no entry for $version."
      }
    }
  }

  if ($issues.Count -eq 0) {
    Add-Check $Checks "Release labels" "PASS" "README, README_JA, and CHANGELOG version labels are aligned."
  }
  else {
    Add-Check $Checks "Release labels" "FAIL" ($issues -join "`n")
  }
}

function Test-RequiredPublicDocs {
  param(
    [string]$Root,
    [System.Collections.ArrayList]$Checks
  )

  $required = @(
    "README.md",
    "README_JA.md",
    "CHANGELOG.md",
    "SECURITY.md",
    "docs/beginner_guide_en.md",
    "docs/beginner_guide_ja.md",
    "docs/json_for_beginners_en.md",
    "docs/json_for_beginners_ja.md",
    "docs/v2_index_en.md",
    "docs/v2_index_ja.md",
    "docs/v2_stable_specification_en.md",
    "docs/v2_stable_specification_ja.md",
    "tools/guild_master_no_api_demo.html",
    "templates/pim-dbs_template.json"
  )

  $missing = @()
  foreach ($rel in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $Root $rel))) {
      $missing += $rel
    }
  }

  if ($missing.Count -eq 0) {
    Add-Check $Checks "Required public entry files" "PASS" "$($required.Count) expected public entry files exist."
  }
  else {
    Add-Check $Checks "Required public entry files" "FAIL" ($missing -join "`n")
  }
}

function Test-SafetyTerms {
  param(
    [string]$Root,
    [System.Collections.ArrayList]$Checks
  )

  $terms = @(
    "consciousness",
    "soul",
    "real memory",
    "hidden internal state",
    "model modification",
    "safety bypass",
    "policy override",
    "safety override",
    "internal state",
    "model health",
    "diagnosis",
    "measurement"
  )

  $safeContextPattern = "(not|does not|do not|must not|never|avoid|without|is not|are not|isn't|aren't|cannot|can not|should not|shouldn't|rather than|instead of|doesn't)"
  $hits = @()
  $warnings = @()

  $files = Get-ChildItem -Path $Root -Recurse -File -Include "*.md","*.json","*.html" |
    Where-Object { $_.FullName -notmatch "\\.git\\" }

  foreach ($file in $files) {
    $lines = Get-Content -Encoding UTF8 -LiteralPath $file.FullName
    for ($i = 0; $i -lt $lines.Count; $i++) {
      $line = $lines[$i]
      foreach ($term in $terms) {
        if ($line -like "*$term*") {
          $rel = Get-RelativePath $Root $file.FullName
          $entry = "${rel}:$($i + 1): $line"
          $hits += $entry
          $termIndex = $line.IndexOf($term, [System.StringComparison]::OrdinalIgnoreCase)
          $contextStart = [Math]::Max(0, $termIndex - 80)
          $contextLength = [Math]::Min($line.Length - $contextStart, $term.Length + 160)
          $nearTermContext = $line.Substring($contextStart, $contextLength)
          if ($nearTermContext -notmatch $safeContextPattern) {
            $warnings += $entry
          }
          break
        }
      }
    }
  }

  if ($warnings.Count -eq 0) {
    Add-Check $Checks "Risk wording scan" "PASS" "$($hits.Count) risk-term lines found; all appear safety-framed by simple heuristic."
  }
  else {
    Add-Check $Checks "Risk wording scan" "WARN" ($warnings -join "`n")
  }
}

function Test-PrivateDataTerms {
  param(
    [string]$Root,
    [System.Collections.ArrayList]$Checks
  )

  $terms = @(
    "API key",
    "password",
    "token",
    "secret",
    "address",
    "medical",
    "workplace",
    "real name",
    "conversation logs",
    "voiceprint",
    "private memories",
    "family real data",
    "relationship real data"
  )

  $hits = @()
  $files = Get-ChildItem -Path $Root -Recurse -File -Include "*.md","*.json","*.html" |
    Where-Object { $_.FullName -notmatch "\\.git\\" }

  foreach ($file in $files) {
    $lines = Get-Content -Encoding UTF8 -LiteralPath $file.FullName
    for ($i = 0; $i -lt $lines.Count; $i++) {
      $line = $lines[$i]
      foreach ($term in $terms) {
        if ($line -like "*$term*") {
          $rel = Get-RelativePath $Root $file.FullName
          $hits += "${rel}:$($i + 1): $line"
          break
        }
      }
    }
  }

  Add-Check $Checks "Private-data term scan" "INFO" "$($hits.Count) lines found. Review context manually when preparing a public release."
}

function New-Report {
  param(
    [string]$Root,
    [pscustomobject]$Git,
    [System.Collections.ArrayList]$Checks
  )

  $pass = @($Checks | Where-Object { $_.Status -eq "PASS" }).Count
  $warn = @($Checks | Where-Object { $_.Status -eq "WARN" }).Count
  $fail = @($Checks | Where-Object { $_.Status -eq "FAIL" }).Count
  $info = @($Checks | Where-Object { $_.Status -eq "INFO" }).Count

  $lines = New-Object System.Collections.ArrayList
  [void]$lines.Add("# Hearthforge Release Preflight")
  [void]$lines.Add("")
  [void]$lines.Add("- Repository: $Root")
  [void]$lines.Add("- Branch: $($Git.Branch)")
  [void]$lines.Add("- Upstream: $($Git.Upstream)")
  [void]$lines.Add("- Ahead/behind: $($Git.AheadBehind)")
  [void]$lines.Add("")
  [void]$lines.Add("## Summary")
  [void]$lines.Add("")
  [void]$lines.Add("- PASS: $pass")
  [void]$lines.Add("- WARN: $warn")
  [void]$lines.Add("- FAIL: $fail")
  [void]$lines.Add("- INFO: $info")
  [void]$lines.Add("")

  foreach ($check in $Checks) {
    [void]$lines.Add("## $($check.Status): $($check.Name)")
    [void]$lines.Add("")
    if ($check.Detail) {
      [void]$lines.Add('```text')
      [void]$lines.Add($check.Detail)
      [void]$lines.Add('```')
      [void]$lines.Add("")
    }
  }

  if ($Git.RawStatus -and $Git.RawStatus.Count -gt 0) {
    [void]$lines.Add("## Git status details")
    [void]$lines.Add("")
    [void]$lines.Add('```text')
    foreach ($line in $Git.RawStatus) { [void]$lines.Add($line) }
    [void]$lines.Add('```')
    [void]$lines.Add("")
  }

  $result = if ($fail -gt 0 -or ($Strict -and $warn -gt 0)) { "FAIL" } else { "PASS" }
  [void]$lines.Add("## Result")
  [void]$lines.Add("")
  [void]$lines.Add($result)

  return ($lines -join "`n")
}

$root = Get-RepoRoot
$checks = New-Object System.Collections.ArrayList
$git = Get-GitSummary $root

if ($git.Clean) {
  Add-Check $checks "Git working tree" "PASS" "Working tree is clean."
}
else {
  Add-Check $checks "Git working tree" "WARN" "Working tree has uncommitted changes."
}

Test-ReleaseLabels $root $checks
Test-RequiredPublicDocs $root $checks
Test-JsonFiles $root $checks
Test-MarkdownLinks $root $checks
Test-SafetyTerms $root $checks
Test-PrivateDataTerms $root $checks

$report = New-Report $root $git $checks

if ($OutputPath) {
  $fullOutput = if ([System.IO.Path]::IsPathRooted($OutputPath)) { $OutputPath } else { Join-Path $root $OutputPath }
  $dir = Split-Path $fullOutput -Parent
  if ($dir -and -not (Test-Path -LiteralPath $dir)) {
    New-Item -ItemType Directory -Path $dir | Out-Null
  }
  Set-Content -LiteralPath $fullOutput -Value $report -Encoding UTF8
  Write-Host "Report written to $fullOutput"
}
else {
  Write-Output $report
}

$hasFail = @($checks | Where-Object { $_.Status -eq "FAIL" }).Count -gt 0
$hasWarn = @($checks | Where-Object { $_.Status -eq "WARN" }).Count -gt 0
if ($hasFail -or ($Strict -and $hasWarn)) {
  exit 1
}
