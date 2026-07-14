$root = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system"

$pages = @(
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
                 '            </div>' + "`n"

foreach ($rel in $pages) {
    $fullPath = Join-Path $root $rel
    $content = [System.IO.File]::ReadAllText($fullPath, [System.Text.Encoding]::UTF8)

    # These pages have a header structured differently from Overview pages
    # The notification button container is:  <div class="flex items-center gap-4">
    # We insert the search bar before the closing </div> tag of the header title div.
    # More precisely we insert before the <div class="flex items-center gap-4"> that holds notifications

    if ($content -notmatch "gs-bar") {
        # We match the pattern of the heading div followed by the right-actions div
        # Replace:  </div>\n            <div class="flex items-center gap-4">
        # With:     </div>\n            [search bar]\n            <div class="flex items-center gap-4">
        $oldSnippet = "</div>`n            <div class=`"flex items-center gap-4`">"
        $newSnippet = "</div>`n" + $searchBarHtml + "            <div class=`"flex items-center gap-4`">"
        $content = $content.Replace($oldSnippet, $newSnippet)
        [System.IO.File]::WriteAllText($fullPath, $content, [System.Text.Encoding]::UTF8)
        Write-Host "Updated: $rel"
    } else {
        Write-Host "Skipped (already done): $rel"
    }
}

Write-Host "Done."
