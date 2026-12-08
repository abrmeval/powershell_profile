Set-PSReadLineOption -Colors @{
    Default   = "#94D4C5"   # same as terminal foreground
    Command   = "#7CF5A5"   # vivid green
    Parameter = "#6CB6E8"   # soft blue
    Operator  = "#82B5AA"   # brighter than before, still quieter than text
    Variable  = "#4FD1E0"   # saturated cyan
    String    = "#EBC96F"   # warm gold
    Number    = "#E8749F"   # rose
    Type      = "#B0ACF5"   # soft violet
    Member    = "#BDEBDF"   # paler than the text
    Keyword   = "#F59565"   # orange
    Comment   = "#719C91"   # raised so it survives the transparency
    Error     = "#ec160b"   # red 
}

# Setting an ALIAS for the script to create a Symbolic Link from anywhere in PowerShell only
Set-Alias -Name SymbolicLink -Value "D:\shell_scripts\CreateSymbolicLink.ps1"