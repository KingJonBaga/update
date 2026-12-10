$files = @(
  "css\schedule.css",
  "css\inputs.css",
  "css\login.css",
  "css\caseload.css",
  "css\care-tools.css",
  "css\caretaker.css",
  "css\sidebar.css",
  "css\booking.css",
  "css\dashboard.css",
  "css\register.css",
  "css\admin-overview.css",
  "css\pages-polish.css",
  "css\polish.css",
  "css\education.css",
  "css\auth-polish.css",
  "style.css"
)

$replacements = @{
  '#1a3c34' = '#5c1a6b'
  '#0f2920' = '#3d0f47'
  '#14472e' = '#5c1a6b'
  '#0a2d1d' = '#3d0f47'
  '#1e6b45' = '#8c2fa8'
  '#22714a' = '#8c2fa8'
  '#22734a' = '#8c2fa8'
  '#0d7a3e' = '#8c2fa8'
  '#0a5c2e' = '#5c1a6b'
  '#173f38' = '#3d0f47'
  '#526d68' = '#6b3a7a'
  '#edf9f6' = '#faf5fd'
  '#d8eee8' = '#e8d0f0'
  '#d6f0e3' = '#f5e0fc'
  '#d1ece6' = '#edd6f5'
  '#e8f3ef' = '#f5e0fc'
  '#eaf4f1' = '#f5eafd'
  '#aed4c8' = '#d0a0e8'
  '#80d4ac' = '#e8b0f0'
  '#c9eee2' = '#e8b0f0'
  '#b9e5d8' = '#d8a0e8'
  '#c0e8d2' = '#e8c0f5'
  '#e3f1e8' = '#f0daf5'
  '#6ecfaa' = '#e8b0f0'
  '#9ec8b8' = '#d8a0e8'
  '#c8d9d4' = '#d8b0ee'
  '#bce8dd' = '#e0b0f0'
  '#b4e4da' = '#d8a0e8'
  '#b4ddc6' = '#d8b0ee'
  '#b6e8cc' = '#e8b8f5'
  'rgba(26,60,52' = 'rgba(92,26,107'
  'rgba(26, 60, 52' = 'rgba(92, 26, 107'
  'rgba(20, 71, 46' = 'rgba(92, 26, 107'
  'rgba(14, 61, 38' = 'rgba(74, 16, 85'
  'rgba(11, 28, 18' = 'rgba(28, 10, 40'
}

foreach ($file in $files) {
  $fullPath = Join-Path $PSScriptRoot $file
  if (Test-Path $fullPath) {
    $content = Get-Content $fullPath -Raw -Encoding UTF8
    foreach ($key in $replacements.Keys) {
      $content = $content.Replace($key, $replacements[$key])
    }
    Set-Content $fullPath $content -Encoding UTF8 -NoNewline
    Write-Host "Updated: $file"
  } else {
    Write-Host "Not found: $file"
  }
}
Write-Host "Done."
