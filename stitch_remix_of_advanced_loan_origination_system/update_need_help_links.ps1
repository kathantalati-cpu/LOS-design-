$files = @(
    @{
        Path = "Overview Page\Overview.html"
        SupportPath = "../del_capital_journey_aware_support_hub/Support.html"
    },
    @{
        Path = "Overview Page\Overview2.html"
        SupportPath = "../del_capital_journey_aware_support_hub/Support.html"
    },
    @{
        Path = "Overview Page\QuickActions.html"
        SupportPath = "../del_capital_journey_aware_support_hub/Support.html"
    },
    @{
        Path = "del_capital_live_transfer_control_center\Loan.html"
        SupportPath = "../del_capital_journey_aware_support_hub/Support.html"
    },
    @{
        Path = "del_capital_ai_powered_document_management\Document.html"
        SupportPath = "../del_capital_journey_aware_support_hub/Support.html"
    },
    @{
        Path = "account_profile_del_capital_customer_360\Profile.html"
        SupportPath = "../del_capital_journey_aware_support_hub/Support.html"
    },
    @{
        Path = "del_capital_journey_aware_support_hub\Support.html"
        SupportPath = "Support.html"
    }
)

foreach ($file in $files) {
    $filePath = $file.Path
    if (Test-Path $filePath) {
        $content = [System.IO.File]::ReadAllText((Resolve-Path $filePath).Path)
        
        # Replace the href="#" with the correct relative path for the Support page
        $target = 'data-tooltip="Need Help?" href="#"'
        $replacement = 'data-tooltip="Need Help?" href="' + $file.SupportPath + '"'
        
        $newContent = $content.Replace($target, $replacement)
        
        [System.IO.File]::WriteAllText((Resolve-Path $filePath).Path, $newContent, [System.Text.Encoding]::UTF8)
        Write-Host "Updated Need Help link in: $filePath"
    } else {
        Write-Host "File not found: $filePath"
    }
}
