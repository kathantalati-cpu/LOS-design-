$filePath = "del_capital_live_transfer_control_center\Loan.html"
$content = [System.IO.File]::ReadAllText((Resolve-Path $filePath).Path)

# 1. Profile Avatar replacement
$targetAvatar = '            <div
                class="flex items-center gap-2 cursor-pointer hover:bg-surface-container-low p-1.5 rounded-full pr-3 transition-colors border border-surface-variant bg-surface-container-lowest">
                <div
                    class="w-8 h-8 rounded-full bg-primary-container text-on-primary flex items-center justify-center font-bold text-sm">
                    KT
                </div>
                <span class="material-symbols-outlined text-secondary text-sm">expand_more</span>
            </div>'

$replacementAvatar = '                <div class="relative inline-block text-left">
                    <div class="js-profile-trigger flex items-center gap-2 cursor-pointer hover:bg-surface-container-low p-1.5 rounded-full pr-4 transition-colors border border-surface-variant bg-surface-container-lowest shadow-sm group">
                        <div class="w-8 h-8 rounded-full overflow-hidden border border-surface-variant group-hover:border-primary transition-colors">
                            <img src="https://lh3.googleusercontent.com/aida-public/AB6AXuA2xeJ8KplaYeiTWgqFAAxiV3TeAlSAVSJXsPuj4PuF7GW4p-iX9X2v7pq4kxnjThFDg-FMgef6sq2RkZ94a0D9AYCtuZjhuw2m4odEg5Oq8cUN2N39PLze6azTJmbuyJPoG4azpsqy2fdtskYTtOqmdWG2yOT4Q6Sg1e3n-i9xBUrAoZmA44QDoUMOKkiNgbbeFukd_yBECmZsI4WtNjOG9hJ1-p9cIcmIMh15BSXtHnOLW6Dkl_eufw" alt="Kathan Talati" class="w-full h-full object-cover" />
                        </div>
                        <span class="font-label-md text-on-surface font-semibold">Kathan T.</span>
                        <span class="material-symbols-outlined text-secondary text-[16px] group-hover:text-primary transition-colors">expand_more</span>
                    </div>
                    <!-- Dropdown Menu -->
                    <div class="js-profile-dropdown absolute right-0 mt-2 w-48 bg-white border border-surface-variant rounded-xl shadow-lg py-1 hidden z-50">
                        <a href="../account_profile_del_capital_customer_360/Profile.html" class="flex items-center gap-2 px-4 py-2 text-sm text-secondary hover:bg-surface-variant/50 hover:text-primary transition-colors">
                            <span class="material-symbols-outlined text-[18px]">edit</span>
                            Edit Profile
                        </a>
                        <a href="../Overview Page/QuickActions.html" class="flex items-center gap-2 px-4 py-2 text-sm text-secondary hover:bg-surface-variant/50 hover:text-primary transition-colors">
                            <span class="material-symbols-outlined text-[18px]">flash_on</span>
                            Quick Actions
                        </a>
                        <div class="border-t border-surface-variant my-1"></div>
                        <a href="#" class="flex items-center gap-2 px-4 py-2 text-sm text-error hover:bg-error-container/20 transition-colors">
                            <span class="material-symbols-outlined text-[18px]">logout</span>
                            Sign Out
                        </a>
                    </div>
                </div>'

# 2. Security Status -> Calendar replacement (using 16 spaces indentation)
$targetSecurity = '                <!-- Security Status -->
                <div class="bg-surface-container-lowest border border-surface-variant rounded-xl p-6 shadow-sm">
                    <h3 class="font-label-md text-on-surface font-bold mb-4">Security Status</h3>
                    <ul class="space-y-3">
                        <li class="flex items-center gap-3">
                            <span class="material-symbols-outlined text-tertiary text-sm">lock</span>
                            <span class="text-sm text-on-surface">Encrypted AES-256</span>
                        </li>
                        <li class="flex items-center gap-3">
                            <span class="material-symbols-outlined text-tertiary text-sm">gavel</span>
                            <span class="text-sm text-on-surface">RBI Compliant</span>
                        </li>
                        <li class="flex items-center gap-3">
                            <span class="material-symbols-outlined text-tertiary text-sm">verified</span>
                            <span class="text-sm text-on-surface">Digital Signature Verified</span>
                        </li>
                    </ul>
                </div>'

