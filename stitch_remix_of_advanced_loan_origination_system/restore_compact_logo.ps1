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

# Compact logo HTML block using the red 'D' emblem logo
$compactLogoHtml = '            <img alt="Del Capital" class="sidebar-logo-compact hidden h-10 w-auto transition-all-smooth" src="https://img.sanishtech.com/u/5d6b6cd653abd8cf528e0a292e876e0a.png" />'

foreach ($rel in $pages) {
    $fullPath = Join-Path $root $rel
    $content  = [System.IO.File]::ReadAllText($fullPath, [System.Text.Encoding]::UTF8)
    
    # Let's clean up any existing compact logo tag first to ensure we write it in the correct place
    $content = $content -replace '<img[^>]*class="[^"]*sidebar-logo-compact[^"]*"[^>]*>', ''
    $content = $content -replace '<img[^>]*sidebar-logo-compact[^>]*>', ''

    # Now let's insert it cleanly right before the <button id="sidebar-toggle"> or right after the full logo image
    # We will target the full logo tag
    $content = $content -replace '(<img alt="Del Capital" class="h-10 w-auto sidebar-logo-full transition-all-smooth"\s*src="[^"]*"\s*/>)', "`$1`n$compactLogoHtml"
    $content = $content -replace '(<img alt="Del Capital" class="sidebar-logo-full transition-all-smooth h-10 w-auto"\s*src="[^"]*"\s*/>)', "`$1`n$compactLogoHtml"
    
    [System.IO.File]::WriteAllText($fullPath, $content, [System.Text.Encoding]::UTF8)
    Write-Host "Injected compact logo in: $rel"
}

Write-Host "Done."
