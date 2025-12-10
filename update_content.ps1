$targetFile = "C:\Users\Goril\.gemini\antigravity\scratch\google_sites_blog\index.html"
$content = Get-Content -Path $targetFile -Raw -Encoding UTF8

$placeholder = "<li><strong>Nombre del Alumno:</strong> [TU NOMBRE COMPLETO AQUÍ]</li>
                <li><strong>Carrera Profesional:</strong> [TU CARRERA AQUÍ]</li>
                <li><strong>Materia:</strong> [NOMBRE DE LA MATERIA AQUÍ]</li>
                <li><strong>Campus:</strong> [MONTERREY O TERÁN]</li>"

# Normalize line endings/whitespace for matching if needed, but let's try exact match first based on previous knowledge
# If exact match fails due to whitespace, we'll try a regex approach

# Exact match string from previous reads (formatted carefully)
$search = "<li><strong>Nombre del Alumno:</strong> \[TU NOMBRE COMPLETO AQUÍ\]</li>\s+<li><strong>Carrera Profesional:</strong> \[TU CARRERA AQUÍ\]</li>\s+<li><strong>Materia:</strong> \[NOMBRE DE LA MATERIA AQUÍ\]</li>\s+<li><strong>Campus:</strong> \[MONTERREY O TERÁN\]</li>"

$replacement = "<li><strong>Nombre del Alumno:</strong> Carlos Patricio Avila Izaguirre</li>
                <li><strong>Carrera Profesional:</strong> Ingeniero en Sistemas Computacionales</li>
                <li><strong>Materia:</strong> Desarrollo Humano</li>
                <li><strong>Campus:</strong> Monterrey</li>"

$content = $content -replace $search, $replacement

# Also update aesthetics (CSS)
# We want to change the body background and maybe add a glass effect to the container
$cssSearch = "body\s*\{\s*font-family: var\(--font-main\);\s*background-color: var\(--background\);"
$cssReplace = "body {
            font-family: var(--font-main);
            background-color: #f4f4f4;
            background-image: url('assets/futuristic_campus_bg.png'); /* Will be base64'd later if image gen works */
            background-size: cover;
            background-attachment: fixed;
            background-position: center;"

$content = $content -replace $cssSearch, $cssReplace

# Make container glassy
$containerSearch = ".container\s*\{\s*max-width: 1000px;\s*margin: 0 auto;\s*\}"
$containerReplace = ".container {
            max-width: 1000px;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
            margin-top: 20px;
            margin-bottom: 20px;
        }"

$content = $content -replace $containerSearch, $containerReplace

Set-Content -Path $targetFile -Value $content -Encoding UTF8
echo "Content updated."
