# Fonction pour enlever le BOM UTF-8
function Remove-Utf8BOM {
    param([string]$filePath)
    
    # Lit le fichier en binaire
    $bytes = [System.IO.File]::ReadAllBytes($filePath)
    
    # V?rifie si les 3 premiers octets sont le BOM UTF-8 (EF BB BF)
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        # Cr?e un nouveau tableau sans les 3 premiers octets
        $newBytes = New-Object byte[] ($bytes.Length - 3)
        [System.Array]::Copy($bytes, 3, $newBytes, 0, $newBytes.Length)
        
        # R??crit le fichier sans BOM
        [System.IO.File]::WriteAllBytes($filePath, $newBytes)
        Write-Host "BOM retir? de: $filePath" -ForegroundColor Green
    } else {
        Write-Host "Pas de BOM trouv? dans: $filePath" -ForegroundColor Yellow
    }
}

# Trouve tous les fichiers Java
$javaFiles = Get-ChildItem -Path "src/main/java" -Filter "*.java" -Recurse

foreach ($file in $javaFiles) {
    Remove-Utf8BOM -filePath $file.FullName
}

Write-Host "Tous les fichiers Java ont ?t? nettoy?s !" -ForegroundColor Green
