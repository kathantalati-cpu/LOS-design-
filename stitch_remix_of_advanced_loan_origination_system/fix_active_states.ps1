$doc_file = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system\del_capital_ai_powered_document_management\Document.html"
$sup_file = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system\del_capital_journey_aware_support_hub\Support.html"

# Document.html
$doc_content = [System.IO.File]::ReadAllText($doc_file, [System.Text.Encoding]::UTF8)
$doc_pattern = '(?s)<a class="[^"]*nav-item"\s+data-tooltip="Documents" href="#">'
$doc_replacement = '<a class="nav-active rounded-lg px-4 py-3 flex items-center gap-4 transition-colors press-ack nav-item" data-tooltip="Documents" href="#">'
$doc_content = [regex]::Replace($doc_content, $doc_pattern, $doc_replacement)
[System.IO.File]::WriteAllText($doc_file, $doc_content, [System.Text.Encoding]::UTF8)

# Support.html
$sup_content = [System.IO.File]::ReadAllText($sup_file, [System.Text.Encoding]::UTF8)
$sup_pattern = '(?s)<a class="[^"]*nav-item"\s+data-tooltip="Support" href="#">'
$sup_replacement = '<a class="nav-active rounded-lg px-4 py-3 flex items-center gap-4 transition-colors press-ack nav-item" data-tooltip="Support" href="#">'
$sup_content = [regex]::Replace($sup_content, $sup_pattern, $sup_replacement)
[System.IO.File]::WriteAllText($sup_file, $sup_content, [System.Text.Encoding]::UTF8)

Write-Output "Successfully updated active states"
