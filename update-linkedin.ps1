# Script pour mettre à jour tous les liens LinkedIn dans les fichiers de documentation
$docsPath = "docs"
$linkedinUrl = "https://www.linkedin.com/in/naoufal-es-saidi-9108243a5/"

Write-Host "Mise à jour des liens LinkedIn dans les fichiers de documentation..." -ForegroundColor Green

# Parcourir tous les fichiers HTML dans le dossier docs
Get-ChildItem -Path $docsPath -Filter "*.html" | ForEach-Object {
    $filePath = $_.FullName
    Write-Host "Traitement de $($_.Name)..." -ForegroundColor Yellow
    
    # Lire le contenu du fichier
    $content = Get-Content -Path $filePath -Raw -Encoding UTF8
    
    # Remplacer le lien LinkedIn
    $oldLink = 'href="https://linkedin.com/"'
    $newLink = "href=`"$linkedinUrl`""
    
    if ($content -match $oldLink) {
        $content = $content -replace $oldLink, $newLink
        $content | Out-File -FilePath $filePath -Encoding UTF8 -Force
        Write-Host "✓ Lien LinkedIn mis à jour dans $($_.Name)" -ForegroundColor Green
    } else {
        Write-Host "- Aucun lien LinkedIn trouvé dans $($_.Name)" -ForegroundColor Gray
    }
}

Write-Host "Mise a jour terminee !" -ForegroundColor Green
