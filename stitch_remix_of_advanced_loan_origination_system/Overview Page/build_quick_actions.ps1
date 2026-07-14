$content = Get-Content 'QuickActions.html' -Encoding UTF8
$newContent = @()

# Add lines 0 to 604 (index 0 to 604)
for ($i = 0; $i -le 604; $i++) {
    $newContent += $content[$i]
}

$header = @"
            <div class=`"flex flex-col gap-2 mb-6 mt-4`">
                <h2 class=`"font-headline-xl text-headline-xl text-on-surface`">Quick Actions</h2>
                <p class=`"font-body-lg text-body-lg text-secondary`">All your account actions in one place.</p>
            </div>
            
            <div class=`"grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4`">
"@
$newContent += $header

$actions = @(
    @("payments", "Pay EMI", "primary/10", "primary"),
    @("download", "Statement", "surface-container-low", "premium-navy"),
    @("exit_to_app", "Foreclose", "surface-container-low", "premium-navy"),
    @("support_agent", "Support", "surface-container-low", "premium-navy"),
    @("edit", "Edit Profile", "surface-container-low", "premium-navy"),
    @("download", "Download KYC", "surface-container-low", "premium-navy"),
    @("confirmation_number", "Raise Ticket", "achievement-gold-container/60", "achievement-gold"),
    @("account_balance", "Update Bank", "surface-container-low", "premium-navy"),
    @("group", "Manage Nominee", "surface-container-low", "premium-navy"),
    @("history_edu", "View Loan Agreement", "surface-container-low", "premium-navy"),
    @("receipt_long", "Download Tax Certificate", "surface-container-low", "premium-navy"),
    @("security", "Security Settings", "surface-container-low", "premium-navy"),
    @("credit_score", "Check Credit Score", "surface-container-low", "premium-navy"),
    @("assignment_turned_in", "E-Mandate Setup", "surface-container-low", "premium-navy"),
    @("payment", "Prepayment Request", "surface-container-low", "premium-navy"),
    @("contact_support", "Contact Nodal Officer", "surface-container-low", "premium-navy"),
    @("timeline", "Track Loan", "surface-container-low", "premium-navy"),
    @("badge", "Update KYC", "surface-container-low", "premium-navy"),
    @("add_circle", "Apply for New Loan", "surface-container-low", "premium-navy"),
    @("password", "Change Password", "surface-container-low", "premium-navy"),
    @("notifications", "Notification Preferences", "surface-container-low", "premium-navy"),
    @("location_on", "Locate Branch", "surface-container-low", "premium-navy"),
    @("chat", "Chat with Us", "surface-container-low", "premium-navy")
)

foreach ($action in $actions) {
    $icon = $action[0]
    $title = $action[1]
    $bg_class = $action[2]
    $text_class = $action[3]
    
    $btn = @"
                <button class=`"flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group`">
                    <div class=`"w-14 h-14 rounded-full bg-$bg_class text-$text_class flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors`">
                        <span class=`"material-symbols-outlined text-[28px]`">$icon</span>
                    </div>
                    <span class=`"font-label-md font-medium text-on-surface text-center`">$title</span>
                </button>
"@
    $newContent += $btn
}

$newContent += "            </div>"

# Add lines from 1367 to the end
for ($i = 1367; $i -lt $content.Length; $i++) {
    $newContent += $content[$i]
}

Set-Content -Path 'QuickActions.html' -Value $newContent -Encoding UTF8
Write-Host "QuickActions.html modified successfully!"
