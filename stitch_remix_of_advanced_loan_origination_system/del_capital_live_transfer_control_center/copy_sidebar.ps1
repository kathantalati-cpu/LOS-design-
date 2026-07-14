$overview_file = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system\Overview Page\Overview.html"
$loan_file = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system\del_capital_live_transfer_control_center\Loan.html"

$overview_content = [System.IO.File]::ReadAllText($overview_file, [System.Text.Encoding]::UTF8)
$loan_content = [System.IO.File]::ReadAllText($loan_file, [System.Text.Encoding]::UTF8)

# 1. Extract sidebar from Overview
$sidebar_pattern = '(?s)    <!-- SideNavBar -->.*?id="main-sidebar".*?</nav>'
if ($overview_content -match $sidebar_pattern) {
    $sidebar_html = $matches[0]
} else {
    Write-Error "Could not find sidebar in Overview.html"
    exit
}

# 2. Extract CSS from Overview
$css_pattern = '(?s)        /\* Sidebar Collapse Styles \*/.*?\.sidebar-header \{.*?\n        \}'
if ($overview_content -match $css_pattern) {
    $sidebar_css = $matches[0]
} else {
    Write-Error "Could not find CSS in Overview.html"
    exit
}

# 3. Replace sidebar in Loan.html
$loan_sidebar_pattern = '(?s)    <!-- SideNavBar \(Desktop\) / BottomNavBar \(Mobile\) Shell -->\s*<nav\s+class="hidden md:flex.*?</nav>'
$loan_content = [regex]::Replace($loan_content, $loan_sidebar_pattern, $sidebar_html)

# 4. Inject CSS in Loan.html
# Find the end of the <style> block and inject right before it
$loan_content = $loan_content -replace '</style>', "`n$sidebar_css`n    </style>"

# 5. Fix body/main ID logic (optional, but Loan.html needs to transition smoothly if main-sidebar toggle is used)
# Loan.html's main has md:ml-[260px] but the JS expects id="main-content" and ml-[260px]
$loan_content = $loan_content -replace '<header\s+class="fixed top-0 left-0 right-0 h-20 bg-surface md:ml-\[260px\] z-40', '<header class="fixed top-0 left-0 right-0 h-20 bg-surface ml-[260px] z-40'

[System.IO.File]::WriteAllText($loan_file, $loan_content, [System.Text.Encoding]::UTF8)
Write-Output "Successfully updated Loan.html sidebar!"
