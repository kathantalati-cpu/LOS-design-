const fs = require('fs');
const path = require('path');

const filePath = path.join(__dirname, 'Overview.html');
let content = fs.readFileSync(filePath, 'utf8');

// 1. Remove the motion button from HTML
const btnRegex = /\s*<button class="motion-toggle" id="motion-toggle".*?<\/button>/is;
content = content.replace(btnRegex, '');

// 2. Wrap JS variables
content = content.replace(
    "motionToggle.setAttribute('aria-pressed', String(off));",
    "if (motionToggle) motionToggle.setAttribute('aria-pressed', String(off));"
);
content = content.replace(
    "motionLabel.textContent = off ? 'Motion off' : 'Motion on';",
    "if (motionLabel) motionLabel.textContent = off ? 'Motion off' : 'Motion on';"
);

// 3. Wrap JS click event listener
const listenerRegex = /motionToggle\.addEventListener\('click',\s*\(\)\s*=>\s*\{\s*setMotionState\(!document\.body\.classList\.contains\('motion-off'\)\);\s*\}\);/is;
const replacementListener = `if (motionToggle) {
                motionToggle.addEventListener('click', () => {
                    setMotionState(!document.body.classList.contains('motion-off'));
                });
            }`;

content = content.replace(listenerRegex, replacementListener);

fs.writeFileSync(filePath, content, 'utf8');
console.log("Overview.html fixed successfully via Node!");
