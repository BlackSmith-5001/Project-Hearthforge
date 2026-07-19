# Hearthforge Scripts

This folder contains maintainer-side helper scripts for Project Hearthforge.

## Release preflight

Run the release preflight from the repository root:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts\hearthforge-preflight.ps1
```

Write a Markdown report:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts\hearthforge-preflight.ps1 -OutputPath tmp\preflight-report.md
```

Treat warnings as failures:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts\hearthforge-preflight.ps1 -Strict
```

The script is a review helper, not a validator or release authority. It checks common public-release risks such as JSON parse errors, broken Markdown links, release-label mismatch, missing public entry files, risk wording, and private-data review terms.
