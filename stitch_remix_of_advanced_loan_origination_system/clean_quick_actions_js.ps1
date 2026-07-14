$filePath = "Overview Page\QuickActions.html"
$content = [System.IO.File]::ReadAllText((Resolve-Path $filePath).Path)

# The corrupted block we want to clean
$target = '            function setMotionState(off) {
                document.body.classList.toggle(''motion-off'', off);
                if (motionToggle) if (motionToggle) motionToggle.setAttribute(''aria-pressed'', String(off));
                if (motionLabel) if (motionLabel) motionLabel.textContent = off ? ''Motion off'' : ''Motion on'';
                try { localStorage.setItem(''del-motion-off'', off ? ''1'' : ''0''); } catch (e) { }
            }

            let storedPref = null;
            try { storedPref = localStorage.getItem(''del-motion-off''); } catch (e) { }
            const initialOff = storedPref !== null ? storedPref === ''1'' : systemReducedMotion;
            setMotionState(initialOff);

            if (motionToggle) {
                if (motionToggle) {
                motionToggle.addEventListener(''click'', () => {
                    setMotionState(!document.body.classList.contains(''motion-off''));
                });
            }
                });
            }
            });'

# The clean replacement
$replacement = '            function setMotionState(off) {
                document.body.classList.toggle(''motion-off'', off);
                if (motionToggle) motionToggle.setAttribute(''aria-pressed'', String(off));
                if (motionLabel) motionLabel.textContent = off ? ''Motion off'' : ''Motion on'';
                try { localStorage.setItem(''del-motion-off'', off ? ''1'' : ''0''); } catch (e) { }
            }

            let storedPref = null;
            try { storedPref = localStorage.getItem(''del-motion-off''); } catch (e) { }
            const initialOff = storedPref !== null ? storedPref === ''1'' : systemReducedMotion;
            setMotionState(initialOff);

            if (motionToggle) {
                motionToggle.addEventListener(''click'', () => {
                    setMotionState(!document.body.classList.contains(''motion-off''));
                });
            }'

# Normalize newlines
$target = $target.Replace("''", "'").Replace("`r`n", "`n")
$replacement = $replacement.Replace("''", "'").Replace("`r`n", "`n")
$content = $content.Replace("`r`n", "`n")

if ($content.Contains($target)) {
    $content = $content.Replace($target, $replacement)
    [System.IO.File]::WriteAllText((Resolve-Path $filePath).Path, $content, [System.Text.Encoding]::UTF8)
    Write-Host "QuickActions.html JS block cleaned successfully!"
} else {
    Write-Host "Error: Target corrupted JS block not found in QuickActions.html"
}
