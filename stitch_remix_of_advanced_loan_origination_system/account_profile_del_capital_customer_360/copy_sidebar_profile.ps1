$overview_file = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system\Overview Page\Overview.html"
$profile_file = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system\account_profile_del_capital_customer_360\Profile.html"

$overview_content = [System.IO.File]::ReadAllText($overview_file, [System.Text.Encoding]::UTF8)
$profile_content = [System.IO.File]::ReadAllText($profile_file, [System.Text.Encoding]::UTF8)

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

# Modify the extracted sidebar to make "Profile" the active item instead of "Overview"
# First, remove nav-active from Overview
$sidebar_html = $sidebar_html -replace 'class="nav-active rounded-lg px-4 py-3 flex items-center gap-4 transition-colors press-ack nav-item"', 'class="text-secondary hover:text-primary px-4 py-3 flex items-center gap-4 transition-colors hover:bg-[#1B2A4A]/5 rounded-lg group press-ack nav-item"'
$sidebar_html = $sidebar_html -replace '<span class="material-symbols-outlined shrink-0" data-icon="dashboard">', '<span class="material-symbols-outlined shrink-0" data-icon="dashboard">'

# Second, add nav-active to Profile
$sidebar_html = $sidebar_html -replace 'class="text-secondary hover:text-primary px-4 py-3 flex items-center gap-4 transition-colors hover:bg-\[#1B2A4A\]/5 rounded-lg group press-ack nav-item"\s+data-tooltip="Profile"', 'class="nav-active rounded-lg px-4 py-3 flex items-center gap-4 transition-colors press-ack nav-item" data-tooltip="Profile"'
$sidebar_html = $sidebar_html -replace '<span class="material-symbols-outlined shrink-0" data-icon="person">', '<span class="material-symbols-outlined shrink-0" data-icon="person">'

# 3. Replace sidebar in Profile.html
$profile_sidebar_pattern = '(?s)    <!-- SideNavBar -->\s*<nav\s+class="fixed left-0 top-0.*?id="main-sidebar">.*?</nav>'
$profile_content = [regex]::Replace($profile_content, $profile_sidebar_pattern, $sidebar_html)

# 4. Inject CSS in Profile.html
# We need to replace Profile's old CSS. Profile has `/* Active nav item */` and `/* Tooltip styles */`
$profile_css_pattern = '(?s)        /\* Tooltip styles \*/.*?</style>'
$new_css_block = "$sidebar_css`n    </style>"
$profile_content = [regex]::Replace($profile_content, $profile_css_pattern, $new_css_block)

[System.IO.File]::WriteAllText($profile_file, $profile_content, [System.Text.Encoding]::UTF8)
Write-Output "Successfully updated Profile.html sidebar!"
