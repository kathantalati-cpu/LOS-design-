$filePath = "del_capital_live_transfer_control_center\Loan.html"
$content = [System.IO.File]::ReadAllText((Resolve-Path $filePath).Path)

$target = '                    <!-- Security Status -->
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

$replacement = '                    <!-- EMI Calendar -->
                    <div class="bg-surface-container-lowest border border-surface-variant rounded-xl p-6 shadow-sm">
                        <div class="flex justify-between items-center mb-4">
                            <h3 class="font-label-md text-on-surface font-bold">EMI Schedule</h3>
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
$target = $target.Replace("`r`n", "`n")
$replacement = $replacement.Replace("`r`n", "`n")
$content = $content.Replace("`r`n", "`n")

if ($content.Contains($target)) {
    $content = $content.Replace($target, $replacement)
    [System.IO.File]::WriteAllText((Resolve-Path $filePath).Path, $content, [System.Text.Encoding]::UTF8)
    Write-Host "Loan.html updated with calendar successfully!"
} else {
    Write-Host "Error: Target Security Status block not found in Loan.html"
}
