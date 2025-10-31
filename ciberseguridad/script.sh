param(
    [string]$BackgroundColor = "Black",
    [string]$ForegroundColor = "White"
)

function Show-AvailableColors {
    Write-Host "Available Colors:" -ForegroundColor Yellow
    Write-Host "Black, DarkBlue, DarkGreen, DarkCyan, DarkRed, DarkMagenta, DarkYellow, Gray"
    Write-Host "DarkGray, Blue, Green, Cyan, Red, Magenta, Yellow, White"
}

function Set-CMDColors {
    param(
        [string]$bg,
        [string]$fg
    )
    
    # Validate colors
    $validColors = @("Black", "DarkBlue", "DarkGreen", "DarkCyan", "DarkRed", 
                     "DarkMagenta", "DarkYellow", "Gray", "DarkGray", "Blue", 
                     "Green", "Cyan", "Red", "Magenta", "Yellow", "White")
    
    if ($validColors -notcontains $bg -or $validColors -notcontains $fg) {
        Write-Host "Invalid color specified!" -ForegroundColor Red
        Show-AvailableColors
        return
    }
    
    # Set registry values for CMD colors
    $registryPath = "HKCU:\Console"
    $bgValue = switch ($bg) {
        "Black" { 0 }
        "DarkBlue" { 1 }
        "DarkGreen" { 2 }
        "DarkCyan" { 3 }
        "DarkRed" { 4 }
        "DarkMagenta" { 5 }
        "DarkYellow" { 6 }
        "Gray" { 7 }
        "DarkGray" { 8 }
        "Blue" { 9 }
        "Green" { 10 }
        "Cyan" { 11 }
        "Red" { 12 }
        "Magenta" { 13 }
        "Yellow" { 14 }
        "White" { 15 }
    }
    
    $fgValue = switch ($fg) {
        "Black" { 0 }
        "DarkBlue" { 1 }
        "DarkGreen" { 2 }
        "DarkCyan" { 3 }
        "DarkRed" { 4 }
        "DarkMagenta" { 5 }
        "DarkYellow" { 6 }
        "Gray" { 7 }
        "DarkGray" { 8 }
        "Blue" { 9 }
        "Green" { 10 }
        "Cyan" { 11 }
        "Red" { 12 }
        "Magenta" { 13 }
        "Yellow" { 14 }
        "White" { 15 }
    }
    
    # Calculate the color code (background * 16 + foreground)
    $colorCode = ($bgValue * 16) + $fgValue
    
    try {
        Set-ItemProperty -Path $registryPath -Name "ScreenColors" -Value $colorCode -ErrorAction Stop
        Write-Host "CMD colors changed successfully!" -ForegroundColor Green
        Write-Host "New colors - Background: $bg, Foreground: $fg" -ForegroundColor $fg -BackgroundColor $bg
        Write-Host "Please restart CMD to see the changes." -ForegroundColor Yellow
    }
    catch {
        Write-Host "Error: Could not change CMD colors. Run as Administrator if needed." -ForegroundColor Red
    }
}

# Interactive menu
if ($PSBoundParameters.Count -eq 0) {
    Write-Host "CMD Color Changer" -ForegroundColor Cyan
    Write-Host "=================" -ForegroundColor Cyan
    Show-AvailableColors
    Write-Host "`nPredefined Themes:" -ForegroundColor Yellow
    Write-Host "1. Classic (Black/White)" -ForegroundColor White -BackgroundColor Black
    Write-Host "2. Green Matrix (Black/Green)" -ForegroundColor Green -BackgroundColor Black
    Write-Host "3. Blue Matrix (Black/Blue)" -ForegroundColor Blue -BackgroundColor Black
    Write-Host "4. Amber (Black/Yellow)" -ForegroundColor Yellow -BackgroundColor Black
    Write-Host "5. White (White/Black)" -ForegroundColor Black -BackgroundColor White
    Write-Host "6. Custom colors" -ForegroundColor Gray
    
    $choice = Read-Host "`nSelect option (1-6)"
    
    switch ($choice) {
        "1" { Set-CMDColors -bg "Black" -fg "White" }
        "2" { Set-CMDColors -bg "Black" -fg "Green" }
        "3" { Set-CMDColors -bg "Black" -fg "Blue" }
        "4" { Set-CMDColors -bg "Black" -fg "Yellow" }
        "5" { Set-CMDColors -bg "White" -fg "Black" }
        "6" { 
            $bg = Read-Host "Enter background color"
            $fg = Read-Host "Enter foreground color"
            Set-CMDColors -bg $bg -fg $fg
        }
        default { Write-Host "Invalid selection!" -ForegroundColor Red }
    }
} else {
    Set-CMDColors -bg $BackgroundColor -fg $ForegroundColor
}