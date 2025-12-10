$targetFile = "C:\Users\Goril\.gemini\antigravity\scratch\google_sites_blog\index.html"
$bgPath = "C:\Users\Goril\.gemini\antigravity\scratch\google_sites_blog\assets\futuristic_campus_bg.png"

if (Test-Path $bgPath) {
    $bytes = [System.IO.File]::ReadAllBytes($bgPath)
    $base64 = [Convert]::ToBase64String($bytes)
    $dataUri = "data:image/png;base64,$base64"
    
    $content = Get-Content -Path $targetFile -Raw -Encoding UTF8
    
    # Replace the placeholder URL with the data URI
    $search = "url\('assets/futuristic_campus_bg.png'\)"
    $replace = "url('$dataUri')"
    
    # Use regex replace to ensure we catch it
    $content = $content -replace [regex]::Escape("url('assets/futuristic_campus_bg.png')"), "url('$dataUri')"
    
    Set-Content -Path $targetFile -Value $content -Encoding UTF8
    echo "Background image embedded."
}
else {
    echo "Background image not found!"
}
