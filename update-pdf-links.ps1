# Script pour mettre a jour les liens vers les PDFs dans toutes les pages de documentation
$docsPath = "docs"

Write-Host "Mise a jour des liens vers les PDFs..." -ForegroundColor Green

# Liste des technologies et leurs noms de fichiers PDF correspondants
$pdfMappings = @{
    "docker" = "docker.pdf"
    "active-directory" = "active-directory.pdf"
    "powershell" = "powershell.pdf"
    "dhcp" = "dhcp.pdf"
    "dns" = "dns.pdf"
    "nat" = "nat.pdf"
    "linux" = "linux.pdf"
    "cisco" = "cisco.pdf"
    "routage-statique" = "routage-statique.pdf"
    "switch" = "switch.pdf"
    "routeur" = "routeur.pdf"
    "apache" = "apache.pdf"
    "mysql" = "mysql.pdf"
    "glpi" = "glpi.pdf"
    "zabbix" = "zabbix.pdf"
    "stormshield" = "stormshield.pdf"
    "intervlan" = "intervlan.pdf"
    "ssh" = "ssh.pdf"
    "vlan" = "vlan.pdf"
    "packet-tracer" = "packet-tracer.pdf"
}

# Parcourir tous les fichiers HTML dans le dossier docs
Get-ChildItem -Path $docsPath -Filter "*.html" | ForEach-Object {
    $filePath = $_.FullName
    $fileName = $_.BaseName
    $pdfFile = $pdfMappings[$fileName]
    
    Write-Host "Traitement de $($_.Name)..." -ForegroundColor Yellow
    
    if ($pdfFile) {
        $content = Get-Content -Path $filePath -Raw -Encoding UTF8
        
        # Remplacer la section PDF par un vrai lien de téléchargement
        $oldPdfSection = '<div class="pdf-section">
                    <h3>Documentation complète</h3>
                    <div class="pdf-download">
                        <p>La documentation PDF sera bientôt disponible.</p>
                        <button class="btn btn-primary" disabled>
                            <i class="fas fa-download"></i> Télécharger la documentation PDF (Bientôt disponible)
                        </button>
                    </div>
                </div>'
        
        $newPdfSection = "<div class='pdf-section'>
                    <h3>Documentation complète</h3>
                    <div class='pdf-download'>
                        <p>Téléchargez la documentation complète au format PDF.</p>
                        <a href='../documents/$pdfFile' class='btn btn-primary' target='_blank'>
                            <i class='fas fa-download'></i> Télécharger la documentation PDF
                        </a>
                    </div>
                </div>"
        
        if ($content -match 'La documentation PDF sera bientôt disponible') {
            $content = $content -replace [regex]::Escape($oldPdfSection), $newPdfSection
            $content | Out-File -FilePath $filePath -Encoding UTF8 -Force
            Write-Host "✓ Lien PDF mis a jour dans $($_.Name) -> $pdfFile" -ForegroundColor Green
        } else {
            Write-Host "- Lien PDF déjà mis a jour ou non trouvé dans $($_.Name)" -ForegroundColor Gray
        }
    } else {
        Write-Host "- Aucun mapping PDF trouvé pour $fileName" -ForegroundColor Red
    }
}

Write-Host "`nMise a jour terminee !" -ForegroundColor Green
Write-Host "N'oubliez pas de deposer vos fichiers PDF dans le dossier 'documents/'" -ForegroundColor Yellow
