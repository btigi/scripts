param(
    [Parameter(Mandatory=$true)]
    [string]$Folder
)

if (-not (Test-Path -LiteralPath $Folder -PathType Container)) {
    Write-Host "Error: Folder does not exist: $Folder" -ForegroundColor Red
    exit 1
}

Write-Host "Processing files in: $Folder"
Write-Host ""

$count = 0

try {
    $files = Get-ChildItem -LiteralPath $Folder -File -ErrorAction Stop
    
    if ($files.Count -eq 0) {
        Write-Host "No files found in folder."
    } else {
        foreach ($file in $files) {
            $oldName = $file.Name
            $newName = $oldName -replace '\[.*?\]', ''
            
            # Remove trailing spaces before the extension
            $extension = [System.IO.Path]::GetExtension($newName)
            $nameWithoutExt = [System.IO.Path]::GetFileNameWithoutExtension($newName)
            $nameWithoutExt = $nameWithoutExt.TrimEnd()
            $newName = $nameWithoutExt + $extension
            
            if ($oldName -ne $newName) {
                $newPath = Join-Path $file.DirectoryName $newName
                
                if (-not (Test-Path -LiteralPath $newPath)) {
                    try {
                        Rename-Item -LiteralPath $file.FullName -NewName $newName -ErrorAction Stop
                        Write-Host "Renamed: $oldName -> $newName"
                        $count++
                    } catch {
                        Write-Host "Error renaming $oldName : $_" -ForegroundColor Red
                    }
                } else {
                    Write-Host "Skipped: $oldName (target already exists)" -ForegroundColor Yellow
                }
            }
        }
    }
} catch {
    Write-Host "Error accessing folder: $_" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Done. Processed $count file(s)."