$replacementCalendar = '                <!-- EMI Calendar -->
                <div class="bg-surface-container-lowest border border-surface-variant rounded-xl p-6 shadow-sm">
                    <div class="flex justify-between items-center mb-4">
                        <h3 class="font-label-md text-on-surface font-bold text-sm">EMI Schedule</h3>
                        <span class="text-xs font-semibold text-primary">August 2026</span>
                    </div>
                    
                    <!-- Calendar Grid -->
                    <div class="space-y-2">
                        <!-- Days of Week Header -->
                        <div class="grid grid-cols-7 text-center text-[10px] font-bold text-secondary uppercase tracking-wider">
                            <div>Su</div>
                            <div>Mo</div>
                            <div>Tu</div>
                            <div>We</div>
                            <div>Th</div>
                            <div>Fr</div>
                            <div>Sa</div>
                        </div>
                        
                        <!-- Calendar Days (August 2026 starts on Saturday) -->
                        <div class="grid grid-cols-7 text-center text-xs font-medium text-on-surface gap-y-1">
                            <!-- Empty cells for days before Saturday (Su-Fr) -->
                            <div></div>
                            <div></div>
                            <div></div>
                            <div></div>
                            <div></div>
                            <div></div>
                            <!-- Aug 1 -->
                            <div class="py-1 text-secondary">1</div>
                            
                            <!-- Week 2 -->
                            <div class="py-1">2</div>
                            <div class="py-1">3</div>
                            <div class="py-1">4</div>
                            <!-- Aug 5 (Next EMI Date circled in red) -->
                            <div class="py-1 flex items-center justify-center">
                                <span class="w-6 h-6 rounded-full border-2 border-red-500 text-red-500 font-bold flex items-center justify-center ring-2 ring-red-500/20">5</span>
                            </div>
                            <div class="py-1">6</div>
                            <div class="py-1">7</div>
                            <div class="py-1">8</div>
                            
                            <!-- Week 3 -->
                            <div class="py-1">9</div>
                            <div class="py-1">10</div>
                            <div class="py-1">11</div>
                            <div class="py-1">12</div>
                            <div class="py-1">13</div>
                            <div class="py-1">14</div>
                            <div class="py-1">15</div>
                            
                            <!-- Week 4 -->
                            <div class="py-1">16</div>
                            <div class="py-1">17</div>
                            <div class="py-1">18</div>
                            <div class="py-1">19</div>
                            <div class="py-1">20</div>
                            <div class="py-1">21</div>
                            <div class="py-1">22</div>
                            
                            <!-- Week 5 -->
                            <div class="py-1">23</div>
                            <div class="py-1">24</div>
                            <div class="py-1">25</div>
                            <div class="py-1">26</div>
                            <div class="py-1">27</div>
                            <div class="py-1">28</div>
                            <div class="py-1">29</div>

                            <!-- Week 6 -->
                            <div class="py-1">30</div>
                            <div class="py-1">31</div>
                            <div></div>
                            <div></div>
                            <div></div>
                            <div></div>
                            <div></div>
                        </div>
                    </div>

                    <!-- Calendar Legend -->
                    <div class="mt-4 pt-3 border-t border-surface-variant/50 flex items-center justify-between text-xs">
                        <span class="text-secondary flex items-center gap-1.5">
                            <span class="w-2.5 h-2.5 rounded-full border-2 border-red-500"></span>
                            Next EMI Date
                        </span>
                        <span class="font-bold text-red-500">05 Aug 2026</span>
                    </div>
                </div>'

# Normalize newlines
$targetAvatar = $targetAvatar.Replace("`r`n", "`n")
$replacementAvatar = $replacementAvatar.Replace("`r`n", "`n")
$targetSecurity = $targetSecurity.Replace("`r`n", "`n")
$replacementCalendar = $replacementCalendar.Replace("`r`n", "`n")
$content = $content.Replace("`r`n", "`n")

# Replace avatar
if ($content.Contains($targetAvatar)) {
    $content = $content.Replace($targetAvatar, $replacementAvatar)
    Write-Host "Avatar replaced successfully!"
} else {
    Write-Host "Warning: Avatar target block not found."
}

# Replace security block
if ($content.Contains($targetSecurity)) {
    $content = $content.Replace($targetSecurity, $replacementCalendar)
    Write-Host "Security status box replaced with calendar!"
} else {
    Write-Host "Warning: Security Status target block not found."
}

[System.IO.File]::WriteAllText((Resolve-Path $filePath).Path, $content, [System.Text.Encoding]::UTF8)
Write-Host "Loan.html update completed!"
