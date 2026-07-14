$file = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system\del_capital_live_transfer_control_center\Loan.html"
$content = Get-Content $file -Raw

# 1. Remove Disbursement Route Map
$route_pattern = '(?s)\s*<!-- New Money Route Map -->\s*<div class="mt-8 pt-6 border-t border-surface-variant">.*?</div>\s*</div>\s*(<!-- Activity Timeline)'
# Let's check: there's two </div> closings at the end of the Route block. One closes the nodes flex container, one closes the Route block container.
# Wait, let's verify if there is an extra </div> or if the regex should match specifically.
# Let's inspect the block again.
# 569:                         </div>
# 570:                     </div>
# 571:                 </div>
# Line 571 is the closing tag of the <main> column. We must NOT remove that!
# The Disbursement Route block actually closes on line 570.
# So the pattern should match up to the first </div> after the flex container.
# Let's use a simpler pattern:
$route_pattern_simple = '(?s)\s*<!-- New Money Route Map -->\s*<div class="mt-8 pt-6 border-t border-surface-variant">.*?Disbursement Route</h3>.*?</div>\s*</div>'
$content = $content -replace $route_pattern_simple, ''

# 2. Remove Need Assistance?
$assistance_pattern = '(?s)\s*<!-- Improved Relationship Manager Card -->\s*<div class="bg-surface-container-lowest border border-surface-variant rounded-xl p-6 shadow-sm">\s*<h3[^>]*>Need Assistance\?</h3>.*?</div>'
$content = $content -replace $assistance_pattern, ''

# 3. Remove AI Assistant
$ai_pattern = '(?s)\s*<!-- AI Assistant -->\s*<div class="bg-surface-container-lowest border border-surface-variant rounded-xl p-4 shadow-sm flex items-center justify-between cursor-pointer hover:bg-surface-container-low transition-colors">.*?smart_toy.*?</div>'
$content = $content -replace $ai_pattern, ''

[System.IO.File]::WriteAllText($file, $content, [System.Text.Encoding]::UTF8)
Write-Output "Successfully removed Disbursement Route, Need Assistance, and Ask AI sections"
