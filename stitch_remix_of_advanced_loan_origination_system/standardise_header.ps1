param()
$root = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system"

# ─── Canonical right block ─────────────────────────────────────────
function Get-RightBlock {
    return @'
                <!-- RIGHT ZONE: Notifications + Profile -->
                <div class="std-header-right">
                    <!-- Notification Bell -->
                    <div class="relative">
                        <button class="js-notification-trigger std-icon-btn" aria-label="Notifications">
                            <span class="material-symbols-outlined">notifications</span>
                            <span class="std-notif-dot"></span>
                        </button>
                        <div class="js-notification-dropdown std-dropdown w-80 hidden">
                            <div class="px-4 py-2.5 border-b border-surface-variant flex justify-between items-center">
                                <span class="font-bold text-sm text-on-surface">Notifications</span>
                                <span class="text-xs text-primary font-semibold cursor-pointer hover:underline">Mark all read</span>
                            </div>
                            <div class="max-h-64 overflow-y-auto divide-y divide-surface-variant/50">
                                <div class="px-4 py-3 hover:bg-surface-variant/20 transition-colors flex gap-3">
                                    <div class="w-2 h-2 rounded-full bg-tertiary mt-1.5 shrink-0"></div>
                                    <div class="flex-1">
                                        <p class="text-xs font-bold text-on-surface">Disbursement Processing</p>
                                        <p class="text-[11px] text-secondary mt-0.5">Your loan is currently at the RBI Settlement stage.</p>
                                        <p class="text-[10px] text-outline mt-1">2 mins ago</p>
                                    </div>
                                </div>
                                <div class="px-4 py-3 hover:bg-surface-variant/20 transition-colors flex gap-3">
                                    <div class="w-2 h-2 rounded-full bg-tertiary mt-1.5 shrink-0"></div>
                                    <div class="flex-1">
                                        <p class="text-xs font-bold text-on-surface">Document Verified</p>
                                        <p class="text-[11px] text-secondary mt-0.5">Sanction letter has been verified successfully.</p>
                                        <p class="text-[10px] text-outline mt-1">1 hour ago</p>
                                    </div>
                                </div>
                                <div class="px-4 py-3 hover:bg-surface-variant/20 transition-colors flex gap-3">
                                    <div class="w-2 h-2 rounded-full bg-transparent mt-1.5 shrink-0"></div>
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
                    <!-- Profile Pill -->
                    <div class="relative">
                        <div class="js-profile-trigger std-profile-pill group" role="button" tabindex="0">
                            <div class="std-avatar">
                                <img src="https://lh3.googleusercontent.com/aida-public/AB6AXuA2xeJ8KplaYeiTWgqFAAxiV3TeAlSAVSJXsPuj4PuF7GW4p-iX9X2v7pq4kxnjThFDg-FMgef6sq2RkZ94a0D9AYCtuZjhuw2m4odEg5Oq8cUN2N39PLze6azTJmbuyJPoG4azpsqy2fdtskYTtOqmdWG2yOT4Q6Sg1e3n-i9xBUrAoZmA44QDoUMOKkiNgbbeFukd_yBECmZsI4WtNjOG9hJ1-p9cIcmIMh15BSXtHnOLW6Dkl_eufw" alt="Kathan Talati" />
                            </div>
                            <span class="std-profile-name">Kathan T.</span>
                            <span class="material-symbols-outlined std-chevron group-hover:text-primary">expand_more</span>
                        </div>
                        <div class="js-profile-dropdown std-dropdown w-48 hidden">
                            <a href="../account_profile_del_capital_customer_360/Profile.html" class="std-dd-item">
                                <span class="material-symbols-outlined text-[18px]">edit</span> Edit Profile
                            </a>
                            <a href="../del_capital_journey_aware_support_hub/Support.html" class="std-dd-item">
                                <span class="material-symbols-outlined text-[18px]">help_outline</span> Need Help?
                            </a>
                            <div class="border-t border-surface-variant my-1"></div>
                            <a href="#" class="std-dd-item std-dd-danger">
                                <span class="material-symbols-outlined text-[18px]">logout</span> Sign Out
                            </a>
                        </div>
                    </div>
                </div>
'@
}

# ─── Page definitions ──────────────────────────────────────────────
$pages = @(
    [pscustomobject]@{ path="Overview Page\Overview.html";                            title="Overview";              icon="dashboard" },
    [pscustomobject]@{ path="Overview Page\QuickActions.html";                        title="Quick Actions";         icon="flash_on" },
    [pscustomobject]@{ path="Overview Page\Overview2.html";                           title="Overview";              icon="dashboard" },
    [pscustomobject]@{ path="del_capital_live_transfer_control_center\Loan.html";     title="My Loan";               icon="account_balance_wallet" },
    [pscustomobject]@{ path="del_capital_journey_aware_support_hub\Support.html";     title="Support &amp; Help";    icon="support_agent" },
    [pscustomobject]@{ path="del_capital_ai_powered_document_management\Document.html"; title="Documents";           icon="description" },
    [pscustomobject]@{ path="account_profile_del_capital_customer_360\Profile.html";  title="My Profile";            icon="person" },
    [pscustomobject]@{ path="del_capital_rbi_compliance\Compliance.html";             title="RBI Compliance Hub";    icon="policy" }
)

$rightBlock = Get-RightBlock

foreach ($p in $pages) {
    $fullPath = Join-Path $root $p.path
    $content  = [System.IO.File]::ReadAllText($fullPath, [System.Text.Encoding]::UTF8)

    $newHeader = @"
        <!-- STANDARDISED HEADER: [Page Title] | [Search] | [Actions] -->
        <header class="std-header">

            <!-- LEFT: Page Title -->
            <div class="std-header-left">
                <span class="material-symbols-outlined std-page-icon">$($p.icon)</span>
                <h1 class="std-page-title">$($p.title)</h1>
            </div>

            <!-- CENTER: Global Search -->
            <div class="std-header-center">
                <div id="gs-bar">
                    <span class="material-symbols-outlined gs-icon-left">search</span>
                    <input id="gs-input" type="text" placeholder="Search anything... (Ctrl+K)" autocomplete="off" spellcheck="false" />
                    <span class="gs-kbd">Ctrl+K</span>
                    <div id="gs-dropdown" class="gs-hidden"></div>
                </div>
            </div>

$rightBlock        </header>
"@

    $regexOpts = [System.Text.RegularExpressions.RegexOptions]::Singleline
    $newContent = [System.Text.RegularExpressions.Regex]::Replace($content, '<header[\s\S]*?</header>', $newHeader, $regexOpts)

    if ($newContent -ne $content) {
        [System.IO.File]::WriteAllText($fullPath, $newContent, [System.Text.Encoding]::UTF8)
        Write-Host "Standardised: $($p.path)"
    } else {
        Write-Host "No header found: $($p.path)"
    }
}
Write-Host "Done."
