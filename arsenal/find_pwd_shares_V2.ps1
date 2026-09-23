# ============================================================
# Share Credential/Secret Enumeration
# 
# Can be used with output from Invoke-Sharefinder
# ============================================================

$SharesFile = ".\shares.txt"

# File types to inspect
$Extensions = @(
    "*.xml",
    "*.ini",
    "*.ps1",
    "*.txt",
    "*.vba",
    "*.vbs",
    "*.sql",
    "*.php",
    "*.asp",
    "*.aspx",
    "*.conf",
    "*.config"
)

# Patterns to search for
$Pattern = '(?i)(password|passwd|pwd|token|pass|cpassword|username|user|connectionstring)'

# Output
$ResultsFile = ".\share-findings.txt"

# ============================================================
# Initialization
# ============================================================

if (-not (Test-Path $SharesFile)) {
    Write-Host "[!] Shares file not found: $SharesFile" -ForegroundColor Red
    exit 1
}

$Shares = Get-Content $SharesFile |
    ForEach-Object { $_.Trim() } |
    Where-Object {
        $_ -and
        -not $_.StartsWith("#")
    } |
    Select-Object -Unique

if ($Shares.Count -eq 0) {
    Write-Host "[!] No shares found in $SharesFile" -ForegroundColor Red
    exit 1
}

# Compile regex once
$Regex = [regex]::new($Pattern)

# Counters
$TotalShares       = $Shares.Count
$CurrentShare      = 0
$TotalFiles        = 0
$TotalMatches      = 0
$TotalErrors       = 0

$OverallTimer = [System.Diagnostics.Stopwatch]::StartNew()

# Clear previous output
if (Test-Path $ResultsFile) {
    Remove-Item $ResultsFile -Force
}

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " Share Credential/Secret Enumeration" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "[*] Shares           : $TotalShares"
Write-Host "[*] File extensions  : $($Extensions -join ', ')"
Write-Host "[*] Pattern          : $Pattern"
Write-Host "[*] Results          : $ResultsFile"
Write-Host ""

# ============================================================
# Process each share
# ============================================================

foreach ($Share in $Shares) {

    $CurrentShare++
    $ShareTimer = [System.Diagnostics.Stopwatch]::StartNew()

    Write-Host ""
    Write-Host "[$CurrentShare/$TotalShares] Scanning: $Share" -ForegroundColor Yellow
    Write-Host "------------------------------------------------------------"

    # --------------------------------------------------------
    # Validate/access share
    # --------------------------------------------------------

    if (-not (Test-Path -LiteralPath $Share)) {
        Write-Host "[!] Unable to access: $Share" -ForegroundColor Red
        Add-Content $ResultsFile "[ERROR] Unable to access: $Share"
        $TotalErrors++
        continue
    }

    # --------------------------------------------------------
    # Enumerate files
    # --------------------------------------------------------

    Write-Host "[*] Enumerating files..." -ForegroundColor DarkGray

    $EnumerationTimer = [System.Diagnostics.Stopwatch]::StartNew()

    try {
        $Items = Get-ChildItem `
            -LiteralPath $Share `
            -Recurse `
            -File `
            -Include $Extensions `
            -ErrorAction SilentlyContinue |
            Where-Object {
                $_.Extension -in @(
                    ".xml",
                    ".ini",
                    ".ps1",
                    ".txt",
                    ".vba",
                    ".vbs",
                    ".sql",
                    ".php",
                    ".asp",
                    ".aspx",
                    ".conf",
                    ".config"
                )
            }
    }
    catch {
        Write-Host "[!] Enumeration error: $($_.Exception.Message)" -ForegroundColor Red
        $TotalErrors++
        continue
    }

    $EnumerationTimer.Stop()

    $FileCount = @($Items).Count
    $TotalFiles += $FileCount

    Write-Host "[+] Found $FileCount files" -ForegroundColor Green
    Write-Host "[*] Enumeration time: $($EnumerationTimer.Elapsed.ToString('hh\:mm\:ss'))"

    if ($FileCount -eq 0) {
        Write-Host "[*] Nothing to scan."
        $ShareTimer.Stop()
        continue
    }

    # --------------------------------------------------------
    # Scan files
    # --------------------------------------------------------

    Write-Host "[*] Searching file contents..." -ForegroundColor DarkGray

    $FileNumber = 0
    $ShareMatches = 0

    foreach ($File in $Items) {

        $FileNumber++

        # Progress calculation
        $Percent = [math]::Round(($FileNumber / $FileCount) * 100, 1)

        # Calculate elapsed time
        $Elapsed = $ShareTimer.Elapsed

        # ETA
        if ($FileNumber -gt 0) {
            $SecondsPerFile = $Elapsed.TotalSeconds / $FileNumber
            $RemainingFiles = $FileCount - $FileNumber
            $RemainingSeconds = $SecondsPerFile * $RemainingFiles
            $ETA = [TimeSpan]::FromSeconds($RemainingSeconds)
        }
        else {
            $ETA = [TimeSpan]::Zero
        }

        Write-Progress `
            -Activity "Scanning $Share" `
            -Status "$FileNumber / $FileCount files | $Percent% | ETA: $($ETA.ToString('hh\:mm\:ss'))" `
            -PercentComplete $Percent

        # ----------------------------------------------------
        # Read file
        # ----------------------------------------------------

        try {

            $LineNumber = 0

            foreach ($Line in [System.IO.File]::ReadLines($File.FullName)) {

                $LineNumber++

                if ($Regex.IsMatch($Line)) {

                    $TotalMatches++
                    $ShareMatches++

                    $Finding = "[+] Pattern found: $($File.FullName) [Line $LineNumber]`n    $($Line.Trim())"

                    Write-Host $Finding -ForegroundColor Green

                    Add-Content -Path $ResultsFile -Value $Finding

                }
            }

        }
        catch {
            $TotalErrors++

            Write-Host `
                "[!] Could not read $($File.FullName): $($_.Exception.Message)" `
                -ForegroundColor DarkYellow
        }
    }

    Write-Progress -Activity "Scanning $Share" -Completed

    $ShareTimer.Stop()

    # --------------------------------------------------------
    # Share summary
    # --------------------------------------------------------

    Write-Host ""
    Write-Host "[+] Share completed: $Share" -ForegroundColor Cyan
    Write-Host "    Files scanned : $FileCount"
    Write-Host "    Matches       : $ShareMatches"
    Write-Host "    Elapsed       : $($ShareTimer.Elapsed.ToString('hh\:mm\:ss'))"
}

# ============================================================
# Final summary
# ============================================================

$OverallTimer.Stop()

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " Scan Complete" -ForegroundColor Cyan
Write-Host "============================================================"

Write-Host "[+] Shares scanned : $TotalShares"
Write-Host "[+] Files scanned  : $TotalFiles"
Write-Host "[+] Matches        : $TotalMatches"
Write-Host "[!] Errors          : $TotalErrors"
Write-Host "[+] Total time     : $($OverallTimer.Elapsed.ToString('dd\.hh\:mm\:ss'))"
Write-Host "[+] Results        : $ResultsFile"
Write-Host "============================================================"