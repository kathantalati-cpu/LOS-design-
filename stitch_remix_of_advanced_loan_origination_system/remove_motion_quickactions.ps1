$filePath = "Overview Page\QuickActions.html"
$content = [System.IO.File]::ReadAllText((Resolve-Path $filePath).Path)

# 1. HTML Button regex replacement
$btnRegex = '(?is)\s*<button class="motion-toggle" id="motion-toggle".*?</button>'
$content = [System.Text.RegularExpressions.Regex]::Replace($content, $btnRegex, "")

# 2. Individual line replacements in JS
$content = $content.Replace("motionToggle.setAttribute('aria-pressed', String(off));", "if (motionToggle) motionToggle.setAttribute('aria-pressed', String(off));")
$content = $content.Replace("motionLabel.textContent = off ? 'Motion off' : 'Motion on';", "if (motionLabel) motionLabel.textContent = off ? 'Motion off' : 'Motion on';")

# 3. Regex replacement for the event listener (using double single quotes for literal single quotes)
$listenerRegex = '(?is)motionToggle\.addEventListener\(''click''.*?\);'
$replacementListener = 'if (motionToggle) {
                motionToggle.addEventListener(''click'', () => {
                    setMotionState(!document.body.classList.contains(''motion-off''));
                });
            }'

$replacementListener = $replacementListener.Replace("''", "'")

$content = [System.Text.RegularExpressions.Regex]::Replace($content, $listenerRegex, $replacementListener)

[System.IO.File]::WriteAllText((Resolve-Path $filePath).Path, $content, [System.Text.Encoding]::UTF8)
Write-Host "QuickActions.html updated successfully!"
