# Repository guidance

## What this repository does

`Microsoft.PowerShell_profile.ps1` is the source for the interactive PowerShell profile linked from the active host's `$PROFILE` path. On shell startup, it calls `Set-PSReadLineOption -Colors` with a hashtable of color values for PSReadLine token categories. The script configures command-line display colors; it does not define aliases, functions, or prompt behavior.

The Windows profile location depends on the PowerShell host: Windows PowerShell 5.1 usually uses `Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1`, while PowerShell 7+ usually uses `Documents\PowerShell\Microsoft.PowerShell_profile.ps1`. `$PROFILE` in the running host is authoritative.

## Commands

There is no build, lint, or test suite configured. To validate PowerShell syntax from the repository root, run:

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

This is the focused check for the profile script; it parses the file without executing it or changing the current shell's PSReadLine options.

## Code conventions

- Keep interactive token colors together in the `Set-PSReadLineOption -Colors` hashtable in `Microsoft.PowerShell_profile.ps1`.
- Use PSReadLine token-category names as the hashtable keys and quoted hexadecimal color strings as values, following the existing entry style.
