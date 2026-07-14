$root = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system"

$pages = @(
    "del_capital_journey_aware_support_hub\Support.html",
    "del_capital_ai_powered_document_management\Document.html",
    "del_capital_rbi_compliance\Compliance.html"
)

# Exact block to remove from Support/Document
$orphanedBlock1 = @'
    <script>
        document.addEventListener('DOMContentLoaded', () => {




            toggleBtn.addEventListener('click', () => {
                sidebar.classList.toggle('sidebar-collapsed');
                mainContent.classList.toggle('main-collapsed');
            });

            const navItems = document.querySelectorAll('.nav-item');
            navItems.forEach(item => {
                item.addEventListener('click', () => {
                    navItems.forEach(el => el.classList.remove('nav-active'));
                    item.classList.add('nav-active');
                });
            });
        });
    </script>
'@

# Compliance has a different wrapper
$orphanedBlock2 = @'
        document.addEventListener('DOMContentLoaded', () => {
            // ── Sidebar toggle ──
            const toggleBtn = document.getElementById('sidebar-toggle');
            if (toggleBtn && sidebar && mainContent) {
                toggleBtn.addEventListener('click', () => {
                    sidebar.classList.toggle('sidebar-collapsed');
                    mainContent.classList.toggle('main-collapsed');
                });
            }
'@

$regexOpts = [System.Text.RegularExpressions.RegexOptions]::Singleline

foreach ($rel in $pages) {
    $fullPath = Join-Path $root $rel
    $content  = [System.IO.File]::ReadAllText($fullPath, [System.Text.Encoding]::UTF8)
    $original = $content

    # Remove the orphaned toggle listener (sidebar.classList.toggle) and the nav-active block
    # Use regex to find and remove any block containing sidebar.classList.toggle
    $content = [System.Text.RegularExpressions.Regex]::Replace(
        $content,
        "toggleBtn\.addEventListener\('click',\s*\(\)\s*=>\s*\{[^}]*sidebar\.classList\.toggle\('sidebar-collapsed'\);[^}]*\}\);",
        '',
        $regexOpts
    )

    # Remove the nav-items active-on-click block
    $navActivePattern = "const navItems = document\.querySelectorAll\('\.nav-item'\);\s*navItems\.forEach\(item => \{\s*item\.addEventListener\('click', \(\) => \{\s*navItems\.forEach\(el => el\.classList\.remove\('nav-active'\)\);\s*item\.classList\.add\('nav-active'\);\s*\}\);\s*\}\);"
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, $navActivePattern, '', $regexOpts)

    # Clean up empty <script> blocks
    $content = [System.Text.RegularExpressions.Regex]::Replace(
        $content,
        "<script>\s*document\.addEventListener\('DOMContentLoaded',\s*\(\)\s*=>\s*\{\s*\}\);\s*</script>",
        '',
        $regexOpts
    )

    if ($content -ne $original) {
        [System.IO.File]::WriteAllText($fullPath, $content, [System.Text.Encoding]::UTF8)
        Write-Host "Cleaned: $rel"
    } else {
        Write-Host "No change: $rel"
    }
}

Write-Host "Done."
