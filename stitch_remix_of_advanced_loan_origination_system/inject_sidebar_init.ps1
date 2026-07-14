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

# This tiny script runs synchronously right after <body> opens.
# It reads localStorage and adds collapsed classes BEFORE the browser
# has a chance to paint anything, eliminating the layout jump.
# sidebar-no-transition kills CSS transitions so the initial state
# is instant; sidebar.js removes it after first paint.
$initScript = @'
    <!-- Sidebar init: synchronous, no-flash collapsed state restore -->
    <script>
        (function () {
            if (localStorage.getItem('del-sidebar-collapsed') === '1') {
                document.documentElement.classList.add('sidebar-pre-collapsed');
            }
        })();
    </script>
'@

$bodyOpenTag = "<body "

foreach ($rel in $pages) {
    $fullPath = Join-Path $root $rel
    $content  = [System.IO.File]::ReadAllText($fullPath, [System.Text.Encoding]::UTF8)
    $original = $content

    # Only inject once
    if ($content -notmatch "sidebar-pre-collapsed") {
        # Find first occurrence of <body and inject right after its closing >
        $bodyIdx = $content.IndexOf('<body ')
        if ($bodyIdx -ge 0) {
            $closeAngle = $content.IndexOf('>', $bodyIdx)
            if ($closeAngle -ge 0) {
                $insertPos = $closeAngle + 1
                $content = $content.Substring(0, $insertPos) + "`n" + $initScript + $content.Substring($insertPos)
            }
        }
    }

    if ($content -ne $original) {
        [System.IO.File]::WriteAllText($fullPath, $content, [System.Text.Encoding]::UTF8)
        Write-Host "Injected: $rel"
    } else {
        Write-Host "Skipped: $rel"
    }
}

Write-Host "Done."
