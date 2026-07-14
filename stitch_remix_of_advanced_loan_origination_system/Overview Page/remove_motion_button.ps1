$filePath = "Overview.html"
$content = [System.IO.File]::ReadAllText((Resolve-Path $filePath).Path)

# Replaces the button block using a robust regex to handle whitespace and line ending variations
$regex = '(?is)\s*<button class="motion-toggle" id="motion-toggle".*?</button>'
$newContent = [System.Text.RegularExpressions.Regex]::Replace($content, $regex, "")

[System.IO.File]::WriteAllText((Resolve-Path $filePath).Path, $newContent, [System.Text.Encoding]::UTF8)
Write-Host "Motion button removed from Overview.html successfully!"
