# Script pour mettre a jour les informations de contact
$email = "naoufalessaidi7@gmail.com"
$linkedinUrl = "https://www.linkedin.com/in/naoufal-es-saidi-9108243a5/"

Write-Host "Mise a jour des informations de contact..." -ForegroundColor Green

# Mettre a jour les pages principales
$mainPages = @("index.html", "contact.html", "projets.html", "documentation.html", "veille.html")

foreach ($page in $mainPages) {
    if (Test-Path $page) {
        Write-Host "Traitement de $page..." -ForegroundColor Yellow
        $content = Get-Content -Path $page -Raw -Encoding UTF8
        
        # Remplacer l'email
        $content = $content -replace 'naoufal\.essaidi@example\.com', $email
        
        # Retirer GitHub
        $content = $content -replace '<a href="https://github.com/" target="_blank">Mon GitHub</a>', ''
        $content = $content -replace '<a href="https://github.com/" target="_blank">Mon GitHub</a>\s*', ''
        
        # Mettre a jour LinkedIn
        $content = $content -replace 'href="https://linkedin\.com/"', "href=`"$linkedinUrl`""
        
        $content | Out-File -FilePath $page -Encoding UTF8 -Force
        Write-Host "Page $page mise a jour" -ForegroundColor Green
    }
}

# Mettre a jour les pages de documentation
Get-ChildItem -Path "docs" -Filter "*.html" | ForEach-Object {
    $filePath = $_.FullName
    Write-Host "Traitement de $($_.Name)..." -ForegroundColor Yellow
    
    $content = Get-Content -Path $filePath -Raw -Encoding UTF8
    
    # Remplacer l'email
    $content = $content -replace 'naoufal\.essaidi@example\.com', $email
    
    # Retirer GitHub
    $content = $content -replace '<a href="https://github.com/" target="_blank">Mon GitHub</a>', ''
    $content = $content -replace '<a href="https://github.com/" target="_blank">Mon GitHub</a>\s*', ''
    
    # Mettre a jour LinkedIn
    $content = $content -replace 'href="https://linkedin\.com/"', "href=`"$linkedinUrl`""
    
    $content | Out-File -FilePath $filePath -Encoding UTF8 -Force
    Write-Host "Documentation $($_.Name) mise a jour" -ForegroundColor Green
}

Write-Host "Mise a jour terminee !" -ForegroundColor Green
