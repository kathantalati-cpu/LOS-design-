$files = @(
    @{
        Path = "Overview Page\Overview.html"
        ProfilePath = "../account_profile_del_capital_customer_360/Profile.html"
        QuickActionsPath = "QuickActions.html"
    },
    @{
        Path = "Overview Page\Overview2.html"
        ProfilePath = "../account_profile_del_capital_customer_360/Profile.html"
        QuickActionsPath = "QuickActions.html"
    },
    @{
        Path = "Overview Page\QuickActions.html"
        ProfilePath = "../account_profile_del_capital_customer_360/Profile.html"
        QuickActionsPath = "QuickActions.html"
    },
    @{
        Path = "del_capital_live_transfer_control_center\Loan.html"
        ProfilePath = "../account_profile_del_capital_customer_360/Profile.html"
        QuickActionsPath = "../Overview Page/QuickActions.html"
    },
    @{
        Path = "del_capital_ai_powered_document_management\Document.html"
        ProfilePath = "../account_profile_del_capital_customer_360/Profile.html"
        QuickActionsPath = "../Overview Page/QuickActions.html"
    },
    @{
        Path = "account_profile_del_capital_customer_360\Profile.html"
        ProfilePath = "Profile.html"
        QuickActionsPath = "../Overview Page/QuickActions.html"
    },
    @{
        Path = "del_capital_journey_aware_support_hub\Support.html"
        ProfilePath = "../account_profile_del_capital_customer_360/Profile.html"
        QuickActionsPath = "../Overview Page/QuickActions.html"
    }
)

$targetHtml = '<div class="flex items-center gap-2 cursor-pointer hover:bg-surface-container-low p-1.5 rounded-full pr-4 transition-colors border border-surface-variant bg-surface-container-lowest shadow-sm group">
                    <div class="w-8 h-8 rounded-full overflow-hidden border border-surface-variant group-hover:border-primary transition-colors">
                        <img src="https://lh3.googleusercontent.com/aida-public/AB6AXuA2xeJ8KplaYeiTWgqFAAxiV3TeAlSAVSJXsPuj4PuF7GW4p-iX9X2v7pq4kxnjThFDg-FMgef6sq2RkZ94a0D9AYCtuZjhuw2m4odEg5Oq8cUN2N39PLze6azTJmbuyJPoG4azpsqy2fdtskYTtOqmdWG2yOT4Q6Sg1e3n-i9xBUrAoZmA44QDoUMOKkiNgbbeFukd_yBECmZsI4WtNjOG9hJ1-p9cIcmIMh15BSXtHnOLW6Dkl_eufw" alt="Kathan Talati" class="w-full h-full object-cover" />
                    </div>
                    <span class="font-label-md text-on-surface font-semibold">Kathan T.</span>
                    <span class="material-symbols-outlined text-secondary text-[16px] group-hover:text-primary transition-colors">expand_more</span>
                </div>'

foreach ($file in $files) {
    $filePath = $file.Path
    if (Test-Path $filePath) {
        $content = [System.IO.File]::ReadAllText((Resolve-Path $filePath).Path)
        
        # Build replacement HTML with correct paths
        $replacementHtml = @"
                <div class="relative inline-block text-left">
                    <div class="js-profile-trigger flex items-center gap-2 cursor-pointer hover:bg-surface-container-low p-1.5 rounded-full pr-4 transition-colors border border-surface-variant bg-surface-container-lowest shadow-sm group">
                        <div class="w-8 h-8 rounded-full overflow-hidden border border-surface-variant group-hover:border-primary transition-colors">
                            <img src="https://lh3.googleusercontent.com/aida-public/AB6AXuA2xeJ8KplaYeiTWgqFAAxiV3TeAlSAVSJXsPuj4PuF7GW4p-iX9X2v7pq4kxnjThFDg-FMgef6sq2RkZ94a0D9AYCtuZjhuw2m4odEg5Oq8cUN2N39PLze6azTJmbuyJPoG4azpsqy2fdtskYTtOqmdWG2yOT4Q6Sg1e3n-i9xBUrAoZmA44QDoUMOKkiNgbbeFukd_yBECmZsI4WtNjOG9hJ1-p9cIcmIMh15BSXtHnOLW6Dkl_eufw" alt="Kathan Talati" class="w-full h-full object-cover" />
                        </div>
                        <span class="font-label-md text-on-surface font-semibold">Kathan T.</span>
                        <span class="material-symbols-outlined text-secondary text-[16px] group-hover:text-primary transition-colors">expand_more</span>
                    </div>
                    <!-- Dropdown Menu -->
                    <div class="js-profile-dropdown absolute right-0 mt-2 w-48 bg-white border border-surface-variant rounded-xl shadow-lg py-1 hidden z-50">
                        <a href="$($file.ProfilePath)" class="flex items-center gap-2 px-4 py-2 text-sm text-secondary hover:bg-surface-variant/50 hover:text-primary transition-colors">
                            <span class="material-symbols-outlined text-[18px]">edit</span>
                            Edit Profile
                        </a>
                        <a href="$($file.QuickActionsPath)" class="flex items-center gap-2 px-4 py-2 text-sm text-secondary hover:bg-surface-variant/50 hover:text-primary transition-colors">
                            <span class="material-symbols-outlined text-[18px]">flash_on</span>
                            Quick Actions
                        </a>
                        <div class="border-t border-surface-variant my-1"></div>
                        <a href="#" class="flex items-center gap-2 px-4 py-2 text-sm text-error hover:bg-error-container/20 transition-colors">
                            <span class="material-symbols-outlined text-[18px]">logout</span>
                            Sign Out
                        </a>
                    </div>
                </div>
"@

        # Replace target HTML
        # Using simple String.Replace to avoid regex spacing matching issues
        $newContent = $content.Replace($targetHtml, $replacementHtml)
        
        # Check if the script block is already added, if not add it before </body>
        if ($newContent -notlike "*js-profile-trigger*") {
            # In case the exact profile html string had spacing differences
            # Let's log it
            Write-Host "Warning: Profile HTML string not replaced in $filePath due to formatting mismatch."
        }

        $scriptBlock = @"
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
</body>
"@
        if ($newContent -like "*</body>*") {
            $newContent = $newContent.Replace("</body>", $scriptBlock)
        }

        [System.IO.File]::WriteAllText((Resolve-Path $filePath).Path, $newContent, [System.Text.Encoding]::UTF8)
        Write-Host "Updated with dropdown: $filePath"
    } else {
        Write-Host "File not found: $filePath"
    }
}
