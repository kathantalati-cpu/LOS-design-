const fs = require('fs');

const html = fs.readFileSync('del_capital_live_transfer_control_center/Loan.html', 'utf-8');

// A simple tag parser to check for unclosed tags
const tagRegex = /<\/?([a-z0-9]+)[^>]*>/gi;
const voidElements = new Set(['area', 'base', 'br', 'col', 'embed', 'hr', 'img', 'input', 'link', 'meta', 'param', 'source', 'track', 'wbr']);
const stack = [];

let match;
let lineNumber = 1;
let lastIndex = 0;

while ((match = tagRegex.exec(html)) !== null) {
    const textBefore = html.substring(lastIndex, match.index);
    lineNumber += (textBefore.match(/\n/g) || []).length;
    lastIndex = match.index;

    const fullTag = match[0];
    const tagName = match[1].toLowerCase();

    if (voidElements.has(tagName) || fullTag.endsWith('/>')) {
        continue;
    }

    if (fullTag.startsWith('</')) {
        if (stack.length === 0) {
            console.error(`Error: Closing tag </${tagName}> found without matching start tag at line ${lineNumber}`);
        } else {
            const lastTag = stack.pop();
            if (lastTag.name !== tagName) {
                console.error(`Error: Mismatched tags! Expected </${lastTag.name}> (opened at line ${lastTag.line}), but found </${tagName}> at line ${lineNumber}`);
                // Push it back to try to recover
                stack.push(lastTag);
            }
        }
    } else {
        stack.push({ name: tagName, line: lineNumber });
    }
}

if (stack.length > 0) {
    console.error(`Error: Unclosed tags remaining:`, stack);
} else {
    console.log("HTML looks well-formed!");
}
