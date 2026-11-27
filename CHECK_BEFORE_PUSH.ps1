$ErrorActionPreference = "Stop"
if (!(Test-Path "package.json") -or !(Test-Path "src/main.tsx") -or !(Test-Path "scripts/check-source.mjs")) {
  throw "Hay mo PowerShell trong thu muc TinHoc (cung cap voi package.json, src va scripts)."
}
node scripts/check-source.mjs
if ($LASTEXITCODE -ne 0) { throw "Source check failed." }
if ((git rev-parse --is-inside-work-tree 2>$null) -eq "true") {
  git add -A
  git ls-files --error-unmatch src/main.tsx src/App.tsx scripts/check-source.mjs package.json package-lock.json
  if ($LASTEXITCODE -ne 0) { throw "Git khong track day du file bat buoc." }
}
Write-Host "Source structure OK. Tiep theo: npm ci, npm test, npm run build."
