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

# The broken JS pattern that triggers the null crash
$oldMobileLogoBlock = @'
            toggleBtn.addEventListener('click', () => {
                sidebar.classList.toggle('sidebar-collapsed');
                mainContent.classList.toggle('main-collapsed');

                if (sidebar.classList.contains('sidebar-collapsed')) {
                    mobileLogo.classList.remove('opacity-0');
                } else {
                    mobileLogo.classList.add('opacity-0');
                }
            });
'@

# Replacement: simple null-safe toggle (sidebar.js handles persistence & tooltips)
$newToggleBlock = @'
            toggleBtn.addEventListener('click', () => {
                const isNowCollapsed = sidebar.classList.toggle('sidebar-collapsed');
                mainContent.classList.toggle('main-collapsed', isNowCollapsed);
                try { localStorage.setItem('del-sidebar-collapsed', isNowCollapsed ? '1' : '0'); } catch (_) {}
            });
'@

# Lines that reference mobileLogo (need to be removed)
$mobileLogoVar = "            const mobileLogo = document.getElementById('mobile-header-logo');"

# Nav-item click handler that fights with link navigation – remove it
$navActiveBlock = @'
            // Active nav item on click
            const navItems = document.querySelectorAll('.nav-item');
            navItems.forEach(item => {
                item.addEventListener('click', () => {
                    navItems.forEach(el => el.classList.remove('nav-active'));
                    item.classList.add('nav-active');
                });
            });
'@

foreach ($rel in $pages) {
    $fullPath = Join-Path $root $rel
    $content  = [System.IO.File]::ReadAllText($fullPath, [System.Text.Encoding]::UTF8)
    $original = $content

    # 1. Fix toggle block (replace old mobileLogo-referencing toggle with clean one)
    $content = $content.Replace($oldMobileLogoBlock, $newToggleBlock)

    # 2. Remove the mobileLogo variable declaration
    $content = $content.Replace($mobileLogoVar, '')

    # 3. Remove the nav-active click handler (nav links navigate directly; state is set by nav-active class on load)
    $content = $content.Replace($navActiveBlock, '')

    # 4. Add sidebar.js script tag before </body> if not already present
    if ($content -notmatch "sidebar\.js") {
        $content = $content -replace "(?i)(</body>)", "    <script src=""../sidebar.js""></script>`n`$1"
    }

    if ($content -ne $original) {
        [System.IO.File]::WriteAllText($fullPath, $content, [System.Text.Encoding]::UTF8)
        Write-Host "Fixed: $rel"
    } else {
        Write-Host "No change: $rel"
    }
}

Write-Host "Done."
