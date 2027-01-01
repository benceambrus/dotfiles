# Custom functions
## Path extension
Function ExtendPath
{
  param (
    [Parameter(Mandatory)]
    [string]$Path,
    [string]$Context = "User"
  )

  $CurrentPath = [System.Environment]::GetEnvironmentVariable("Path", $Context)
  $NewPath = "{0}{1};" -f $CurrentPath,$Path
  [System.Environment]::SetEnvironmentVariable("Path", $NewPath, $Context)
}

# Alias commands
Function TitusUtil
{ Invoke-WebRequest -useb https://christitus.com/win | Invoke-Expression 
}
Set-Alias -Name titus -Value TitusUtil

# Add fzf to path.
$env:PATH = "C:\Users\Ambri\AppData\Local\Microsoft\WinGet\Links;$env:PATH"

# Chezmoi Git Alias
Function ChezmoiGit
{
  param (
    [Parameter(Mandatory)]
    [string]$CommitMsg
  )

  $currDir = $pwd
  cd ~\.local\share\chezmoi
  git add .
  git commit -m $CommitMsg
  git push origin main
  cd $currDir
}
Set-Alias -Name chezmoi-git -Value ChezmoiGit

# Starship
# if (Get-Command starship)
# {
#   $ENV:STARSHIP_CONFIG = "$HOME\.config\starship.toml"
#   Invoke-Expression (&starship init powershell)
# }

# Oh-my-posh
if (Get-Command -ErrorAction SilentlyContinue oh-my-posh)
{
  oh-my-posh --config $env:USERPROFILE\.config\oh-my-posh.omp.yml init pwsh | Invoke-Expression
}

# Editor
$env:Editor = "nvim"

# Let less/bat pass through Nerd Font private-use glyphs instead of showing <U+F023>
$env:LESSUTFCHARDEF = "E000-F8FF:p,F0000-FFFFD:p,100000-10FFFD:p"

# Keep bat's theme in sync with the Windows/WezTerm light/dark appearance.
# bat's automatic OSC 10/11 detection can fail on Windows, causing it to ignore
# --theme-light/--theme-dark and fall back to Monokai Extended.
function Update-BatTheme
{
  $key = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize'
  $appsUseLightTheme = (Get-ItemProperty -Path $key -Name AppsUseLightTheme -ErrorAction SilentlyContinue).AppsUseLightTheme
  $env:BAT_THEME = if ($appsUseLightTheme -eq 0) { 'everforest-dark' } else { 'everforest-light' }
}
Update-BatTheme

# Komorebi config location
$Env:KOMOREBI_CONFIG_HOME = "$Env:USERPROFILE\.config\komorebi"

# Vi-mode with cursor indicator
Set-PsReadLineOption -EditMode Vi
$OnViModeChange = [scriptblock] {
  if ($args[0] -eq 'Command')
  {
    # Set the cursor to a blinking block.
    Write-Host -NoNewLine "`e[1 q"
  } else
  {
    # Set the cursor to a blinking line.
    Write-Host -NoNewLine "`e[5 q"
  }
}
Set-PSReadLineOption -ViModeIndicator Script -ViModeChangeHandler $OnViModeChange

# LFCD
# Function lfcd { lf -print-last-dir $args | Set-Location }
# Set-Alias -Name l -Value lfcd

# PSFzf options - lazy loaded (deferred until first use)
$PSFzfInit = {
  Import-Module PSFzf
  Set-PsFzfOption -PSReadLineChordProvider 'Ctrl+t' -PSReadLineChordReverseHistory 'Ctrl+r'
  Set-PsFzfOption -EnableAliasFuzzyEdit
  Set-PsFzfOption -EnableAliasFuzzyHistory
  Set-PsFzfOption -EnableAliasFuzzyKillProcess
}

Set-PSReadLineKeyHandler -Key 'Ctrl+t' -ScriptBlock {
  if (-not (Get-Module PSFzf))
  { & $PSFzfInit 
  }
  Invoke-FzfTabCompletion
}

Set-PSReadLineKeyHandler -Key 'Ctrl+r' -ScriptBlock {
  if (-not (Get-Module PSFzf))
  { & $PSFzfInit 
  }
  Invoke-FzfPsReadlineHandlerHistory
}

function fe
{ if (-not (Get-Module PSFzf))
  { & $PSFzfInit 
  }; Invoke-FuzzyEdit @args 
}
function fh
{ if (-not (Get-Module PSFzf))
  { & $PSFzfInit 
  }; Invoke-FuzzyHistory @args 
}
function fkill
{ if (-not (Get-Module PSFzf))
  { & $PSFzfInit 
  }; Invoke-FuzzyKillProcess @args 
}
# Set-PsFzfOption -EnableAliasFuzzySetLocation # fd
# $commandOverride = [ScriptBlock]{ param($Location) Write-Host $Location }
# Set-PsFzfOption -AltCCommand $commandOverride

# Yazi cd
function y
{
  $tmp = [System.IO.Path]::GetTempFileName()
  yazi $args --cwd-file="$tmp"
  $cwd = Get-Content -Path $tmp -Encoding UTF8
  if (-not [String]::IsNullOrEmpty($cwd) -and $cwd -ne $PWD.Path)
  {
    Set-Location -LiteralPath ([System.IO.Path]::GetFullPath($cwd))
  }
  Remove-Item -Path $tmp
}
$env:YAZI_CONFIG_HOME = "$env:USERPROFILE\.config\yazi"

# Zoxide
if (Get-Command -ErrorAction SilentlyContinue zoxide)
{ 
  Invoke-Expression (& { (zoxide init powershell | Out-String) })
}

# eza
function eza-grid
{ & eza --group-directories-first --icons=always 
}
function eza-long
{ & eza --long --group-directories-first --icons=always 
}
if (Get-Command eza -ErrorAction SilentlyContinue)
{
  Set-Alias -Name ls -Value eza-grid
  Set-Alias -Name ll -Value eza-long
}

# mise-en-place
if (Get-Command mise -ErrorAction SilentlyContinue)
{
  (&mise activate pwsh) | Out-String | Invoke-Expression
}

# Zellij
$env:ZELLIJ_CONFIG_DIR = "$env:USERPROFILE\.config\zellij"

