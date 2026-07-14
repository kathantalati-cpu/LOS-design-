$content = Get-Content 'Loan.html' -Encoding UTF8
$newContent = @()

$inCorruptedSection = $false
$inserted = $false

$replacement = @"
        <header
            class="bg-surface h-20 w-full flex justify-between items-center px-gutter border-b border-surface-variant z-40 sticky top-0 transition-all-smooth">
            <!-- Mobile Menu Button -->
            <button class="md:hidden p-2 text-on-surface">
                <span class="material-symbols-outlined">menu</span>
            </button>
            <!-- Brand/Title Area for Mobile, Empty for Desktop (Brand is in sidebar) -->
            <div class="md:hidden flex items-center">
                <img alt="Del Capital Logo" class="h-8"
                    src="https://lh3.googleusercontent.com/aida-public/AB6AXuAmcgnMuyeAHUfzk-N65PddN86D9YeX5F_lFQYQ7A40cu-pwvFlOVVsxSBSwUuHUvo1UlHbED5x1W_XMBfq7NFbPm0ysPqiT_eiisVetVGQsvsSWgtv0mDKZdQ5KaBYVPifTueMRl3UUlWB3mXrMWwl5HuPuZFgE-L4hZgap6DPz_310Uuahn0QC_YQRC-XbCDN-z6NUOZ_DqClIIz014tUMBhEHuRuBU2QZIY_57FdtKjv6az3Uez1QU3AuZkO6nnESu0" />
            </div>
            <div class="hidden md:block">
                <!-- Placeholder for Search or Contextual Actions if needed -->
            </div>
            <!-- Right Actions -->
            <div class="flex items-center gap-4">
                <button
                    class="relative p-2 text-secondary hover:bg-surface-container-low rounded-full transition-colors">
                    <span class="material-symbols-outlined">notifications</span>
                    <span
                        class="absolute top-1.5 right-1.5 w-2 h-2 bg-primary-container rounded-full border border-surface"></span>
                </button>
                <div class="flex items-center gap-2 cursor-pointer hover:bg-surface-container-low p-1.5 rounded-full pr-4 transition-colors border border-surface-variant bg-surface-container-lowest shadow-sm group">
                    <div class="w-8 h-8 rounded-full overflow-hidden border border-surface-variant group-hover:border-primary transition-colors">
                        <img src="https://lh3.googleusercontent.com/aida-public/AB6AXuA2xeJ8KplaYeiTWgqFAAxiV3TeAlSAVSJXsPuj4PuF7GW4p-iX9X2v7pq4kxnjThFDg-FMgef6sq2RkZ94a0D9AYCtuZjhuw2m4odEg5Oq8cUN2N39PLze6azTJmbuyJPoG4azpsqy2fdtskYTtOqmdWG2yOT4Q6Sg1e3n-i9xBUrAoZmA44QDoUMOKkiNgbbeFukd_yBECmZsI4WtNjOG9hJ1-p9cIcmIMh15BSXtHnOLW6Dkl_eufw" alt="Kathan Talati" class="w-full h-full object-cover" />
                    </div>
                    <span class="font-label-md text-on-surface font-semibold">Kathan T.</span>
                    <span class="material-symbols-outlined text-secondary text-[16px] group-hover:text-primary transition-colors">expand_more</span>
                </div>
            </div>
        </header>
        <div class="flex-1 p-4 md:p-6 lg:p-gutter max-w-container-max mx-auto w-full">
            <!-- Header Section -->
            <div class="mb-8">
                <h1 class="font-headline-xl text-headline-xl text-on-surface mb-1 flex items-center gap-2">
                    Moving Your Funds Securely <span class="text-2xl">💸</span>
                </h1>
                <p class="text-secondary font-body-md">Application ID: DEL-20260701-0001</p>
            </div>
            <!-- Hero Stats Grid -->
            <div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
                <!-- Live Fund Tracker (Top Right replacement) -->
                <div
                    class="md:col-span-3 bg-surface-container-lowest border border-surface-variant rounded-xl p-5 shadow-sm flex flex-col md:flex-row justify-between items-start md:items-center gap-4">
                    <div class="flex items-center gap-4">
                        <div class="bg-primary-container/10 p-3 rounded-full">
                            <span
                                class="material-symbols-outlined text-primary-container text-3xl">currency_rupee</span>
                        </div>
"@

for ($i = 0; $i -lt $content.Length; $i++) {
    $line = $content[$i]
    if ($line.Trim() -eq "<header") {
        if (-not $inserted) {
            $replacementLines = $replacement -split "`r`n"
            foreach ($rLine in $replacementLines) {
                $newContent += $rLine
            }
            $inserted = $true
            $inCorruptedSection = $true
        }
    }
    
    if ($inCorruptedSection) {
        if ($line.Trim() -eq "<div>" -and $content[$i+1].Trim() -match "Money in Transit") {
            $inCorruptedSection = $false
            $newContent += $line
        }
    } else {
        if ($line.Trim() -ne "<header") {
            $newContent += $line
        }
    }
}

Set-Content -Path 'Loan.html' -Value $newContent -Encoding UTF8
Write-Host "Loan.html restored successfully!"
