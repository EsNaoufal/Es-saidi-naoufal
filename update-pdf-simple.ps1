# Script simple pour mettre a jour les liens PDF
$docsPath = "docs"

Write-Host "Mise a jour des liens PDF..." -ForegroundColor Green

Get-ChildItem -Path $docsPath -Filter "*.html" | ForEach-Object {
    $filePath = $_.FullName
    $fileName = $_.BaseName
    $pdfFile = "$fileName.pdf"
    
    Write-Host "Traitement de $($_.Name)..." -ForegroundColor Yellow
    
    $content = Get-Content -Path $filePath -Raw -Encoding UTF8
    
    # Remplacer le texte et le bouton
    $content = $content -replace 'La documentation PDF sera bientôt disponible', 'Téléchargez la documentation complète au format PDF.'
    $content = $content -replace 'disabled', ''
    $content = $content -replace 'Télécharger la documentation PDF \(Bientôt disponible\)', 'Télécharger la documentation PDF'
    $content = $content -replace '<button', "<a href='../documents/$pdfFile' target='_blank' class='btn btn-primary'"
    $content = $content -replace '</button>', '</a>'
    
    $content | Out-File -FilePath $filePath -Encoding UTF8 -Force
    Write-Host "Lien PDF mis a jour dans $($_.Name)" -ForegroundColor Green
}

Write-Host "Mise a jour terminee !" -ForegroundColor Green
Write-Host "Deposez vos fichiers PDF dans le dossier documents/" -ForegroundColor Yellow
