$root = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system"

$pages = @(
    "Overview Page\Overview.html",
    "Overview Page\QuickActions.html",
    "Overview Page\Overview2.html",
    "del_capital_live_transfer_control_center\Loan.html",
    "del_capital_journey_aware_support_hub\Support.html",
    "del_capital_ai_powered_document_management\Document.html",
    "account_profile_del_capital_customer_360\Profile.html",
    "del_capital_rbi_compliance\Compliance.html"
)

# New CSS-rendered compact logo
$cssLogoHtml = @'
            <div class="logo-container sidebar-logo-compact hidden transition-all-smooth">
                <div class="line left"></div>
                <div class="line top"></div>
                <div class="line middle"></div>
                <div class="line bottom"></div>
                <div class="line right"></div>
            </div>
'@

foreach ($rel in $pages) {
    $fullPath = Join-Path $root $rel
    $content  = [System.IO.File]::ReadAllText($fullPath, [System.Text.Encoding]::UTF8)
    
    # Check if the page has an img tag with sidebar-logo-compact
    if ($content -match '(?s)<img[^>]*sidebar-logo-compact[^>]*>') {
        # Replace the compact image logo tag with our CSS-rendered div logo
        $content = $content -replace '(?s)<img[^>]*class="[^"]*sidebar-logo-compact[^"]*"[^>]*>', $cssLogoHtml
        $content = $content -replace '(?s)<img[^>]*sidebar-logo-compact[^>]*>', $cssLogoHtml
        
        [System.IO.File]::WriteAllText($fullPath, $content, [System.Text.Encoding]::UTF8)
        Write-Host "Replaced compact image logo with CSS logo in: $rel"
    } else {
        Write-Host "No compact logo image tag found or already replaced in: $rel"
    }
}

Write-Host "Done."
