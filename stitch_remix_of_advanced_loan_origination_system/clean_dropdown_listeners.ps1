$files = @(
    "Overview Page\Overview.html",
    "Overview Page\Overview2.html",
    "Overview Page\QuickActions.html",
    "del_capital_live_transfer_control_center\Loan.html",
    "del_capital_ai_powered_document_management\Document.html",
    "account_profile_del_capital_customer_360\Profile.html",
    "del_capital_journey_aware_support_hub\Support.html"
)

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = [System.IO.File]::ReadAllText((Resolve-Path $file).Path)
        
        # Normalize newlines
        $content = $content.Replace("`r`n", "`n")
        
        # Remove all profile trigger script blocks
        # (?is)<script>\s*document\.addEventListener\('DOMContentLoaded'.*?js-profile-trigger.*?<\/script>
        $content = [System.Text.RegularExpressions.Regex]::Replace($content, "(?is)<script>\s*document\.addEventListener\('DOMContentLoaded',\s*\(\)\s*=>\s*\{\s*const\s+profileTrigger\s*=.*?<\/script>\s*", "")
        
        # Remove all notification trigger script blocks
        $content = [System.Text.RegularExpressions.Regex]::Replace($content, "(?is)<script>\s*document\.addEventListener\('DOMContentLoaded',\s*\(\)\s*=>\s*\{\s*const\s+notifTrigger\s*=.*?<\/script>\s*", "")
        
        # Now add exactly one of each before </body>
        $cleanScripts = @"
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const profileTrigger = document.querySelector('.js-profile-trigger');
            const profileDropdown = document.querySelector('.js-profile-dropdown');
            if (profileTrigger && profileDropdown) {
                profileTrigger.addEventListener('click', (e) => {
                    e.stopPropagation();
                    profileDropdown.classList.toggle('hidden');
                });
                document.addEventListener('click', (e) => {
                    if (!profileDropdown.contains(e.target) && !profileTrigger.contains(e.target)) {
                        profileDropdown.classList.add('hidden');
                    }
                });
            }
        });
    </script>
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const notifTrigger = document.querySelector('.js-notification-trigger');
            const notifDropdown = document.querySelector('.js-notification-dropdown');
            if (notifTrigger && notifDropdown) {
                notifTrigger.addEventListener('click', (e) => {
                    e.stopPropagation();
                    notifDropdown.classList.toggle('hidden');
                });
                document.addEventListener('click', (e) => {
                    if (!notifDropdown.contains(e.target) && !notifTrigger.contains(e.target)) {
                        notifDropdown.classList.add('hidden');
                    }
                });
            }
        });
    </script>
</body>
"@
        
        if ($content -like "*</body>*") {
            # Find the last </body> and replace it
            # To be safe, remove </body> first if we are going to append it
            $content = $content.Replace("</body>", "")
            $content = $content.Trim() + "`n" + $cleanScripts
        }
        
        [System.IO.File]::WriteAllText((Resolve-Path $file).Path, $content, [System.Text.Encoding]::UTF8)
        Write-Host "Cleaned script tags in: $file"
    }
}
