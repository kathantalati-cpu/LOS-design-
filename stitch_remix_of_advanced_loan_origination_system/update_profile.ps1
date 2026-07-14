$files = @(
    "Overview Page\Overview.html",
    "Overview Page\Overview2.html",
    "Overview Page\QuickActions.html",
    "del_capital_live_transfer_control_center\Loan.html",
    "del_capital_ai_powered_document_management\Document.html",
    "account_profile_del_capital_customer_360\Profile.html",
    "del_capital_journey_aware_support_hub\Support.html"
)

$replacement = '$1
                <div class="flex items-center gap-2 cursor-pointer hover:bg-surface-container-low p-1.5 rounded-full pr-4 transition-colors border border-surface-variant bg-surface-container-lowest shadow-sm group">
                    <div class="w-8 h-8 rounded-full overflow-hidden border border-surface-variant group-hover:border-primary transition-colors">
                        <img src="https://lh3.googleusercontent.com/aida-public/AB6AXuA2xeJ8KplaYeiTWgqFAAxiV3TeAlSAVSJXsPuj4PuF7GW4p-iX9X2v7pq4kxnjThFDg-FMgef6sq2RkZ94a0D9AYCtuZjhuw2m4odEg5Oq8cUN2N39PLze6azTJmbuyJPoG4azpsqy2fdtskYTtOqmdWG2yOT4Q6Sg1e3n-i9xBUrAoZmA44QDoUMOKkiNgbbeFukd_yBECmZsI4WtNjOG9hJ1-p9cIcmIMh15BSXtHnOLW6Dkl_eufw" alt="Kathan Talati" class="w-full h-full object-cover" />
                    </div>
                    <span class="font-label-md text-on-surface font-semibold">Kathan T.</span>
                    <span class="material-symbols-outlined text-secondary text-[16px] group-hover:text-primary transition-colors">expand_more</span>
                </div>
            $2'

$regex = [regex] '(?is)(<span[^>]*>notifications</span>\s*</button>).*?(</div>\s*</header>)'

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = [System.IO.File]::ReadAllText((Resolve-Path $file).Path)
        $newContent = $regex.Replace($content, $replacement)
        [System.IO.File]::WriteAllText((Resolve-Path $file).Path, $newContent, [System.Text.Encoding]::UTF8)
        Write-Host "Updated: $file"
    } else {
        Write-Host "File not found: $file"
    }
}
