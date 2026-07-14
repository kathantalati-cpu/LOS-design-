$overview_file = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system\Overview Page\Overview.html"
$target_file = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system\del_capital_ai_powered_document_management\Document.html"

$overview_content = [System.IO.File]::ReadAllText($overview_file, [System.Text.Encoding]::UTF8)
$target_content = [System.IO.File]::ReadAllText($target_file, [System.Text.Encoding]::UTF8)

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

# Modify the extracted sidebar to make "Documents" the active item instead of "Overview"
# Remove nav-active from Overview
$sidebar_html = $sidebar_html -replace 'class="nav-active rounded-lg px-4 py-3 flex items-center gap-4 transition-colors press-ack nav-item"', 'class="text-secondary hover:text-primary px-4 py-3 flex items-center gap-4 transition-colors hover:bg-[#1B2A4A]/5 rounded-lg group press-ack nav-item"'
$sidebar_html = $sidebar_html -replace '<span class="material-symbols-outlined shrink-0" data-icon="dashboard">', '<span class="material-symbols-outlined shrink-0" data-icon="dashboard">'

# Add nav-active to Documents
$sidebar_html = $sidebar_html -replace 'class="text-secondary hover:text-primary px-4 py-3 flex items-center gap-4 transition-colors hover:bg-\[#1B2A4A\]/5 rounded-lg group press-ack nav-item"\s+data-tooltip="Documents"', 'class="nav-active rounded-lg px-4 py-3 flex items-center gap-4 transition-colors press-ack nav-item" data-tooltip="Documents"'
$sidebar_html = $sidebar_html -replace '<span class="material-symbols-outlined shrink-0" data-icon="description">', '<span class="material-symbols-outlined shrink-0" data-icon="description">'

# 3. Replace sidebar in target file
$target_sidebar_pattern = '(?s)    <!-- SideNavBar -->\s*<nav\s+class="fixed left-0 top-0.*?id="main-sidebar">.*?</nav>'
$target_content = [regex]::Replace($target_content, $target_sidebar_pattern, $sidebar_html)

# 4. Inject CSS in target file
# First check if the CSS block already exists, if so, we can replace it. Otherwise, inject before </style>.
$target_css_pattern = '(?s)        /\* Tooltip styles \*/.*?</style>'
$new_css_block = "$sidebar_css`n    </style>"
if ($target_content -match $target_css_pattern) {
    $target_content = [regex]::Replace($target_content, $target_css_pattern, $new_css_block)
} else {
    # If not found, just inject before </style>
    $target_content = $target_content -replace '</style>', "`n$sidebar_css`n    </style>"
}

# Ensure JS logic is present
if (-not ($target_content -match "getElementById\('sidebar-toggle'\)")) {
    $js_snippet = @"
    <script>
        // Sidebar Toggle Logic
        const sidebar = document.getElementById('main-sidebar');
        const mainContent = document.getElementById('main-content');
        const sidebarToggle = document.getElementById('sidebar-toggle');

        if (sidebar && sidebarToggle && mainContent) {
            sidebarToggle.addEventListener('click', () => {
                sidebar.classList.toggle('sidebar-collapsed');
                mainContent.classList.toggle('main-collapsed');
            });
        }
    </script>
</body>
"@
    $target_content = $target_content -replace '</body>', $js_snippet
}

[System.IO.File]::WriteAllText($target_file, $target_content, [System.Text.Encoding]::UTF8)
Write-Output "Successfully updated Document.html sidebar!"
