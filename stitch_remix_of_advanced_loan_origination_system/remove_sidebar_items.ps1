$files = @(
    "Overview Page\Overview.html",
    "Overview Page\Overview2.html",
    "Overview Page\QuickActions.html",
    "del_capital_live_transfer_control_center\Loan.html",
    "del_capital_ai_powered_document_management\Document.html",
    "account_profile_del_capital_customer_360\Profile.html",
    "del_capital_journey_aware_support_hub\Support.html"
)

# Regex 1: Matches the entire Contact Me button/link block
# Matches <button ...> Contact Me </button> or <a ...> Contact Me </a>
$regexContactMe = '(?is)<(button|a)[^>]*?Contact Me.*?</\1>'

# Regex 2: Matches the Talk to Manager link block
# Matches <a ...> Talk to your Relationship... </a> or similar
$regexTalkManager = '(?is)<a[^>]*?Talk to Manager.*?</\s*a>'
# Also fallback regex if tooltip is not "Talk to Manager" but content matches Relationship Manager
$regexTalkManagerFallback = '(?is)<a[^>]*?>[^<]*?Relationship[^<]*?Manager.*?</a>'

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = [System.IO.File]::ReadAllText((Resolve-Path $file).Path)
        
        # Perform replacements
        $newContent = $content -replace $regexContactMe, ''
        $newContent = $newContent -replace $regexTalkManager, ''
        $newContent = $newContent -replace $regexTalkManagerFallback, ''
        
        # Clean up any potential double border or empty space artifacts
        # (Though Tailwind spacing usually handles layout neatly)
        
        [System.IO.File]::WriteAllText((Resolve-Path $file).Path, $newContent, [System.Text.Encoding]::UTF8)
        Write-Host "Cleaned sidebar in: $file"
    } else {
        Write-Host "File not found: $file"
    }
}
