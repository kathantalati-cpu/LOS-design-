$files = @(
    "Overview Page\Overview.html",
    "Overview Page\Overview2.html",
    "Overview Page\QuickActions.html",
    "del_capital_live_transfer_control_center\Loan.html",
    "del_capital_ai_powered_document_management\Document.html",
    "account_profile_del_capital_customer_360\Profile.html",
    "del_capital_journey_aware_support_hub\Support.html"
)

# Target block to replace:
# Matches <button ...> notifications ... </button>
# This pattern matches buttons containing "notifications" inside their innerHTML.
$regexNotificationBtn = '(?is)<button[^>]*?>\s*(?:<span[^>]*?>notifications</span>|<span[^>]*?>notifications</span>.*?<span[^>]*?></span>)\s*</button>'

$replacement = @"
                <div class="relative inline-block text-left">
                    <button class="js-notification-trigger relative p-2 text-secondary hover:bg-surface-container-low rounded-full transition-colors active:opacity-80">
                        <span class="material-symbols-outlined" data-icon="notifications">notifications</span>
                        <!-- Flashing yellow notification badge if needed, or simple red dot -->
                        <span class="absolute top-1.5 right-1.5 w-2 h-2 bg-tertiary rounded-full border border-surface"></span>
                    </button>
                    <!-- Notification Panel Dropdown -->
                    <div class="js-notification-dropdown absolute right-0 mt-2 w-80 bg-white border border-surface-variant rounded-xl shadow-lg py-2 hidden z-50">
                        <div class="px-4 py-2 border-b border-surface-variant flex justify-between items-center">
                            <span class="font-bold text-on-surface">Notifications</span>
                            <span class="text-xs text-primary font-semibold cursor-pointer hover:underline">Mark all read</span>
                        </div>
                        <div class="max-h-64 overflow-y-auto divide-y divide-surface-variant/50">
                            <!-- Notification 1 -->
                            <div class="px-4 py-3 hover:bg-surface-variant/20 transition-colors flex gap-3">
                                <div class="w-2 h-2 rounded-full bg-tertiary mt-2 shrink-0"></div>
                                <div class="flex-1">
                                    <p class="text-xs font-bold text-on-surface">Disbursement Processing</p>
                                    <p class="text-[11px] text-secondary mt-0.5">Your loan is currently at the RBI Settlement stage.</p>
                                    <p class="text-[10px] text-outline mt-1">2 mins ago</p>
                                </div>
                            </div>
                            <!-- Notification 2 -->
                            <div class="px-4 py-3 hover:bg-surface-variant/20 transition-colors flex gap-3">
                                <div class="w-2 h-2 rounded-full bg-tertiary mt-2 shrink-0"></div>
                                <div class="flex-1">
                                    <p class="text-xs font-bold text-on-surface">Document Verified</p>
                                    <p class="text-[11px] text-secondary mt-0.5">Sanction letter has been verified successfully.</p>
                                    <p class="text-[10px] text-outline mt-1">1 hour ago</p>
                                </div>
                            </div>
                            <!-- Notification 3 -->
                            <div class="px-4 py-3 hover:bg-surface-variant/20 transition-colors flex gap-3">
                                <div class="w-2 h-2 rounded-full bg-transparent mt-2 shrink-0"></div>
                                <div class="flex-1">
                                    <p class="text-xs text-on-surface">Welcome to Del Capital</p>
                                    <p class="text-[11px] text-secondary mt-0.5">Your customer origin portal setup is complete.</p>
                                    <p class="text-[10px] text-outline mt-1">1 day ago</p>
                                </div>
                            </div>
                        </div>
                        <div class="px-4 py-2 border-t border-surface-variant text-center">
                            <a href="#" class="text-xs text-primary font-bold hover:underline">View All Notifications</a>
                        </div>
                    </div>
                </div>
"@

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = [System.IO.File]::ReadAllText((Resolve-Path $file).Path)
        
        # Replace the notification button
        $newContent = [System.Text.RegularExpressions.Regex]::Replace($content, $regexNotificationBtn, $replacement)
        
        # Inject the script block at the end of the body if not already present
        $scriptBlock = @"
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
        if ($newContent -like "*</body>*") {
            $newContent = $newContent.Replace("</body>", $scriptBlock)
        }
        
        [System.IO.File]::WriteAllText((Resolve-Path $file).Path, $newContent, [System.Text.Encoding]::UTF8)
        Write-Host "Injected notification panel dropdown in: $file"
    } else {
        Write-Host "File not found: $file"
    }
}
