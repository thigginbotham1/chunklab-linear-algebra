# Linear Algebra ChunkLab launcher updater.
# Tries a fast-forward-only GitHub update before the Windows batch launcher opens index.html.
# Works offline; never deletes student browser progress or changes local course files on failure.
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $MyInvocation.MyCommand.Path
$stateDir = Join-Path $env:LOCALAPPDATA 'LinearChunkLab'
try { New-Item -Path $stateDir -ItemType Directory -Force | Out-Null } catch { exit 0 }
$logFile = Join-Path $stateDir 'last-update.txt'
function Write-Status([string]$message) {
    try { ('{0}  {1}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $message) | Set-Content -Path $logFile -Encoding UTF8 } catch {}
}
try {
    if (-not (Test-Path (Join-Path $repo '.git'))) {
        Write-Status 'Skipped: this is not a Git clone. Clone with GitHub Desktop for automatic updates.'
        exit 0
    }
    $git = $null
    $cmd = Get-Command git.exe -ErrorAction SilentlyContinue
    if ($cmd) { $git = $cmd.Source }
    if (-not $git) {
        $desktopRoot = Join-Path $env:LOCALAPPDATA 'GitHubDesktop'
        $apps = @(Get-ChildItem -Path $desktopRoot -Directory -Filter 'app-*' -ErrorAction SilentlyContinue | Sort-Object Name -Descending)
        foreach ($app in $apps) {
            foreach ($rel in @('resources\app\git\cmd\git.exe','resources\app\git\mingw64\bin\git.exe','resources\app\git\bin\git.exe')) {
                $candidate = Join-Path $app.FullName $rel
                if (Test-Path $candidate) { $git = $candidate; break }
            }
            if ($git) { break }
        }
    }
    if (-not $git) {
        Write-Status 'Skipped: git.exe not found. Use GitHub Desktop: Fetch origin / Pull origin.'
        exit 0
    }
    $env:GIT_TERMINAL_PROMPT = '0'
    $env:GCM_INTERACTIVE = 'Never'
    $branchName = (& $git -C $repo branch --show-current 2>$null)
    if ($LASTEXITCODE -ne 0 -or $branchName.Trim() -ne 'main') {
        Write-Status 'Skipped: repository is not on main branch.'
        exit 0
    }
    $dirty = (& $git -C $repo status --porcelain 2>$null)
    if ($LASTEXITCODE -ne 0 -or $dirty) {
        Write-Status 'Skipped: local changes detected; will not update automatically.'
        exit 0
    }
    $arguments = '-C "' + $repo.Replace('"','') + '" -c credential.interactive=never pull --ff-only'
    $proc = Start-Process -FilePath $git -ArgumentList $arguments -PassThru -WindowStyle Hidden
    if (-not $proc.WaitForExit(12000)) {
        try { $proc.Kill() } catch {}
        Write-Status 'Update timed out after 12 seconds; opening the existing local lessons.'
    } elseif ($proc.ExitCode -eq 0) {
        Write-Status 'GitHub update succeeded (or the local copy was already current).'
    } else {
        Write-Status ('Update skipped/failed (Git exit code {0}); opening local lessons.' -f $proc.ExitCode)
    }
} catch {
    Write-Status ('Update skipped: ' + $_.Exception.Message)
}
