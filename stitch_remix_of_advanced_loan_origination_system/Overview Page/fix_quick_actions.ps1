$filePath = "QuickActions.html"
$content = [System.IO.File]::ReadAllText((Resolve-Path $filePath).Path)

# We find the Chat with Us block that is broken
$targetStr = '<button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-surface-container-low text-premium-navy flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">chat</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">Chat with Us</span>
    <div id="toast-root" aria-live="polite"></div>'

# We replace it with the corrected Chat with Us button, the 9 new buttons, and closing tags
$replacementStr = @"
                <button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-surface-container-low text-premium-navy flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">chat</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">Chat with Us</span>
                </button>
                <button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-surface-container-low text-premium-navy flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">calculate</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">EMI Calculator</span>
                </button>
                <button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-surface-container-low text-premium-navy flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">description</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">Interest Certificate</span>
                </button>
                <button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-surface-container-low text-premium-navy flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">gavel</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">Legal Terms &amp; Conditions</span>
                </button>
                <button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-surface-container-low text-premium-navy flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">autorenew</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">Autopay Settings</span>
                </button>
                <button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-surface-container-low text-premium-navy flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">verified_user</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">Insurance Claim Form</span>
                </button>
                <button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-surface-container-low text-premium-navy flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">percent</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">Rate Change Request</span>
                </button>
                <button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-surface-container-low text-premium-navy flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">drafts</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">E-Sign Pending Docs</span>
                </button>
                <button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-surface-container-low text-premium-navy flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">mail</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">Update Email Address</span>
                </button>
                <button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-surface-container-low text-premium-navy flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">call</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">Callback Request</span>
                </button>
            </div>
        </div>
    </main>

    <!-- Toast root -->
    <div id="toast-root" aria-live="polite"></div>
"@

$newContent = $content.Replace($targetStr, $replacementStr)
[System.IO.File]::WriteAllText((Resolve-Path $filePath).Path, $newContent, [System.Text.Encoding]::UTF8)
Write-Host "QuickActions.html fixed and expanded successfully!"
