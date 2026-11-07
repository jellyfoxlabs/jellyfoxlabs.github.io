# Publica la web de Jellyfox Labs en https://jellyfoxlabs.github.io/
# Crea el repo publico jellyfoxlabs/jellyfoxlabs.github.io (si no existe), sube la rama main,
# activa GitHub Pages y espera a que la pagina de la beta responda.
# Se puede lanzar las veces que haga falta: lo que ya esta hecho se salta.

$repo = 'jellyfoxlabs/jellyfoxlabs.github.io'
$url  = 'https://jellyfoxlabs.github.io/prismonsters/'
Set-Location $PSScriptRoot

function Falla($msg) { Write-Host "ERROR: $msg" -ForegroundColor Red; exit 1 }

cmd /c "gh auth status >nul 2>&1"
if ($LASTEXITCODE -ne 0) { Falla 'gh no tiene la sesion iniciada. Ejecuta: gh auth login' }

# 1. Repo y subida
cmd /c "gh repo view $repo >nul 2>&1"
if ($LASTEXITCODE -ne 0) {
    Write-Host "1/3 Creando el repo publico $repo y subiendo la web..."
    gh repo create $repo --public --description "Web de Jellyfox Labs: indie games & apps by one dev" --homepage "https://jellyfoxlabs.github.io/" --source . --remote origin --push
    if ($LASTEXITCODE -ne 0) { Falla 'no se pudo crear el repo' }
} else {
    Write-Host "1/3 El repo ya existe: subiendo los cambios..."
    cmd /c "git remote get-url origin >nul 2>&1"
    if ($LASTEXITCODE -ne 0) { git remote add origin "https://github.com/$repo.git" }
    git push -u origin main
    if ($LASTEXITCODE -ne 0) { Falla 'no se pudo subir la rama main' }
}

# 2. GitHub Pages desde main, carpeta raiz
cmd /c "gh api repos/$repo/pages >nul 2>&1"
if ($LASTEXITCODE -ne 0) {
    Write-Host '2/3 Activando GitHub Pages...'
    gh api -X POST "repos/$repo/pages" -f "source[branch]=main" -f "source[path]=/" | Out-Null
    if ($LASTEXITCODE -ne 0) { Falla 'no se pudo activar GitHub Pages' }
} else {
    Write-Host '2/3 GitHub Pages ya estaba activado'
}

# 3. Esperar a que la web responda (normalmente 1-2 minutos)
Write-Host "3/3 Esperando a que $url este en linea..."
for ($i = 0; $i -lt 36; $i++) {
    try {
        $r = Invoke-WebRequest -UseBasicParsing -Uri $url -TimeoutSec 10
        if ($r.StatusCode -eq 200) {
            Write-Host "LISTO: la web esta publicada en $url" -ForegroundColor Green
            exit 0
        }
    } catch { }
    Start-Sleep -Seconds 10
}
Write-Host 'La web aun no responde tras 6 minutos. GitHub a veces tarda mas: vuelve a mirarlo en un rato.' -ForegroundColor Yellow
