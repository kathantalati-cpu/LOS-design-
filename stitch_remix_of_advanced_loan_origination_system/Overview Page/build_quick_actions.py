import sys

file_path = 'QuickActions.html'
with open(file_path, 'r', encoding='utf-8') as f:
    lines = f.readlines()

new_content = lines[:605]

header = '''
            <div class="flex flex-col gap-2 mb-6 mt-4">
                <h2 class="font-headline-xl text-headline-xl text-on-surface">Quick Actions</h2>
                <p class="font-body-lg text-body-lg text-secondary">All your account actions in one place.</p>
            </div>
            
            <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
'''
new_content.append(header)

actions = [
    ('payments', 'Pay EMI', 'primary/10', 'primary'),
    ('download', 'Statement', 'surface-container-low', 'premium-navy'),
    ('exit_to_app', 'Foreclose', 'surface-container-low', 'premium-navy'),
    ('support_agent', 'Support', 'surface-container-low', 'premium-navy'),
    ('edit', 'Edit Profile', 'surface-container-low', 'premium-navy'),
    ('download', 'Download KYC', 'surface-container-low', 'premium-navy'),
    ('confirmation_number', 'Raise Ticket', 'achievement-gold-container/60', 'achievement-gold'),
    ('account_balance', 'Update Bank', 'surface-container-low', 'premium-navy'),
    ('group', 'Manage Nominee', 'surface-container-low', 'premium-navy'),
    ('history_edu', 'View Loan Agreement', 'surface-container-low', 'premium-navy'),
    ('receipt_long', 'Download Tax Certificate', 'surface-container-low', 'premium-navy'),
    ('security', 'Security Settings', 'surface-container-low', 'premium-navy'),
    ('credit_score', 'Check Credit Score', 'surface-container-low', 'premium-navy'),
    ('assignment_turned_in', 'E-Mandate Setup', 'surface-container-low', 'premium-navy'),
    ('payment', 'Prepayment Request', 'surface-container-low', 'premium-navy'),
    ('contact_support', 'Contact Nodal Officer', 'surface-container-low', 'premium-navy'),
    ('timeline', 'Track Loan', 'surface-container-low', 'premium-navy'),
    ('badge', 'Update KYC', 'surface-container-low', 'premium-navy'),
    ('add_circle', 'Apply for New Loan', 'surface-container-low', 'premium-navy'),
    ('password', 'Change Password', 'surface-container-low', 'premium-navy'),
    ('notifications', 'Notification Preferences', 'surface-container-low', 'premium-navy'),
    ('location_on', 'Locate Branch', 'surface-container-low', 'premium-navy'),
    ('chat', 'Chat with Us', 'surface-container-low', 'premium-navy'),
]

for icon, title, bg_class, text_class in actions:
    btn = f'''
                <button class="flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group">
                    <div class="w-14 h-14 rounded-full bg-{bg_class} text-{text_class} flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors">
                        <span class="material-symbols-outlined text-[28px]">{icon}</span>
                    </div>
                    <span class="font-label-md font-medium text-on-surface text-center">{title}</span>
                </button>
'''
    new_content.append(btn)

new_content.append('            </div>\n')

new_content.extend(lines[1367:])

with open(file_path, 'w', encoding='utf-8') as f:
    f.writelines(new_content)

print('QuickActions.html modified successfully!')
