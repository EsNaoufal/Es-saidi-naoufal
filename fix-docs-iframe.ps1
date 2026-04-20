# Script pour corriger toutes les pages de documentation en retirant les iframes PDF
$docsPath = "C:\Users\Shaima\CascadeProjects\portfolio-professionnel\docs"

# Obtenir tous les fichiers HTML dans le dossier docs
$htmlFiles = Get-ChildItem -Path $docsPath -Filter "*.html"

foreach ($file in $htmlFiles) {
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    
    # Remplacer la section PDF avec iframe par une version sans iframe
    $newContent = $content -replace '(<div class="pdf-section">[\s\S]*?<div class="pdf-viewer">[\s\S]*?<iframe[^>]*>[\s\S]*?</iframe>[\s\S]*?</div>[\s\S]*?<div class="pdf-download">[\s\S]*?<a[^>]*>[\s\S]*?</a>[\s\S]*?</div>[\s\S]*?</div>)', @'
                <div class="pdf-section">
                    <h3>Documentation complète</h3>
                    <div class="pdf-download">
                        <p>La documentation PDF sera bientôt disponible.</p>
                        <button class="btn btn-primary" disabled>
                            <i class="fas fa-download"></i> Télécharger la documentation PDF (Bientôt disponible)
                        </button>
                    </div>
                </div>
'@
    
    # Écrire le contenu modifié
    [System.IO.File]::WriteAllText($file.FullName, $newContent, [System.Text.Encoding]::UTF8)
    Write-Host "Corrigé: $($file.Name)" -ForegroundColor Green
}

Write-Host "`nToutes les pages ont été corrigées!" -ForegroundColor Green
