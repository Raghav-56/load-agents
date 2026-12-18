# Give Claude Code, Codex and OpenCode stable paths on Windows: put the
# directories that hold their binaries, through mise's `latest` install
# junctions, at the front of the user PATH. mise moves `latest` on every
# upgrade, so apps that start an agent from PATH (T3 Code, editors) always
# run the version mise manages.
#
# Directories rather than links to the .exe files: Windows reports a linked
# program's own path as the link, and Codex finds its helper programs next to
# its own path, so a link in ~\.local\bin would break it.
#
# Runs after dotfiles, before tools are installed, so an entry may point at a
# directory that appears only when `mise install` finishes. Safe to run again.
# New processes see the change; running ones keep their PATH.
$ErrorActionPreference = 'Stop'

$data = if ($env:MISE_DATA_DIR) { $env:MISE_DATA_DIR } else { Join-Path $env:LOCALAPPDATA 'mise' }
$installs = Join-Path $data 'installs'
$wanted = @(
    (Join-Path $installs 'claude\latest'),
    (Join-Path $installs 'codex\latest\bin'),
    (Join-Path $installs 'opencode\latest')
)

$current = [Environment]::GetEnvironmentVariable('Path', 'User')
$entries = @($current -split ';' | Where-Object { $_ -ne '' })
$rest = @($entries | Where-Object { $wanted -notcontains $_.TrimEnd('\') })
$updated = ($wanted + $rest) -join ';'

if ($updated -ne $current) {
    [Environment]::SetEnvironmentVariable('Path', $updated, 'User')
    foreach ($dir in $wanted) { Write-Output "agents: user PATH starts with $dir" }
}
