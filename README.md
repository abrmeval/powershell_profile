# PowerShell Profile

This repository contains a PowerShell profile script that customizes the colors used by PSReadLine when displaying commands in an interactive shell.

## Profile location on Windows

PowerShell loads the profile at the path stored in `$PROFILE`. The usual paths are:

- Windows PowerShell 5.1: `Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1`
- PowerShell 7+: `Documents\PowerShell\Microsoft.PowerShell_profile.ps1`

`Documents` is under your Windows user folder and may be redirected (for example, into OneDrive). To see the exact profile path for the current host, run:

```powershell
$PROFILE
```

The original profile path contains a symbolic link that references this repository's `Microsoft.PowerShell_profile.ps1`. To verify the link and its target:

```powershell
Get-Item $PROFILE | Format-List FullName, LinkType, Target
```

## Validation

There is no build, lint, or automated test suite in this repository. Parse the profile for PowerShell syntax errors with:

```powershell
$tokens = $null
$errors = $null
[System.Management.Automation.Language.Parser]::ParseFile(
    (Resolve-Path .\Microsoft.PowerShell_profile.ps1),
    [ref]$tokens,
    [ref]$errors
) > $null
if ($errors.Count) {
    $errors | Format-List
    exit 1
}
"Syntax OK"
```

Run this from the repository root in PowerShell. It checks this profile script without applying its settings to the current session.
