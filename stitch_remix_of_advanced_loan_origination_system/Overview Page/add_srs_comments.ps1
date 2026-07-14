$file_path = "c:\Users\katha\OneDrive\LOS Design\stitch_remix_of_advanced_loan_origination_system\Overview Page\Overview.html"
$content = [System.IO.File]::ReadAllText($file_path, [System.Text.Encoding]::UTF8)

$replacements = @{
    "<!-- SideNavBar -->" = @"
    <!-- [SRS: Functional Requirement - Navigation Component]
         - Must provide links to all main modules (Overview, My Loan, Transactions, Support).
         - State: Collapsible/Expandable via toggle button.
         - Non-functional: Must remain sticky/fixed on the left during scroll. -->
    <!-- SideNavBar -->
"@

    "<!-- TopNavBar -->" = @"
        <!-- [SRS: Functional Requirement - Global Header]
             - Includes user profile dropdown, notification center, and global search.
             - Data dependency: Current user context, unread notification count. -->
        <!-- TopNavBar -->
"@

    "<!-- Top Stats Row" = @"
            <!-- [SRS: Functional Requirement - Key Metrics Dashboard (Stat Cards)]
                 - Displays 4 key performance/status indicators (e.g., Loan Health, Next EMI, Outstanding Balance, Credit Score).
                 - Data dependency: Real-time or cached metrics from the core banking/LOS system.
                 - UI/UX: Should display loading skeletons during data fetch. -->
            <!-- Top Stats Row
"@

    "<!-- Repayment Progress & Loan Journey Column -->" = @"
                <!-- [SRS: Functional Requirement - Repayment Progress Widget]
                     - Visualizes amount paid vs total loan amount.
                     - Data dependency: Outstanding balance, total disbursed amount, EMI schedule.
                     - Actionable: Includes dropdown to switch context between multiple active loans. -->
                <!-- Repayment Progress & Loan Journey Column -->
"@

    "<!-- Left: Loan Timeline Widget -->" = @"
                <!-- [SRS: Functional Requirement - Loan Journey/Timeline]
                     - Displays the chronological steps of the loan lifecycle (e.g., Application, Verification, Sanction, Disbursement).
                     - State: Tracks 'Done', 'Current', and 'Future' milestones.
                     - Data dependency: Current application/loan state from the backend workflow engine. -->
                <!-- Left: Loan Timeline Widget -->
"@

    "<!-- Personalized Offers -->" = @"
                <!-- [SRS: Functional Requirement - Personalized Offers (Cross-sell/Up-sell)]
                     - Displays contextual offers (e.g., Pre-approved top-up loan).
                     - Data dependency: Recommendation engine or pre-approved limits assigned by risk system. -->
                <!-- Personalized Offers -->
"@

    "<!-- Right: Smart Alerts -->" = @"
                <!-- [SRS: Functional Requirement - Smart Alerts System]
                     - Surfaces critical, time-sensitive actions requiring user attention (e.g., pending EMI, expiring documents).
                     - Interaction: Clicking an alert should route the user directly to the resolution flow. -->
                <!-- Right: Smart Alerts -->
"@

    "<!-- Right: Quick Actions Panel -->" = @"
                <!-- [SRS: Functional Requirement - Quick Actions]
                     - Provides one-click access to highly frequent tasks (Pay EMI, Top-up, Statements, Mandate, NOC, etc.).
                     - Interaction: Includes explicit confirmation loops (toast notifications) upon action completion. -->
                <!-- Right: Quick Actions Panel -->
"@

    "<!-- Badges Row -->" = @"
            <!-- [SRS: Functional Requirement - Gamification/Status Badges]
                 - Displays user achievements or account standing (e.g., 'Excellent Payer').
                 - Non-functional: Designed to incentivize positive repayment behavior. -->
            <!-- Badges Row -->
"@

    "<!-- Payment History Table -->" = @"
            <!-- [SRS: Functional Requirement - Payment History/Ledger Table]
                 - Tabular view of recent transactions (Date, Amount, Type, Status).
                 - Actions: Download receipt for successful payments.
                 - Data dependency: Transaction ledger data. Must support pagination or 'View All'. -->
            <!-- Payment History Table -->
"@

    "<!-- Dual Column Footer -->" = @"
            <!-- [SRS: Functional Requirement - Account Snapshot & Document Vault]
                 - Provides read-only view of core loan terms (Interest rate, Tenure).
                 - Lists KYC/Income documents and their verification status.
                 - Actions: Upload new documents if status is 'Pending' or 'Rejected'. -->
            <!-- Dual Column Footer -->
"@
}

foreach ($key in $replacements.Keys) {
    if ($content.Contains($key)) {
        # Using string replacement to replace only the first occurrence would be complex in plain PS, 
        # but since these are unique identifiers, regular Replace is fine.
        $content = $content.Replace($key, $replacements[$key])
    }
}

[System.IO.File]::WriteAllText($file_path, $content, [System.Text.Encoding]::UTF8)
Write-Output "Successfully added SRS comments."
