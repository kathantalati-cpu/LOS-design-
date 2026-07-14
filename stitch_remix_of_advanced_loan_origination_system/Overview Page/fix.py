import re

with open('Overview.html', 'r', encoding='utf-8') as f:
    content = f.read()

# 1. Extract and remove ROW 3
row3_pattern = re.compile(r'(<!-- ROW 3 -->\s*<div class="grid grid-cols-1 lg:grid-cols-2 gap-gutter">\s*)(<!-- Personalized Offers -->.*?</div>\s*</div>\s*</div>)(\s*</div>)', re.DOTALL)
match = row3_pattern.search(content)

if match:
    offers_html = match.group(2)
    # Remove ROW 3 entirely
    content = content[:match.start()] + content[match.end():]
    
    # 2. Insert into the left column
    # Find the insertion point: after Step 7, before Alerts & Actions Column
    insert_pattern = re.compile(r'(<!-- Step 7 — Future -->.*?</div>\s*</div>\s*</div>\s*</div>)(\s*<!-- Alerts & Actions Column -->)', re.DOTALL)
    
    if insert_pattern.search(content):
        # We also want to make sure offers_html doesn't have lg:col-span-2 or similar, it's just a flex block.
        content = insert_pattern.sub(r'\1\n\n                        ' + offers_html + r'\2', content)
        print("Moved Recommended For You")
    else:
        print("Failed to find insertion point.")
else:
    print("Failed to find ROW 3.")

# 3. Add flex-1 to Quick Actions
content = content.replace(
    'class="bg-surface-container-lowest rounded-xl border border-surface-variant shadow-sm p-6 flex flex-col">\n                            <h3 class="font-headline-md text-headline-md text-on-surface mb-6">Quick Actions</h3>',
    'class="bg-surface-container-lowest rounded-xl border border-surface-variant shadow-sm p-6 flex flex-col flex-1">\n                            <h3 class="font-headline-md text-headline-md text-on-surface mb-6">Quick Actions</h3>'
)

# 4. Add new buttons
new_buttons = '''                                <button
                                    class="js-action flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group"
                                    data-confirm="Checking top-up eligibility">
                                    <div
                                        class="w-14 h-14 rounded-full bg-surface-container-low flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors text-premium-navy">
                                        <span class="material-symbols-outlined text-[28px]">add_circle</span>
                                    </div>
                                    <span class="font-label-md font-medium text-on-surface text-center">Top-up</span>
                                </button>
                                <button
                                    class="js-action flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group"
                                    data-confirm="Downloading Amortization Schedule">
                                    <div
                                        class="w-14 h-14 rounded-full bg-surface-container-low flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors text-premium-navy">
                                        <span class="material-symbols-outlined text-[28px]">calendar_month</span>
                                    </div>
                                    <span class="font-label-md font-medium text-on-surface text-center">Amortization</span>
                                </button>
                                <button
                                    class="js-action flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group"
                                    data-confirm="Requesting NOC">
                                    <div
                                        class="w-14 h-14 rounded-full bg-surface-container-low flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors text-premium-navy">
                                        <span class="material-symbols-outlined text-[28px]">verified_user</span>
                                    </div>
                                    <span class="font-label-md font-medium text-on-surface text-center">NOC Letter</span>
                                </button>
                                <button
                                    class="js-action flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group"
                                    data-confirm="Updating bank mandate">
                                    <div
                                        class="w-14 h-14 rounded-full bg-surface-container-low flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors text-premium-navy">
                                        <span class="material-symbols-outlined text-[28px]">account_balance</span>
                                    </div>
                                    <span class="font-label-md font-medium text-on-surface text-center">Mandate</span>
                                </button>
                                <button
                                    class="js-action flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group"
                                    data-confirm="Adding co-applicant">
                                    <div
                                        class="w-14 h-14 rounded-full bg-surface-container-low flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors text-premium-navy">
                                        <span class="material-symbols-outlined text-[28px]">group_add</span>
                                    </div>
                                    <span class="font-label-md font-medium text-on-surface text-center">Co-applicant</span>
                                </button>
                                <button
                                    class="js-action flex flex-col items-center justify-center gap-4 p-6 rounded-xl border border-surface-variant hover:border-premium-navy hover:bg-[#1B2A4A]/5 transition-all press-ack group"
                                    data-confirm="Downloading Interest Certificate">
                                    <div
                                        class="w-14 h-14 rounded-full bg-surface-container-low flex items-center justify-center group-hover:bg-premium-navy group-hover:text-white transition-colors text-premium-navy">
                                        <span class="material-symbols-outlined text-[28px]">request_quote</span>
                                    </div>
                                    <span class="font-label-md font-medium text-on-surface text-center">Tax Cert</span>
                                </button>\n'''

btn_pattern = re.compile(r'(<span class="font-label-md font-medium text-on-surface text-center">Schedule</span>\s*</button>\s*)(</div>)', re.DOTALL)
if btn_pattern.search(content):
    content = btn_pattern.sub(r'\1' + new_buttons + r'\2', content)
    print("Added new buttons.")
else:
    print("Failed to add new buttons.")

with open('Overview.html', 'w', encoding='utf-8') as f:
    f.write(content)
print("Done.")
