$filePath = "Overview.html"
$content = [System.IO.File]::ReadAllText((Resolve-Path $filePath).Path)

# 1. HTML Button regex replacement
$btnRegex = '(?is)\s*<button class="motion-toggle" id="motion-toggle".*?</button>'
$newContent = [System.Text.RegularExpressions.Regex]::Replace($content, $btnRegex, "")

# 2. Individual line replacements in JS
$newContent = $newContent.Replace("motionToggle.setAttribute('aria-pressed', String(off));", "if (motionToggle) motionToggle.setAttribute('aria-pressed', String(off));")
$newContent = $newContent.Replace("motionLabel.textContent = off ? 'Motion off' : 'Motion on';", "if (motionLabel) motionLabel.textContent = off ? 'Motion off' : 'Motion on';")

# 3. Double-quoted regex for the event listener to avoid escaping quotes issues
$listenerRegex = '(?is)motionToggle\.addEventListener\(\''click\'\''\s*,\s*\(\)\s*=>\s*\{\s*setMotionState\(!document\.body\.classList\.contains\(\''motion-off\'\''\)\);\s*\}\);'
$replacementListener = 'if (motionToggle) {
                motionToggle.addEventListener(''click'', () => {
                    setMotionState(!document.body.classList.contains(''motion-off''));
                });
            }'

# Decode double single-quotes to single quotes
$listenerRegex = $listenerRegex.Replace("''", "'").Replace("\'", "'")
$replacementListener = $replacementListener.Replace("''", "'")

$newContent = [System.Text.RegularExpressions.Regex]::Replace($newContent, $listenerRegex, $replacementListener)

[System.IO.File]::WriteAllText((Resolve-Path $filePath).Path, $newContent, [System.Text.Encoding]::UTF8)
Write-Host "Motion button and JS logic successfully updated!"
