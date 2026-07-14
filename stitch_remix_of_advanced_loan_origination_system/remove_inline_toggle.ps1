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

# Pattern 1: Overview / QuickActions / Overview2 style
$inlineToggle1 = @'
            toggleBtn.addEventListener('click', () => {
                const isNowCollapsed = sidebar.classList.toggle('sidebar-collapsed');
                mainContent.classList.toggle('main-collapsed', isNowCollapsed);
                try { localStorage.setItem('del-sidebar-collapsed', isNowCollapsed ? '1' : '0'); } catch (_) {}
            });
'@

# Pattern 2: Loan / Document inline toggle (different variable name)
$inlineToggle2 = @'
            sidebarToggle.addEventListener('click', () => {
                sidebar.classList.toggle('sidebar-collapsed');
                mainContent.classList.toggle('main-collapsed');
            });
'@

# The const declarations to remove when the whole block is gone
$toggleBtnDecl1 = "            const toggleBtn = document.getElementById('sidebar-toggle');"
$toggleBtnDecl2 = "            const sidebarToggle = document.getElementById('sidebar-toggle');"
$sidebarDecl    = "            const sidebar = document.getElementById('main-sidebar');"
$mainContentDecl= "            const mainContent = document.getElementById('main-content');"

foreach ($rel in $pages) {
    $fullPath = Join-Path $root $rel
    $content  = [System.IO.File]::ReadAllText($fullPath, [System.Text.Encoding]::UTF8)
    $original = $content

    # Remove both toggle listener patterns
    $content = $content.Replace($inlineToggle1, '')
    $content = $content.Replace($inlineToggle2, '')

    # Remove the variable declarations that are now orphaned
    # Only remove if the variable is no longer used elsewhere (safe: these are unique to toggle block)
    $content = $content.Replace($toggleBtnDecl1, '')
    $content = $content.Replace($toggleBtnDecl2, '')

    # Remove sidebar/mainContent decls ONLY if they appear in the same now-empty block
    # (Some pages may still use them elsewhere — check)
    # We'll do a targeted removal: only the line in the same block as toggleBtn
    # Strategy: count occurrences; if exactly 1, remove it
    $sidebarCount = ([regex]::Matches($content, [regex]::Escape($sidebarDecl))).Count
    if ($sidebarCount -eq 1) {
        $content = $content.Replace($sidebarDecl, '')
    }

    $mainContentCount = ([regex]::Matches($content, [regex]::Escape($mainContentDecl))).Count
    if ($mainContentCount -eq 1) {
        $content = $content.Replace($mainContentDecl, '')
    }

    if ($content -ne $original) {
        [System.IO.File]::WriteAllText($fullPath, $content, [System.Text.Encoding]::UTF8)
        Write-Host "Cleaned: $rel"
    } else {
        Write-Host "No change: $rel"
    }
}

Write-Host "Done."
