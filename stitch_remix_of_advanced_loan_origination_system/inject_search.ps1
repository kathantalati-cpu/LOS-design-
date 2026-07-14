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

$searchBarHtml = '            <!-- Global Search Bar -->' + "`n" +
                 '            <div id="gs-bar">' + "`n" +
                 '                <span class="material-symbols-outlined gs-icon-left">search</span>' + "`n" +
                 '                <input id="gs-input" type="text" placeholder="Search anything (Ctrl+K)" autocomplete="off" spellcheck="false" />' + "`n" +
                 '                <span class="gs-kbd">Ctrl+K</span>' + "`n" +
                 '                <div id="gs-dropdown" class="gs-hidden"></div>' + "`n" +
                 '            </div>'

$searchBarLoan = '        <div class="hidden md:flex flex-1 justify-center px-4">' + "`n" +
                 '            <!-- Global Search Bar -->' + "`n" +
                 '            <div id="gs-bar">' + "`n" +
                 '                <span class="material-symbols-outlined gs-icon-left">search</span>' + "`n" +
                 '                <input id="gs-input" type="text" placeholder="Search anything (Ctrl+K)" autocomplete="off" spellcheck="false" />' + "`n" +
                 '                <span class="gs-kbd">Ctrl+K</span>' + "`n" +
                 '                <div id="gs-dropdown" class="gs-hidden"></div>' + "`n" +
                 '            </div>' + "`n" +
                 '        </div>'

foreach ($rel in $pages) {
    $fullPath = Join-Path $root $rel
    $content = [System.IO.File]::ReadAllText($fullPath, [System.Text.Encoding]::UTF8)
    $modified = $false

    # Inject CSS link before </head>
    if ($content -notmatch "global-search\.css") {
        $cssLink = '    <link rel="stylesheet" href="../global-search.css" />'
        $content = $content -replace "(?i)(</head>)", "$cssLink`n`$1"
        $modified = $true
    }

    # Inject JS before </body>
    if ($content -notmatch "global-search\.js") {
        $jsTag = '    <script src="../global-search.js"></script>'
        $content = $content -replace "(?i)(</body>)", "$jsTag`n`$1"
        $modified = $true
    }

    # Inject search bar HTML
    if ($content -notmatch "gs-bar") {
        if ($content -match "mobile-header-logo") {
            # Overview-style: insert before the right-actions flex div with ml-auto
            $insert = $searchBarHtml + "`n"
            $content = $content -replace '(<div class="flex items-center gap-4 ml-auto">)', "$insert`$1"
        } elseif ($content -match "Placeholder for Search or Contextual Actions") {
            # Loan.html: replace the placeholder block
            $old = '<div class="hidden md:block">' + "`n" +
                   '            <!-- Placeholder for Search or Contextual Actions if needed -->' + "`n" +
                   '        </div>'
            $content = $content.Replace($old, $searchBarLoan)
        }
        $modified = $true
    }

    if ($modified) {
        [System.IO.File]::WriteAllText($fullPath, $content, [System.Text.Encoding]::UTF8)
        Write-Host "Updated: $rel"
    } else {
        Write-Host "Skipped (already done): $rel"
    }
}

Write-Host "Done."
